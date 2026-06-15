# Nova Effects Design

## Overview

Nova (`@floatingworld/nova-babylonjs`) is a particle shader effects library for BabylonJS WebGPU. It enhances the vat3 particle pipeline by adding flipbook animation, UV flow distortion, dissolve transitions, emissive noise, and HDR emissive scaling — all driven by the particle's normalized lifetime (0–1) rather than wall-clock time.

---

## Architecture

Nova is a **pure WGSL + TypeScript data layer**. It creates no BabylonJS resources directly. Consumers (e.g. `@floatingworld/vat3-babylonjs`) import the WGSL strings and concatenate them into their shader pipelines, then use `NovaDataManager` and `createUniformBufferFromParams` / `updateUniformBufferFromParams` to manage the GPU uniform buffer.

### Nova package exports

```
WGSL strings       — 9 include files as JS string constants
NovaDataManager    — convertConfigToUniformData(), extractTextures(), getDefaultUniformData()
NovaEasingMode     — enum: Linear, EaseInQuad … BounceInOut (0–9)
NovaConfig         — and all sub-config interfaces
NovaUniformData    — matches the WGSL struct layout (field order is critical)
```

---

## NovaUniforms Struct (96 bytes)

The UBO layout must be respected exactly. Field order in `NovaUniformData` matches the WGSL struct — `createUniformBufferFromParams` uses object insertion order.

```
dissolveEdgeColor: vec4<f32>   offset  0   (vec4 first for 16-byte alignment)
dissolveEase: f32               offset 16   (easing mode 0–9, stored as f32, cast to u32 in shader)
dissolveEdgeWidth: f32          offset 20
dissolveThreshold: f32          offset 24
emissiveHDRScale: f32           offset 28   (default 1.0; see HDR note below)
emissiveNoiseFrequency: f32     offset 32
emissiveNoiseOctaves: f32       offset 36
emissiveNoiseSpeed: f32         offset 40
emissiveNoiseStrength: f32      offset 44
enableDissolve: u32             offset 48
enableEmissiveNoise: u32        offset 52
enableFlipbook: u32             offset 56
enableFlowmap: u32              offset 60
flipbookCols: f32               offset 64
flipbookCycleCount: f32         offset 68   (animation cycles per particle lifetime)
flipbookEase: f32               offset 72   (easing mode 0–9, stored as f32)
flipbookFrameCount: f32         offset 76
flipbookOffset: f32             offset 80   (0–1 random start-frame jitter scale)
flipbookRows: f32               offset 84
flowSpeed: f32                  offset 88
flowStrength: f32               offset 92
                         Total: 96 bytes    (96 % 16 == 0, no padding)
```

---

## Effect Driving

All effects are driven by `vParticleLife` (0–1 normalized particle lifetime from `vatOutputs.outAnimationProgress.x`), not wall-clock time.

### Flipbook

- `flipbookCycleCount` — how many full animation loops over the particle's lifetime (1 = once, 2 = twice)
- `flipbookOffset` — random start-frame jitter (0 = all particles sync, 1 = fully random start)
- All particles converge at `frameCount - 1` at death regardless of random start
- `flipbookEase` — easing applied to `particleLife` before computing frame index

### Dissolve

- `dissolveThreshold` — max dissolve at death (1.0 = fully dissolved)
- Effective threshold grows: `easedLife × dissolveThreshold`
- `dissolveEase` — easing applied to `particleLife` before computing threshold

### Flowmap

- Linear UV shift over lifetime: `uv + flowDir × (particleLife × flowSpeed)`
- No looping — each particle has independent flow progression

### Emissive Noise

- Applied only in the glow layer (emissive) rendering pass
- `emissiveNoiseFrequency` — UV scale for noise sampling
- `emissiveNoiseOctaves` — FBM octave count 1–4
- `emissiveNoiseSpeed` — animates noise over particle lifetime
- `emissiveNoiseStrength` — blend factor (0 = no noise, 1 = full noise modulation)
- `emissiveHDRScale` — final HDR multiplier applied after noise

---

## Easing Modes

| Value | Name | Formula |
|---|---|---|
| 0 | Linear | `t` |
| 1 | EaseInQuad | `t²` |
| 2 | EaseOutQuad | `1 − (1−t)²` |
| 3 | EaseInOutQuad | `smoothstep(0, 1, t)` |
| 4 | EaseInCubic | `t³` |
| 5 | EaseOutCubic | `1 − (1−t)³` |
| 6 | EaseInOutCubic | S-curve, cubic |
| 7 | BounceIn | inverted bounce-out |
| 8 | BounceOut | 4-segment parabolic bounce |
| 9 | BounceInOut | blended in/out |

---

## HDR Emissive — Critical Requirements

**⚠️ WARNING:** `emissiveHDRScale > 1.0` requires the emissive texture to be loaded in **linear color space**:

```ts
texture.gammaSpace = false;
```

Failure to set `gammaSpace = false` causes BabylonJS to apply gamma decoding to the texture values, producing incorrect (washed-out) HDR output and incorrect bloom behavior.

### How HDR works

- Emissive texture is sampled as linear data (0–1 per channel)
- Nova multiplies the result by `emissiveHDRScale` (can exceed 1.0)
- BabylonJS PBR tone mapping (ACES, etc.) compresses the HDR highlights
- Bloom post-process is driven by luminance of the HDR fragment — no special setup needed
- Values > 1.0 automatically appear to glow when bloom is enabled

### Recommended scene setup for HDR emissive

```ts
scene.imageProcessingConfiguration.toneMappingEnabled = true;
scene.imageProcessingConfiguration.toneMappingType = ImageProcessingConfiguration.TONEMAPPING_ACES;
// Enable bloom post-process for visible glow
```

---

## Stage Alignment (Emissive vs Main Pass)

Both the main rendering pass and the glow layer (emissive) pass use the **same nova UV** (`ComputeNovaUV`) computed before the branch. The dissolve mask is applied in the emissive pass as well — pixels dissolved in the main pass produce no glow contribution. This prevents visible seams between rendering stages.

Fragment shader structure (both variants):

```wgsl
let novaUV = ComputeNovaUV(surfaceUV, particleLife, particleRandom);

if (enableGlowLayer) {
  // Emissive pass: noise + HDR scale + dissolve mask
  let emissiveRGB = ApplyNovaEmissive(emissiveSample.rgb × emissiveScale, novaUV, particleLife);
  fragmentOutputs.color = ApplyNovaDissolve(vec4(emissiveRGB, alpha), novaUV, particleLife);
} else {
  // Main pass: albedo + dissolve
  fragmentOutputs.color = ApplyNovaParticleEffects(albedoColor × vColor, novaUV, particleLife);
}
```

---

## Per-Particle Variation

`vParticleRandom` (0–1) is recovered in the vertex shader from `perParticleRandomVelocityScale` (computed by `getVat3Inputs`):

```wgsl
vParticleRandom = (updatedInputs.perParticleRandomVelocityScale - 1.0) * 2.0;
```

This is deterministic per particle (seeded from vertex index) and avoids recomputing the `sin(dot())` hash.

---

## Noise Library

`novaFBM` and `novaValueNoise` use the same hash family as `randomFloat` in `vat3-maths.wgsl`. Octave count [1, 4] is safe in fragment shaders on Metal/WebGPU (bounded dynamic loop).

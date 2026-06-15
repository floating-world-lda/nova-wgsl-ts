// Copyright (c) Floating World, LDA. All Rights Reserved.

// Applies emissive noise modulation and HDR scaling.
// WARNING: any texture sampled before this is called must be loaded with gammaSpace = false.
// HDR values (emissiveHDRScale > 1.0) are processed correctly by BabylonJS tone mapping
// and drive bloom — but only when the source texture is linear (not gamma-corrected).

fn ApplyNovaEmissive(emissiveRGB: vec3<f32>, uv: vec2<f32>, particleLife: f32) -> vec3<f32> {
  var result = emissiveRGB;

  if (novaUniforms.enableEmissiveNoise != 0u) {
    let noiseUV = uv * novaUniforms.emissiveNoiseFrequency
                + vec2<f32>(particleLife * novaUniforms.emissiveNoiseSpeed);
    let noise = novaFBM(noiseUV, novaUniforms.emissiveNoiseOctaves);
    result = result * mix(1.0, noise, novaUniforms.emissiveNoiseStrength);
  }

  return result * novaUniforms.emissiveHDRScale;
}

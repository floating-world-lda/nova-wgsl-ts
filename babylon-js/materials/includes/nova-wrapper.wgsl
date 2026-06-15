// Copyright (c) Floating World, LDA. All Rights Reserved.

fn ApplyNovaParticleEffects(color: vec4<f32>, uv: vec2<f32>, particleLife: f32) -> vec4<f32> {
  return ApplyNovaDissolve(color, uv, particleLife);
}

fn ComputeNovaUV(uv: vec2<f32>, particleLife: f32, particleRandom: f32) -> vec2<f32> {
  return ApplyNovaFlowmap(ApplyNovaFlipbook(uv, particleLife, particleRandom), particleLife);
}

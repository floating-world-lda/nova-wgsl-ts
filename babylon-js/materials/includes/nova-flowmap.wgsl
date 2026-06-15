// Copyright (c) Floating World, LDA. All Rights Reserved.

fn ApplyNovaFlowmap(uv: vec2<f32>, particleLife: f32) -> vec2<f32> {
  if (novaUniforms.enableFlowmap == 0u) {
    return uv;
  }

  let flowSample = textureSample(novaFlowmapTex, novaFlowmapTexSampler, uv);
  let flowDir    = (flowSample.rg * 2.0 - vec2<f32>(1.0)) * novaUniforms.flowStrength;

  return uv + flowDir * (particleLife * novaUniforms.flowSpeed);
}

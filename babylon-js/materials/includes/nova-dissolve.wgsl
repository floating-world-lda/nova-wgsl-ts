// Copyright (c) Floating World, LDA. All Rights Reserved.

fn ApplyNovaDissolve(color: vec4<f32>, uv: vec2<f32>, particleLife: f32) -> vec4<f32> {
  if (novaUniforms.enableDissolve == 0u) {
    return color;
  }

  let dissolveSample     = textureSample(novaDissolveTex, novaDissolveTexSampler, uv).r;
  let easedLife          = applyEasing(particleLife, u32(novaUniforms.dissolveEase));
  let effectiveThreshold = easedLife * novaUniforms.dissolveThreshold;
  let edgeWidth          = novaUniforms.dissolveEdgeWidth;

  if (dissolveSample < effectiveThreshold) {
    return vec4<f32>(0.0);
  }

  let edgeMax = effectiveThreshold + max(edgeWidth, 0.001);
  if (dissolveSample < edgeMax) {
    let t = (dissolveSample - effectiveThreshold) / edgeWidth;
    return vec4<f32>(
      mix(novaUniforms.dissolveEdgeColor.rgb, color.rgb, t),
      mix(novaUniforms.dissolveEdgeColor.a, color.a, t),
    );
  }

  return color;
}

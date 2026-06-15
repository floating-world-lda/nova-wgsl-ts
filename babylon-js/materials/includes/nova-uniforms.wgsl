// Copyright (c) Floating World, LDA. All Rights Reserved.

struct NovaUniforms {
  dissolveEdgeColor: vec4<f32>,
  dissolveEase: f32,
  dissolveEdgeWidth: f32,
  dissolveThreshold: f32,
  emissiveHDRScale: f32,
  emissiveNoiseFrequency: f32,
  emissiveNoiseOctaves: f32,
  emissiveNoiseSpeed: f32,
  emissiveNoiseStrength: f32,
  enableDissolve: u32,
  enableEmissiveNoise: u32,
  enableFlipbook: u32,
  enableFlowmap: u32,
  flipbookCols: f32,
  flipbookEase: f32,
  flipbookFrameCount: f32,
  flipbookOffset: f32,
  flipbookRows: f32,
  flowSpeed: f32,
  flowStrength: f32,
  _pad0: f32,
}

var<uniform> novaUniforms: NovaUniforms;

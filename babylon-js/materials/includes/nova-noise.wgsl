// Copyright (c) Floating World, LDA. All Rights Reserved.

fn novaHash(p: vec2<f32>) -> f32 {
  return fract(sin(dot(p, vec2<f32>(127.1, 311.7))) * 43758.5453);
}

fn novaValueNoise(p: vec2<f32>) -> f32 {
  let i = floor(p);
  let f = fract(p);
  let u = f * f * (3.0 - 2.0 * f);
  return mix(
    mix(novaHash(i),                       novaHash(i + vec2<f32>(1.0, 0.0)), u.x),
    mix(novaHash(i + vec2<f32>(0.0, 1.0)), novaHash(i + vec2<f32>(1.0, 1.0)), u.x),
    u.y
  );
}

fn novaFBM(p: vec2<f32>, octaves: f32) -> f32 {
  var value = 0.0;
  var amplitude = 0.5;
  var frequency = 1.0;
  var weight = 0.0;
  let n = i32(clamp(octaves, 1.0, 4.0));
  for (var i = 0; i < n; i++) {
    value += amplitude * novaValueNoise(p * frequency);
    weight += amplitude;
    amplitude *= 0.5;
    frequency *= 2.0;
  }
  return value / weight;
}

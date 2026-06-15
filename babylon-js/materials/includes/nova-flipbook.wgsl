// Copyright (c) Floating World, LDA. All Rights Reserved.

fn ApplyNovaFlipbook(uv: vec2<f32>, particleLife: f32, particleRandom: f32) -> vec2<f32> {
  if (novaUniforms.enableFlipbook == 0u) {
    return uv;
  }

  let cols       = novaUniforms.flipbookCols;
  let rows       = novaUniforms.flipbookRows;
  let frameCount = novaUniforms.flipbookFrameCount;
  let easedLife  = applyEasing(particleLife, u32(novaUniforms.flipbookEase));

  let randomStart = particleRandom * novaUniforms.flipbookOffset * frameCount;
  let frameIndex  = min(
    floor(easedLife * frameCount + randomStart),
    frameCount - 1.0
  );

  let col = floor(frameIndex - cols * floor(frameIndex / cols));
  let row = floor(frameIndex / cols);

  return vec2<f32>(col / cols, row / rows) + uv / vec2<f32>(cols, rows);
}

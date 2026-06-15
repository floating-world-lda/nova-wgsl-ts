// Copyright (c) Floating World, LDA. All Rights Reserved.

fn novaEaseBounceOut(t: f32) -> f32 {
  let n1 = 7.5625;
  let d1 = 2.75;
  if (t < 1.0 / d1) {
    return n1 * t * t;
  } else if (t < 2.0 / d1) {
    let u = t - 1.5 / d1;
    return n1 * u * u + 0.75;
  } else if (t < 2.5 / d1) {
    let u = t - 2.25 / d1;
    return n1 * u * u + 0.9375;
  } else {
    let u = t - 2.625 / d1;
    return n1 * u * u + 0.984375;
  }
}

fn applyEasing(t: f32, mode: u32) -> f32 {
  switch(mode) {
    case 1u: { return t * t; }
    case 2u: { return 1.0 - (1.0 - t) * (1.0 - t); }
    case 3u: { return smoothstep(0.0, 1.0, t); }
    case 4u: { return t * t * t; }
    case 5u: { let u = 1.0 - t; return 1.0 - u * u * u; }
    case 6u: {
      if (t < 0.5) { return 4.0 * t * t * t; }
      let u = -2.0 * t + 2.0;
      return 1.0 - u * u * u / 2.0;
    }
    case 7u: { return 1.0 - novaEaseBounceOut(1.0 - t); }
    case 8u: { return novaEaseBounceOut(t); }
    case 9u: {
      if (t < 0.5) { return (1.0 - novaEaseBounceOut(1.0 - 2.0 * t)) / 2.0; }
      return (1.0 + novaEaseBounceOut(2.0 * t - 1.0)) / 2.0;
    }
    default: { return t; }
  }
}

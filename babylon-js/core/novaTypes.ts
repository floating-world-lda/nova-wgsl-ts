// Copyright (c) Floating World, LDA. All Rights Reserved.

import type { Texture } from '@babylonjs/core/Materials/Textures/texture';
import { Color4 } from '@babylonjs/core/Maths/math.color';
import { Vector2 } from '@babylonjs/core/Maths/math.vector';

export enum NovaEasingMode {
  Linear = 0,
  EaseInQuad = 1,
  EaseOutQuad = 2,
  EaseInOutQuad = 3,
  EaseInCubic = 4,
  EaseOutCubic = 5,
  EaseInOutCubic = 6,
  BounceIn = 7,
  BounceOut = 8,
  BounceInOut = 9,
}

export interface NovaConfig {
  dissolve?: NovaDissolveConfig;
  emissive?: NovaEmissiveConfig;
  flipbook?: NovaFlipbookConfig;
  flowmap?: NovaFlowmapConfig;
}

export interface NovaDissolveConfig {
  ease?: NovaEasingMode;
  edgeColor: Color4;
  edgeWidth: number;
  enabled: boolean;
  texture: Texture;
  threshold: number;
}

export interface NovaEmissiveConfig {
  hdrScale?: number;
  noise?: NovaEmissiveNoiseConfig;
}

export interface NovaEmissiveNoiseConfig {
  enabled: boolean;
  frequency: number;
  octaves: number;
  speed: number;
  strength: number;
}

export interface NovaFlipbookConfig {
  dimensions: Vector2;
  ease?: NovaEasingMode;
  enabled: boolean;
  frameCount: number;
  offset: number;
}

export interface NovaFlowmapConfig {
  enabled: boolean;
  speed: number;
  strength: number;
  texture: Texture;
}

export interface NovaTextures {
  dissolveTex?: Texture;
  flowmapTex?: Texture;
  normalTex?: Texture;
}

export interface NovaUniformData {
  dissolveEdgeColor: Color4;
  dissolveEase: number;
  dissolveEdgeWidth: number;
  dissolveThreshold: number;
  emissiveHDRScale: number;
  emissiveNoiseFrequency: number;
  emissiveNoiseOctaves: number;
  emissiveNoiseSpeed: number;
  emissiveNoiseStrength: number;
  enableDissolve: boolean;
  enableEmissiveNoise: boolean;
  enableFlipbook: boolean;
  enableFlowmap: boolean;
  flipbookCols: number;
  flipbookEase: number;
  flipbookFrameCount: number;
  flipbookOffset: number;
  flipbookRows: number;
  flowSpeed: number;
  flowStrength: number;
  _pad0: number;
}

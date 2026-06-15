// Copyright (c) Floating World, LDA. All Rights Reserved.

import { Color4 } from '@babylonjs/core/Maths/math.color';
import type { Scene } from '@babylonjs/core/scene';

import { NovaEasingMode, type NovaConfig, type NovaTextures, type NovaUniformData } from './novaTypes';

import { getDefaultTexture } from 'nova/utils/textures';

export class NovaDataManager {
  public static convertConfigToUniformData(config: NovaConfig): NovaUniformData {
    return {
      dissolveEdgeColor: config.dissolve?.edgeColor ?? new Color4(1, 1, 1, 1),
      dissolveEase: config.dissolve?.ease ?? NovaEasingMode.Linear,
      dissolveEdgeWidth: config.dissolve?.edgeWidth ?? 0,
      dissolveThreshold: config.dissolve?.threshold ?? 0,
      emissiveHDRScale: config.emissive?.hdrScale ?? 1,
      emissiveNoiseFrequency: config.emissive?.noise?.frequency ?? 1,
      emissiveNoiseOctaves: config.emissive?.noise?.octaves ?? 1,
      emissiveNoiseSpeed: config.emissive?.noise?.speed ?? 0,
      emissiveNoiseStrength: config.emissive?.noise?.strength ?? 0,
      enableDissolve: config.dissolve?.enabled ?? false,
      enableEmissiveNoise: config.emissive?.noise?.enabled ?? false,
      enableFlipbook: config.flipbook?.enabled ?? false,
      enableFlowmap: config.flowmap?.enabled ?? false,
      flipbookCols: config.flipbook?.dimensions.x ?? 1,
      flipbookEase: config.flipbook?.ease ?? NovaEasingMode.Linear,
      flipbookFrameCount: config.flipbook?.frameCount ?? 1,
      flipbookOffset: config.flipbook?.offset ?? 0,
      flipbookRows: config.flipbook?.dimensions.y ?? 1,
      flowSpeed: config.flowmap?.speed ?? 0,
      flowStrength: config.flowmap?.strength ?? 0,
      _pad0: 0,
    };
  }

  public static extractTextures(config: NovaConfig, scene: Scene): NovaTextures {
    return {
      dissolveTex: config.dissolve?.enabled ? config.dissolve.texture : getDefaultTexture(scene),
      flowmapTex: config.flowmap?.enabled ? config.flowmap.texture : getDefaultTexture(scene),
    };
  }

  public static getDefaultUniformData(): NovaUniformData {
    return {
      dissolveEdgeColor: new Color4(1, 1, 1, 1),
      dissolveEase: NovaEasingMode.Linear,
      dissolveEdgeWidth: 0,
      dissolveThreshold: 0,
      emissiveHDRScale: 1,
      emissiveNoiseFrequency: 1,
      emissiveNoiseOctaves: 1,
      emissiveNoiseSpeed: 0,
      emissiveNoiseStrength: 0,
      enableDissolve: false,
      enableEmissiveNoise: false,
      enableFlipbook: false,
      enableFlowmap: false,
      flipbookCols: 1,
      flipbookEase: NovaEasingMode.Linear,
      flipbookFrameCount: 1,
      flipbookOffset: 0,
      flipbookRows: 1,
      flowSpeed: 0,
      flowStrength: 0,
      _pad0: 0,
    };
  }
}

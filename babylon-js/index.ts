// Copyright (c) Floating World, LDA. All Rights Reserved.

// WGSL source strings — include in this dependency order:
// uniforms → samplers → noise → easing → emissive → flipbook → flowmap → dissolve → wrapper
export { default as novaDissolveWgsl } from './materials/includes/nova-dissolve.wgsl?raw';
export { default as novaEasingWgsl } from './materials/includes/nova-easing.wgsl?raw';
export { default as novaEmissiveWgsl } from './materials/includes/nova-emissive.wgsl?raw';
export { default as novaFlipbookWgsl } from './materials/includes/nova-flipbook.wgsl?raw';
export { default as novaFlowmapWgsl } from './materials/includes/nova-flowmap.wgsl?raw';
export { default as novaNoiseWgsl } from './materials/includes/nova-noise.wgsl?raw';
export { default as novaSamplersWgsl } from './materials/includes/nova-samplers.wgsl?raw';
export { default as novaUniformsWgsl } from './materials/includes/nova-uniforms.wgsl?raw';
export { default as novaWrapperWgsl } from './materials/includes/nova-wrapper.wgsl?raw';

export { NovaDataManager } from './core/novaDataManager';
export { NovaEasingMode } from './core/novaTypes';
export type {
  NovaConfig,
  NovaDissolveConfig,
  NovaEmissiveConfig,
  NovaEmissiveNoiseConfig,
  NovaFlipbookConfig,
  NovaFlowmapConfig,
  NovaTextures,
  NovaUniformData,
} from './core/novaTypes';

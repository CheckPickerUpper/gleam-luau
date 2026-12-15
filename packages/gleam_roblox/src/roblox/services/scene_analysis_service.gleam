import roblox/types.{
  type ClassToken, type Instance, type SceneAnalysisService, type Variant,
  type Yield,
}

/// Class token for narrowing values to `SceneAnalysisService`.
pub fn class() -> ClassToken(Instance(SceneAnalysisService)) {
  types.class_token("SceneAnalysisService")
}

/// Returns the `SceneAnalysisService` singleton service.
@external(javascript, "roblox:service", "SceneAnalysisService")
pub fn service() -> Instance(SceneAnalysisService)

/// Calls `SceneAnalysisService:GetAnimationMemoryAsync`.
@external(javascript, "roblox:yield_method", "GetAnimationMemoryAsync")
pub fn get_animation_memory_async(
  self: Instance(SceneAnalysisService),
  yield yield: Yield,
) -> Variant

/// Calls `SceneAnalysisService:GetAudioMemoryAsync`.
@external(javascript, "roblox:yield_method", "GetAudioMemoryAsync")
pub fn get_audio_memory_async(
  self: Instance(SceneAnalysisService),
  yield yield: Yield,
) -> Variant

/// Calls `SceneAnalysisService:GetCollisionGeometryMemoryAsync`.
@external(javascript, "roblox:yield_method", "GetCollisionGeometryMemoryAsync")
pub fn get_collision_geometry_memory_async(
  self: Instance(SceneAnalysisService),
  yield yield: Yield,
) -> Variant

/// Calls `SceneAnalysisService:GetInstanceCompositionAsync`.
@external(javascript, "roblox:yield_method", "GetInstanceCompositionAsync")
pub fn get_instance_composition_async(
  self: Instance(SceneAnalysisService),
  yield yield: Yield,
) -> Variant

/// Calls `SceneAnalysisService:GetScriptMemoryAsync`.
@external(javascript, "roblox:yield_method", "GetScriptMemoryAsync")
pub fn get_script_memory_async(
  self: Instance(SceneAnalysisService),
  yield yield: Yield,
) -> Variant

/// Calls `SceneAnalysisService:GetTriangleCompositionAsync`.
@external(javascript, "roblox:yield_method", "GetTriangleCompositionAsync")
pub fn get_triangle_composition_async(
  self: Instance(SceneAnalysisService),
  yield yield: Yield,
) -> Variant

/// Calls `SceneAnalysisService:GetUnparentedInstancesAsync`.
@external(javascript, "roblox:yield_method", "GetUnparentedInstancesAsync")
pub fn get_unparented_instances_async(
  self: Instance(SceneAnalysisService),
  yield yield: Yield,
) -> Variant

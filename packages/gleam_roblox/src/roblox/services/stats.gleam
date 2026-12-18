import roblox/enums/developer_memory_tag
import roblox/types.{
  type Array, type ClassToken, type Instance, type Stats, type Variant,
}

/// Class token for narrowing values to `Stats`.
pub fn class() -> ClassToken(Instance(Stats)) {
  types.class_token("Stats")
}

/// Returns the `Stats` singleton service.
@external(javascript, "roblox:service", "Stats")
pub fn service() -> Instance(Stats)

/// Reads the `ContactsCount` property of `Stats`.
@external(javascript, "roblox:get", "ContactsCount")
pub fn contacts_count(self: Instance(Stats)) -> Int

/// Reads the `DataReceiveKbps` property of `Stats`.
@external(javascript, "roblox:get", "DataReceiveKbps")
pub fn data_receive_kbps(self: Instance(Stats)) -> Float

/// Reads the `DataSendKbps` property of `Stats`.
@external(javascript, "roblox:get", "DataSendKbps")
pub fn data_send_kbps(self: Instance(Stats)) -> Float

/// Reads the `FrameTime` property of `Stats`.
@external(javascript, "roblox:get", "FrameTime")
pub fn frame_time(self: Instance(Stats)) -> Float

/// Reads the `HeartbeatTime` property of `Stats`.
@external(javascript, "roblox:get", "HeartbeatTime")
pub fn heartbeat_time(self: Instance(Stats)) -> Float

/// Reads the `InstanceCount` property of `Stats`.
@external(javascript, "roblox:get", "InstanceCount")
pub fn instance_count(self: Instance(Stats)) -> Int

/// Reads the `MemoryTrackingEnabled` property of `Stats`.
@external(javascript, "roblox:get", "MemoryTrackingEnabled")
pub fn memory_tracking_enabled(self: Instance(Stats)) -> Bool

/// Reads the `MovingPrimitivesCount` property of `Stats`.
@external(javascript, "roblox:get", "MovingPrimitivesCount")
pub fn moving_primitives_count(self: Instance(Stats)) -> Int

/// Reads the `PhysicsReceiveKbps` property of `Stats`.
@external(javascript, "roblox:get", "PhysicsReceiveKbps")
pub fn physics_receive_kbps(self: Instance(Stats)) -> Float

/// Reads the `PhysicsSendKbps` property of `Stats`.
@external(javascript, "roblox:get", "PhysicsSendKbps")
pub fn physics_send_kbps(self: Instance(Stats)) -> Float

/// Reads the `PhysicsStepTime` property of `Stats`.
@external(javascript, "roblox:get", "PhysicsStepTime")
pub fn physics_step_time(self: Instance(Stats)) -> Float

/// Reads the `PrimitivesCount` property of `Stats`.
@external(javascript, "roblox:get", "PrimitivesCount")
pub fn primitives_count(self: Instance(Stats)) -> Int

/// Reads the `RenderCPUFrameTime` property of `Stats`.
@external(javascript, "roblox:get", "RenderCPUFrameTime")
pub fn render_cpu_frame_time(self: Instance(Stats)) -> Float

/// Reads the `RenderGPUFrameTime` property of `Stats`.
@external(javascript, "roblox:get", "RenderGPUFrameTime")
pub fn render_gpu_frame_time(self: Instance(Stats)) -> Float

/// Reads the `SceneDrawcallCount` property of `Stats`.
@external(javascript, "roblox:get", "SceneDrawcallCount")
pub fn scene_drawcall_count(self: Instance(Stats)) -> Int

/// Reads the `SceneTriangleCount` property of `Stats`.
@external(javascript, "roblox:get", "SceneTriangleCount")
pub fn scene_triangle_count(self: Instance(Stats)) -> Int

/// Reads the `ShadowsDrawcallCount` property of `Stats`.
@external(javascript, "roblox:get", "ShadowsDrawcallCount")
pub fn shadows_drawcall_count(self: Instance(Stats)) -> Int

/// Reads the `ShadowsTriangleCount` property of `Stats`.
@external(javascript, "roblox:get", "ShadowsTriangleCount")
pub fn shadows_triangle_count(self: Instance(Stats)) -> Int

/// Reads the `UI2DDrawcallCount` property of `Stats`.
@external(javascript, "roblox:get", "UI2DDrawcallCount")
pub fn ui_2d_drawcall_count(self: Instance(Stats)) -> Int

/// Reads the `UI2DTriangleCount` property of `Stats`.
@external(javascript, "roblox:get", "UI2DTriangleCount")
pub fn ui_2d_triangle_count(self: Instance(Stats)) -> Int

/// Reads the `UI3DDrawcallCount` property of `Stats`.
@external(javascript, "roblox:get", "UI3DDrawcallCount")
pub fn ui_3d_drawcall_count(self: Instance(Stats)) -> Int

/// Reads the `UI3DTriangleCount` property of `Stats`.
@external(javascript, "roblox:get", "UI3DTriangleCount")
pub fn ui_3d_triangle_count(self: Instance(Stats)) -> Int

/// Calls `Stats:GetHarmonyQualityLevel`.
@external(javascript, "roblox:method", "GetHarmonyQualityLevel")
pub fn get_harmony_quality_level(self: Instance(Stats)) -> Int

/// Calls `Stats:GetMemoryCategoryNames`.
@external(javascript, "roblox:method_array", "GetMemoryCategoryNames")
pub fn get_memory_category_names(self: Instance(Stats)) -> Array(Variant)

/// Calls `Stats:GetMemoryUsageMbAllCategories`.
@external(javascript, "roblox:method_array", "GetMemoryUsageMbAllCategories")
pub fn get_memory_usage_mb_all_categories(
  self: Instance(Stats),
) -> Array(Variant)

/// Calls `Stats:GetMemoryUsageMbAllCategoriesFiltered`.
@external(javascript, "roblox:method_array", "GetMemoryUsageMbAllCategoriesFiltered")
pub fn get_memory_usage_mb_all_categories_filtered(
  self: Instance(Stats),
  dm_id dm_id: Int,
  vm_class vm_class: Int,
) -> Array(Variant)

/// Calls `Stats:GetMemoryUsageMbFiltered`.
@external(javascript, "roblox:method", "GetMemoryUsageMbFiltered")
pub fn get_memory_usage_mb_filtered(
  self: Instance(Stats),
  dm_id dm_id: Int,
  vm_class vm_class: Int,
) -> Float

/// Calls `Stats:GetMemoryUsageMbForTag`.
@external(javascript, "roblox:method", "GetMemoryUsageMbForTag")
pub fn get_memory_usage_mb_for_tag(
  self: Instance(Stats),
  tag tag: developer_memory_tag.DeveloperMemoryTag,
) -> Float

/// Calls `Stats:GetTotalMemoryUsageMb`.
@external(javascript, "roblox:method", "GetTotalMemoryUsageMb")
pub fn get_total_memory_usage_mb(self: Instance(Stats)) -> Float

/// Calls `Stats:ResetHarmonyMemoryTarget`.
@external(javascript, "roblox:method", "ResetHarmonyMemoryTarget")
pub fn reset_harmony_memory_target(self: Instance(Stats)) -> Nil

/// Calls `Stats:SetHarmonyMemoryTarget`.
@external(javascript, "roblox:method", "SetHarmonyMemoryTarget")
pub fn set_harmony_memory_target(
  self: Instance(Stats),
  target_mb target_mb: Int,
) -> Nil

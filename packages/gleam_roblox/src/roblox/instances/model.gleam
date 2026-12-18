import gleam/option.{type Option}
import roblox/enums/model_level_of_detail
import roblox/enums/model_streaming_mode
import roblox/types.{
  type Array, type BasePart, type CFrame, type ClassToken, type Content,
  type Exact, type Instance, type Model, type PVInstance, type Player,
  type Unknown, type Vector3,
}

/// Class token for narrowing values to `Model`.
pub fn class() -> ClassToken(Instance(PVInstance(Model(Unknown)))) {
  types.class_token("Model")
}

/// Creates a new `Model` instance.
@external(javascript, "roblox:new", "Model")
pub fn new() -> Instance(PVInstance(Model(Exact)))

/// Reads the `ExplorerIconContent` property of `Model`.
@external(javascript, "roblox:get", "ExplorerIconContent")
pub fn explorer_icon_content(self: Instance(PVInstance(Model(sub)))) -> Content

/// Sets the `ExplorerIconContent` property of `Model`.
@external(javascript, "roblox:set", "ExplorerIconContent")
pub fn set_explorer_icon_content(
  self: Instance(PVInstance(Model(sub))),
  value value: Content,
) -> Nil

/// Reads the `LevelOfDetail` property of `Model`.
@external(javascript, "roblox:get", "LevelOfDetail")
pub fn level_of_detail(
  self: Instance(PVInstance(Model(sub))),
) -> model_level_of_detail.ModelLevelOfDetail

/// Sets the `LevelOfDetail` property of `Model`.
@external(javascript, "roblox:set", "LevelOfDetail")
pub fn set_level_of_detail(
  self: Instance(PVInstance(Model(sub))),
  value value: model_level_of_detail.ModelLevelOfDetail,
) -> Nil

/// Reads the `ModelStreamingMode` property of `Model`.
@external(javascript, "roblox:get", "ModelStreamingMode")
pub fn model_streaming_mode(
  self: Instance(PVInstance(Model(sub))),
) -> model_streaming_mode.ModelStreamingMode

/// Sets the `ModelStreamingMode` property of `Model`.
@external(javascript, "roblox:set", "ModelStreamingMode")
pub fn set_model_streaming_mode(
  self: Instance(PVInstance(Model(sub))),
  value value: model_streaming_mode.ModelStreamingMode,
) -> Nil

/// Reads the `PrimaryPart` property of `Model`.
@external(javascript, "roblox:get_option", "PrimaryPart")
pub fn primary_part(
  self: Instance(PVInstance(Model(sub))),
) -> Option(Instance(PVInstance(BasePart(Unknown))))

/// Sets the `PrimaryPart` property of `Model`.
@external(javascript, "roblox:set_option", "PrimaryPart")
pub fn set_primary_part(
  self: Instance(PVInstance(Model(sub))),
  value value: Option(Instance(PVInstance(BasePart(sub_1)))),
) -> Nil

/// Reads the `WorldPivot` property of `Model`.
@external(javascript, "roblox:get", "WorldPivot")
pub fn world_pivot(self: Instance(PVInstance(Model(sub)))) -> CFrame

/// Sets the `WorldPivot` property of `Model`.
@external(javascript, "roblox:set", "WorldPivot")
pub fn set_world_pivot(
  self: Instance(PVInstance(Model(sub))),
  value value: CFrame,
) -> Nil

/// Calls `Model:AddPersistentPlayer`.
@external(javascript, "roblox:method", "AddPersistentPlayer")
pub fn add_persistent_player(
  self: Instance(PVInstance(Model(sub))),
  player_instance player_instance: Instance(Player),
) -> Nil

/// Calls `Model:GetBoundingBox`.
@external(javascript, "roblox:method_tuple", "GetBoundingBox")
pub fn get_bounding_box(
  self: Instance(PVInstance(Model(sub))),
) -> #(CFrame, Vector3)

/// Calls `Model:GetExtentsSize`.
@external(javascript, "roblox:method", "GetExtentsSize")
pub fn get_extents_size(self: Instance(PVInstance(Model(sub)))) -> Vector3

/// Calls `Model:GetPersistentPlayers`.
@external(javascript, "roblox:method_array", "GetPersistentPlayers")
pub fn get_persistent_players(
  self: Instance(PVInstance(Model(sub))),
) -> Array(Instance(Unknown))

/// Calls `Model:GetScale`.
@external(javascript, "roblox:method", "GetScale")
pub fn get_scale(self: Instance(PVInstance(Model(sub)))) -> Float

/// Calls `Model:MoveTo`.
@external(javascript, "roblox:method", "MoveTo")
pub fn move_to(
  self: Instance(PVInstance(Model(sub))),
  position position: Vector3,
) -> Nil

/// Calls `Model:RemovePersistentPlayer`.
@external(javascript, "roblox:method", "RemovePersistentPlayer")
pub fn remove_persistent_player(
  self: Instance(PVInstance(Model(sub))),
  player_instance player_instance: Instance(Player),
) -> Nil

/// Calls `Model:ScaleTo`.
@external(javascript, "roblox:method", "ScaleTo")
pub fn scale_to(
  self: Instance(PVInstance(Model(sub))),
  new_scale_factor new_scale_factor: Float,
) -> Nil

/// Calls `Model:TranslateBy`.
@external(javascript, "roblox:method", "TranslateBy")
pub fn translate_by(
  self: Instance(PVInstance(Model(sub))),
  delta delta: Vector3,
) -> Nil

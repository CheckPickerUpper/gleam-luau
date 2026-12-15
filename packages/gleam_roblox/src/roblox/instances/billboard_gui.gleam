import gleam/option.{type Option}
import roblox/types.{
  type BillboardGui, type ClassToken, type GuiBase2d, type Instance,
  type LayerCollector, type UDim2, type Unknown, type Vector2, type Vector3,
}

/// Class token for narrowing values to `BillboardGui`.
pub fn class() -> ClassToken(Instance(GuiBase2d(LayerCollector(BillboardGui)))) {
  types.class_token("BillboardGui")
}

/// Creates a new `BillboardGui` instance.
@external(javascript, "roblox:new", "BillboardGui")
pub fn new() -> Instance(GuiBase2d(LayerCollector(BillboardGui)))

/// Reads the `Active` property of `BillboardGui`.
@external(javascript, "roblox:get", "Active")
pub fn active(self: Instance(GuiBase2d(LayerCollector(BillboardGui)))) -> Bool

/// Sets the `Active` property of `BillboardGui`.
@external(javascript, "roblox:set", "Active")
pub fn set_active(
  self: Instance(GuiBase2d(LayerCollector(BillboardGui))),
  value value: Bool,
) -> Nil

/// Reads the `Adornee` property of `BillboardGui`.
@external(javascript, "roblox:get_option", "Adornee")
pub fn adornee(
  self: Instance(GuiBase2d(LayerCollector(BillboardGui))),
) -> Option(Instance(Unknown))

/// Sets the `Adornee` property of `BillboardGui`.
@external(javascript, "roblox:set_option", "Adornee")
pub fn set_adornee(
  self: Instance(GuiBase2d(LayerCollector(BillboardGui))),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `AlwaysOnTop` property of `BillboardGui`.
@external(javascript, "roblox:get", "AlwaysOnTop")
pub fn always_on_top(
  self: Instance(GuiBase2d(LayerCollector(BillboardGui))),
) -> Bool

/// Sets the `AlwaysOnTop` property of `BillboardGui`.
@external(javascript, "roblox:set", "AlwaysOnTop")
pub fn set_always_on_top(
  self: Instance(GuiBase2d(LayerCollector(BillboardGui))),
  value value: Bool,
) -> Nil

/// Reads the `Brightness` property of `BillboardGui`.
@external(javascript, "roblox:get", "Brightness")
pub fn brightness(
  self: Instance(GuiBase2d(LayerCollector(BillboardGui))),
) -> Float

/// Sets the `Brightness` property of `BillboardGui`.
@external(javascript, "roblox:set", "Brightness")
pub fn set_brightness(
  self: Instance(GuiBase2d(LayerCollector(BillboardGui))),
  value value: Float,
) -> Nil

/// Reads the `ClipsDescendants` property of `BillboardGui`.
@external(javascript, "roblox:get", "ClipsDescendants")
pub fn clips_descendants(
  self: Instance(GuiBase2d(LayerCollector(BillboardGui))),
) -> Bool

/// Sets the `ClipsDescendants` property of `BillboardGui`.
@external(javascript, "roblox:set", "ClipsDescendants")
pub fn set_clips_descendants(
  self: Instance(GuiBase2d(LayerCollector(BillboardGui))),
  value value: Bool,
) -> Nil

/// Reads the `CurrentDistance` property of `BillboardGui`.
@external(javascript, "roblox:get", "CurrentDistance")
pub fn current_distance(
  self: Instance(GuiBase2d(LayerCollector(BillboardGui))),
) -> Float

/// Reads the `DistanceStep` property of `BillboardGui`.
@external(javascript, "roblox:get", "DistanceStep")
pub fn distance_step(
  self: Instance(GuiBase2d(LayerCollector(BillboardGui))),
) -> Float

/// Sets the `DistanceStep` property of `BillboardGui`.
@external(javascript, "roblox:set", "DistanceStep")
pub fn set_distance_step(
  self: Instance(GuiBase2d(LayerCollector(BillboardGui))),
  value value: Float,
) -> Nil

/// Reads the `ExtentsOffset` property of `BillboardGui`.
@external(javascript, "roblox:get", "ExtentsOffset")
pub fn extents_offset(
  self: Instance(GuiBase2d(LayerCollector(BillboardGui))),
) -> Vector3

/// Sets the `ExtentsOffset` property of `BillboardGui`.
@external(javascript, "roblox:set", "ExtentsOffset")
pub fn set_extents_offset(
  self: Instance(GuiBase2d(LayerCollector(BillboardGui))),
  value value: Vector3,
) -> Nil

/// Reads the `ExtentsOffsetWorldSpace` property of `BillboardGui`.
@external(javascript, "roblox:get", "ExtentsOffsetWorldSpace")
pub fn extents_offset_world_space(
  self: Instance(GuiBase2d(LayerCollector(BillboardGui))),
) -> Vector3

/// Sets the `ExtentsOffsetWorldSpace` property of `BillboardGui`.
@external(javascript, "roblox:set", "ExtentsOffsetWorldSpace")
pub fn set_extents_offset_world_space(
  self: Instance(GuiBase2d(LayerCollector(BillboardGui))),
  value value: Vector3,
) -> Nil

/// Reads the `LightInfluence` property of `BillboardGui`.
@external(javascript, "roblox:get", "LightInfluence")
pub fn light_influence(
  self: Instance(GuiBase2d(LayerCollector(BillboardGui))),
) -> Float

/// Sets the `LightInfluence` property of `BillboardGui`.
@external(javascript, "roblox:set", "LightInfluence")
pub fn set_light_influence(
  self: Instance(GuiBase2d(LayerCollector(BillboardGui))),
  value value: Float,
) -> Nil

/// Reads the `MaxDistance` property of `BillboardGui`.
@external(javascript, "roblox:get", "MaxDistance")
pub fn max_distance(
  self: Instance(GuiBase2d(LayerCollector(BillboardGui))),
) -> Float

/// Sets the `MaxDistance` property of `BillboardGui`.
@external(javascript, "roblox:set", "MaxDistance")
pub fn set_max_distance(
  self: Instance(GuiBase2d(LayerCollector(BillboardGui))),
  value value: Float,
) -> Nil

/// Reads the `PlayerToHideFrom` property of `BillboardGui`.
@external(javascript, "roblox:get_option", "PlayerToHideFrom")
pub fn player_to_hide_from(
  self: Instance(GuiBase2d(LayerCollector(BillboardGui))),
) -> Option(Instance(Unknown))

/// Sets the `PlayerToHideFrom` property of `BillboardGui`.
@external(javascript, "roblox:set_option", "PlayerToHideFrom")
pub fn set_player_to_hide_from(
  self: Instance(GuiBase2d(LayerCollector(BillboardGui))),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `Size` property of `BillboardGui`.
@external(javascript, "roblox:get", "Size")
pub fn size(self: Instance(GuiBase2d(LayerCollector(BillboardGui)))) -> UDim2

/// Sets the `Size` property of `BillboardGui`.
@external(javascript, "roblox:set", "Size")
pub fn set_size(
  self: Instance(GuiBase2d(LayerCollector(BillboardGui))),
  value value: UDim2,
) -> Nil

/// Reads the `SizeOffset` property of `BillboardGui`.
@external(javascript, "roblox:get", "SizeOffset")
pub fn size_offset(
  self: Instance(GuiBase2d(LayerCollector(BillboardGui))),
) -> Vector2

/// Sets the `SizeOffset` property of `BillboardGui`.
@external(javascript, "roblox:set", "SizeOffset")
pub fn set_size_offset(
  self: Instance(GuiBase2d(LayerCollector(BillboardGui))),
  value value: Vector2,
) -> Nil

/// Reads the `StudsOffset` property of `BillboardGui`.
@external(javascript, "roblox:get", "StudsOffset")
pub fn studs_offset(
  self: Instance(GuiBase2d(LayerCollector(BillboardGui))),
) -> Vector3

/// Sets the `StudsOffset` property of `BillboardGui`.
@external(javascript, "roblox:set", "StudsOffset")
pub fn set_studs_offset(
  self: Instance(GuiBase2d(LayerCollector(BillboardGui))),
  value value: Vector3,
) -> Nil

/// Reads the `StudsOffsetWorldSpace` property of `BillboardGui`.
@external(javascript, "roblox:get", "StudsOffsetWorldSpace")
pub fn studs_offset_world_space(
  self: Instance(GuiBase2d(LayerCollector(BillboardGui))),
) -> Vector3

/// Sets the `StudsOffsetWorldSpace` property of `BillboardGui`.
@external(javascript, "roblox:set", "StudsOffsetWorldSpace")
pub fn set_studs_offset_world_space(
  self: Instance(GuiBase2d(LayerCollector(BillboardGui))),
  value value: Vector3,
) -> Nil

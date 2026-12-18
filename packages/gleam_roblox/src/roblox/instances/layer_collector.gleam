import roblox/enums/rollout_state
import roblox/enums/z_index_behavior
import roblox/types.{
  type Array, type ClassToken, type GuiBase2d, type Instance,
  type LayerCollector, type Unknown,
}

/// Class token for narrowing values to `LayerCollector`.
pub fn class() -> ClassToken(Instance(GuiBase2d(LayerCollector(Unknown)))) {
  types.class_token("LayerCollector")
}

/// Reads the `Enabled` property of `LayerCollector`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(self: Instance(GuiBase2d(LayerCollector(sub)))) -> Bool

/// Sets the `Enabled` property of `LayerCollector`.
@external(javascript, "roblox:set", "Enabled")
pub fn set_enabled(
  self: Instance(GuiBase2d(LayerCollector(sub))),
  value value: Bool,
) -> Nil

/// Reads the `InputSinkEnabled` property of `LayerCollector`.
@external(javascript, "roblox:get", "InputSinkEnabled")
pub fn input_sink_enabled(
  self: Instance(GuiBase2d(LayerCollector(sub))),
) -> rollout_state.RolloutState

/// Sets the `InputSinkEnabled` property of `LayerCollector`.
@external(javascript, "roblox:set", "InputSinkEnabled")
pub fn set_input_sink_enabled(
  self: Instance(GuiBase2d(LayerCollector(sub))),
  value value: rollout_state.RolloutState,
) -> Nil

/// Reads the `ResetOnSpawn` property of `LayerCollector`.
@external(javascript, "roblox:get", "ResetOnSpawn")
pub fn reset_on_spawn(self: Instance(GuiBase2d(LayerCollector(sub)))) -> Bool

/// Sets the `ResetOnSpawn` property of `LayerCollector`.
@external(javascript, "roblox:set", "ResetOnSpawn")
pub fn set_reset_on_spawn(
  self: Instance(GuiBase2d(LayerCollector(sub))),
  value value: Bool,
) -> Nil

/// Reads the `ZIndexBehavior` property of `LayerCollector`.
@external(javascript, "roblox:get", "ZIndexBehavior")
pub fn z_index_behavior(
  self: Instance(GuiBase2d(LayerCollector(sub))),
) -> z_index_behavior.ZIndexBehavior

/// Sets the `ZIndexBehavior` property of `LayerCollector`.
@external(javascript, "roblox:set", "ZIndexBehavior")
pub fn set_z_index_behavior(
  self: Instance(GuiBase2d(LayerCollector(sub))),
  value value: z_index_behavior.ZIndexBehavior,
) -> Nil

/// Calls `LayerCollector:GetGuiObjectsAtPosition`.
@external(javascript, "roblox:method_array", "GetGuiObjectsAtPosition")
pub fn get_gui_objects_at_position(
  self: Instance(GuiBase2d(LayerCollector(sub))),
  x x: Int,
  y y: Int,
) -> Array(Instance(Unknown))

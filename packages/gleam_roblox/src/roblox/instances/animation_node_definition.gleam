import roblox/enums/animation_node_type
import roblox/types.{
  type AnimationNodeDefinition, type Array, type ClassToken, type Connection,
  type Instance, type Variant, type Yield,
}

/// Class token for narrowing values to `AnimationNodeDefinition`.
pub fn class() -> ClassToken(Instance(AnimationNodeDefinition)) {
  types.class_token("AnimationNodeDefinition")
}

/// Creates a new `AnimationNodeDefinition` instance.
@external(javascript, "roblox:new", "AnimationNodeDefinition")
pub fn new() -> Instance(AnimationNodeDefinition)

/// Reads the `NodeId` property of `AnimationNodeDefinition`.
@external(javascript, "roblox:get", "NodeId")
pub fn node_id(self: Instance(AnimationNodeDefinition)) -> String

/// Sets the `NodeId` property of `AnimationNodeDefinition`.
@external(javascript, "roblox:set", "NodeId")
pub fn set_node_id(
  self: Instance(AnimationNodeDefinition),
  value value: String,
) -> Nil

/// Reads the `NodeType` property of `AnimationNodeDefinition`.
@external(javascript, "roblox:get", "NodeType")
pub fn node_type(
  self: Instance(AnimationNodeDefinition),
) -> animation_node_type.AnimationNodeType

/// Sets the `NodeType` property of `AnimationNodeDefinition`.
@external(javascript, "roblox:set", "NodeType")
pub fn set_node_type(
  self: Instance(AnimationNodeDefinition),
  value value: animation_node_type.AnimationNodeType,
) -> Nil

/// Calls `AnimationNodeDefinition:AddInputPin`.
@external(javascript, "roblox:method", "AddInputPin")
pub fn add_input_pin(
  self: Instance(AnimationNodeDefinition),
  pin pin: String,
) -> Nil

/// Calls `AnimationNodeDefinition:GetOrderedInputPinNames`.
@external(javascript, "roblox:method_array", "GetOrderedInputPinNames")
pub fn get_ordered_input_pin_names(
  self: Instance(AnimationNodeDefinition),
) -> Array(Variant)

/// Calls `AnimationNodeDefinition:RemoveInputPin`.
@external(javascript, "roblox:method", "RemoveInputPin")
pub fn remove_input_pin(
  self: Instance(AnimationNodeDefinition),
  pin pin: String,
) -> Nil

/// Calls `AnimationNodeDefinition:SetOrderedInputPinNames`.
@external(javascript, "roblox:method", "SetOrderedInputPinNames")
pub fn set_ordered_input_pin_names(
  self: Instance(AnimationNodeDefinition),
  pins pins: Array(Variant),
) -> Nil

/// Connects to the `AnimationNodeDefinition.InputPinsChanged` event.
@external(javascript, "roblox:event_connect", "InputPinsChanged")
pub fn on_input_pins_changed(
  self: Instance(AnimationNodeDefinition),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `AnimationNodeDefinition.InputPinsChanged` event.
@external(javascript, "roblox:event_once", "InputPinsChanged")
pub fn once_input_pins_changed(
  self: Instance(AnimationNodeDefinition),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `AnimationNodeDefinition.InputPinsChanged` fires.
@external(javascript, "roblox:event_wait", "InputPinsChanged")
pub fn wait_input_pins_changed(
  self: Instance(AnimationNodeDefinition),
  yield: Yield,
) -> Nil

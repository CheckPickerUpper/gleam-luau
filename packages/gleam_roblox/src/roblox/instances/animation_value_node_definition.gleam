import roblox/enums/animation_value_node_type
import roblox/types.{
  type AnimationValueNodeDefinition, type ClassToken, type Instance,
}

/// Class token for narrowing values to `AnimationValueNodeDefinition`.
pub fn class() -> ClassToken(Instance(AnimationValueNodeDefinition)) {
  types.class_token("AnimationValueNodeDefinition")
}

/// Creates a new `AnimationValueNodeDefinition` instance.
@external(javascript, "roblox:new", "AnimationValueNodeDefinition")
pub fn new() -> Instance(AnimationValueNodeDefinition)

/// Reads the `NodeId` property of `AnimationValueNodeDefinition`.
@external(javascript, "roblox:get", "NodeId")
pub fn node_id(self: Instance(AnimationValueNodeDefinition)) -> String

/// Sets the `NodeId` property of `AnimationValueNodeDefinition`.
@external(javascript, "roblox:set", "NodeId")
pub fn set_node_id(
  self: Instance(AnimationValueNodeDefinition),
  value value: String,
) -> Nil

/// Reads the `NodeType` property of `AnimationValueNodeDefinition`.
@external(javascript, "roblox:get", "NodeType")
pub fn node_type(
  self: Instance(AnimationValueNodeDefinition),
) -> animation_value_node_type.AnimationValueNodeType

/// Sets the `NodeType` property of `AnimationValueNodeDefinition`.
@external(javascript, "roblox:set", "NodeType")
pub fn set_node_type(
  self: Instance(AnimationValueNodeDefinition),
  value value: animation_value_node_type.AnimationValueNodeType,
) -> Nil

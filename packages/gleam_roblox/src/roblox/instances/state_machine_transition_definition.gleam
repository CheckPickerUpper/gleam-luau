import gleam/option.{type Option}
import roblox/types.{
  type ClassToken, type Instance, type StateMachineTransitionDefinition,
  type Unknown,
}

/// Class token for narrowing values to `StateMachineTransitionDefinition`.
pub fn class() -> ClassToken(Instance(StateMachineTransitionDefinition)) {
  types.class_token("StateMachineTransitionDefinition")
}

/// Creates a new `StateMachineTransitionDefinition` instance.
@external(javascript, "roblox:new", "StateMachineTransitionDefinition")
pub fn new() -> Instance(StateMachineTransitionDefinition)

/// Reads the `From` property of `StateMachineTransitionDefinition`.
@external(javascript, "roblox:get_option", "From")
pub fn from(
  self: Instance(StateMachineTransitionDefinition),
) -> Option(Instance(Unknown))

/// Sets the `From` property of `StateMachineTransitionDefinition`.
@external(javascript, "roblox:set_option", "From")
pub fn set_from(
  self: Instance(StateMachineTransitionDefinition),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `Priority` property of `StateMachineTransitionDefinition`.
@external(javascript, "roblox:get", "Priority")
pub fn priority(self: Instance(StateMachineTransitionDefinition)) -> Int

/// Sets the `Priority` property of `StateMachineTransitionDefinition`.
@external(javascript, "roblox:set", "Priority")
pub fn set_priority(
  self: Instance(StateMachineTransitionDefinition),
  value value: Int,
) -> Nil

/// Reads the `To` property of `StateMachineTransitionDefinition`.
@external(javascript, "roblox:get_option", "To")
pub fn to(
  self: Instance(StateMachineTransitionDefinition),
) -> Option(Instance(Unknown))

/// Sets the `To` property of `StateMachineTransitionDefinition`.
@external(javascript, "roblox:set_option", "To")
pub fn set_to(
  self: Instance(StateMachineTransitionDefinition),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `TransitionId` property of `StateMachineTransitionDefinition`.
@external(javascript, "roblox:get", "TransitionId")
pub fn transition_id(self: Instance(StateMachineTransitionDefinition)) -> String

/// Sets the `TransitionId` property of `StateMachineTransitionDefinition`.
@external(javascript, "roblox:set", "TransitionId")
pub fn set_transition_id(
  self: Instance(StateMachineTransitionDefinition),
  value value: String,
) -> Nil

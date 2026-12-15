import roblox/types.{type ClassToken, type Instance, type StateMachineDefinition}

/// Class token for narrowing values to `StateMachineDefinition`.
pub fn class() -> ClassToken(Instance(StateMachineDefinition)) {
  types.class_token("StateMachineDefinition")
}

/// Creates a new `StateMachineDefinition` instance.
@external(javascript, "roblox:new", "StateMachineDefinition")
pub fn new() -> Instance(StateMachineDefinition)

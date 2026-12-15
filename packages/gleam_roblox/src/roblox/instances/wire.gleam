import gleam/option.{type Option}
import roblox/types.{type ClassToken, type Instance, type Unknown, type Wire}

/// Class token for narrowing values to `Wire`.
pub fn class() -> ClassToken(Instance(Wire)) {
  types.class_token("Wire")
}

/// Creates a new `Wire` instance.
@external(javascript, "roblox:new", "Wire")
pub fn new() -> Instance(Wire)

/// Reads the `Connected` property of `Wire`.
@external(javascript, "roblox:get", "Connected")
pub fn connected(self: Instance(Wire)) -> Bool

/// Reads the `SourceInstance` property of `Wire`.
@external(javascript, "roblox:get_option", "SourceInstance")
pub fn source_instance(self: Instance(Wire)) -> Option(Instance(Unknown))

/// Sets the `SourceInstance` property of `Wire`.
@external(javascript, "roblox:set_option", "SourceInstance")
pub fn set_source_instance(
  self: Instance(Wire),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `SourceName` property of `Wire`.
@external(javascript, "roblox:get", "SourceName")
pub fn source_name(self: Instance(Wire)) -> String

/// Sets the `SourceName` property of `Wire`.
@external(javascript, "roblox:set", "SourceName")
pub fn set_source_name(self: Instance(Wire), value value: String) -> Nil

/// Reads the `TargetInstance` property of `Wire`.
@external(javascript, "roblox:get_option", "TargetInstance")
pub fn target_instance(self: Instance(Wire)) -> Option(Instance(Unknown))

/// Sets the `TargetInstance` property of `Wire`.
@external(javascript, "roblox:set_option", "TargetInstance")
pub fn set_target_instance(
  self: Instance(Wire),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `TargetName` property of `Wire`.
@external(javascript, "roblox:get", "TargetName")
pub fn target_name(self: Instance(Wire)) -> String

/// Sets the `TargetName` property of `Wire`.
@external(javascript, "roblox:set", "TargetName")
pub fn set_target_name(self: Instance(Wire), value value: String) -> Nil

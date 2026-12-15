import gleam/option.{type Option}
import roblox/types.{
  type BasePart, type ClassToken, type Instance, type PVInstance, type Unknown,
  type WeldConstraint,
}

/// Class token for narrowing values to `WeldConstraint`.
pub fn class() -> ClassToken(Instance(WeldConstraint)) {
  types.class_token("WeldConstraint")
}

/// Creates a new `WeldConstraint` instance.
@external(javascript, "roblox:new", "WeldConstraint")
pub fn new() -> Instance(WeldConstraint)

/// Reads the `Active` property of `WeldConstraint`.
@external(javascript, "roblox:get", "Active")
pub fn active(self: Instance(WeldConstraint)) -> Bool

/// Reads the `Enabled` property of `WeldConstraint`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(self: Instance(WeldConstraint)) -> Bool

/// Sets the `Enabled` property of `WeldConstraint`.
@external(javascript, "roblox:set", "Enabled")
pub fn set_enabled(self: Instance(WeldConstraint), value value: Bool) -> Nil

/// Reads the `Part0` property of `WeldConstraint`.
@external(javascript, "roblox:get_option", "Part0")
pub fn part0(
  self: Instance(WeldConstraint),
) -> Option(Instance(PVInstance(BasePart(Unknown))))

/// Sets the `Part0` property of `WeldConstraint`.
@external(javascript, "roblox:set_option", "Part0")
pub fn set_part0(
  self: Instance(WeldConstraint),
  value value: Option(Instance(PVInstance(BasePart(sub_1)))),
) -> Nil

/// Reads the `Part1` property of `WeldConstraint`.
@external(javascript, "roblox:get_option", "Part1")
pub fn part1(
  self: Instance(WeldConstraint),
) -> Option(Instance(PVInstance(BasePart(Unknown))))

/// Sets the `Part1` property of `WeldConstraint`.
@external(javascript, "roblox:set_option", "Part1")
pub fn set_part1(
  self: Instance(WeldConstraint),
  value value: Option(Instance(PVInstance(BasePart(sub_1)))),
) -> Nil

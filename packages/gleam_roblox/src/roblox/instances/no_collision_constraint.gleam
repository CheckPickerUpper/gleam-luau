import gleam/option.{type Option}
import roblox/types.{
  type BasePart, type ClassToken, type Instance, type NoCollisionConstraint,
  type PVInstance, type Unknown,
}

/// Class token for narrowing values to `NoCollisionConstraint`.
pub fn class() -> ClassToken(Instance(NoCollisionConstraint)) {
  types.class_token("NoCollisionConstraint")
}

/// Creates a new `NoCollisionConstraint` instance.
@external(javascript, "roblox:new", "NoCollisionConstraint")
pub fn new() -> Instance(NoCollisionConstraint)

/// Reads the `Enabled` property of `NoCollisionConstraint`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(self: Instance(NoCollisionConstraint)) -> Bool

/// Sets the `Enabled` property of `NoCollisionConstraint`.
@external(javascript, "roblox:set", "Enabled")
pub fn set_enabled(
  self: Instance(NoCollisionConstraint),
  value value: Bool,
) -> Nil

/// Reads the `Part0` property of `NoCollisionConstraint`.
@external(javascript, "roblox:get_option", "Part0")
pub fn part0(
  self: Instance(NoCollisionConstraint),
) -> Option(Instance(PVInstance(BasePart(Unknown))))

/// Sets the `Part0` property of `NoCollisionConstraint`.
@external(javascript, "roblox:set_option", "Part0")
pub fn set_part0(
  self: Instance(NoCollisionConstraint),
  value value: Option(Instance(PVInstance(BasePart(sub_1)))),
) -> Nil

/// Reads the `Part1` property of `NoCollisionConstraint`.
@external(javascript, "roblox:get_option", "Part1")
pub fn part1(
  self: Instance(NoCollisionConstraint),
) -> Option(Instance(PVInstance(BasePart(Unknown))))

/// Sets the `Part1` property of `NoCollisionConstraint`.
@external(javascript, "roblox:set_option", "Part1")
pub fn set_part1(
  self: Instance(NoCollisionConstraint),
  value value: Option(Instance(PVInstance(BasePart(sub_1)))),
) -> Nil

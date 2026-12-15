import gleam/option.{type Option}
import roblox/types.{
  type BasePart, type CFrame, type ClassToken, type Instance, type JointInstance,
  type PVInstance, type Unknown,
}

/// Class token for narrowing values to `JointInstance`.
pub fn class() -> ClassToken(Instance(JointInstance(Unknown))) {
  types.class_token("JointInstance")
}

/// Reads the `Active` property of `JointInstance`.
@external(javascript, "roblox:get", "Active")
pub fn active(self: Instance(JointInstance(sub))) -> Bool

/// Reads the `C0` property of `JointInstance`.
@external(javascript, "roblox:get", "C0")
pub fn c0(self: Instance(JointInstance(sub))) -> CFrame

/// Sets the `C0` property of `JointInstance`.
@external(javascript, "roblox:set", "C0")
pub fn set_c0(self: Instance(JointInstance(sub)), value value: CFrame) -> Nil

/// Reads the `C1` property of `JointInstance`.
@external(javascript, "roblox:get", "C1")
pub fn c1(self: Instance(JointInstance(sub))) -> CFrame

/// Sets the `C1` property of `JointInstance`.
@external(javascript, "roblox:set", "C1")
pub fn set_c1(self: Instance(JointInstance(sub)), value value: CFrame) -> Nil

/// Reads the `Enabled` property of `JointInstance`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(self: Instance(JointInstance(sub))) -> Bool

/// Sets the `Enabled` property of `JointInstance`.
@external(javascript, "roblox:set", "Enabled")
pub fn set_enabled(self: Instance(JointInstance(sub)), value value: Bool) -> Nil

/// Reads the `Part0` property of `JointInstance`.
@external(javascript, "roblox:get_option", "Part0")
pub fn part0(
  self: Instance(JointInstance(sub)),
) -> Option(Instance(PVInstance(BasePart(Unknown))))

/// Sets the `Part0` property of `JointInstance`.
@external(javascript, "roblox:set_option", "Part0")
pub fn set_part0(
  self: Instance(JointInstance(sub)),
  value value: Option(Instance(PVInstance(BasePart(sub_1)))),
) -> Nil

/// Reads the `Part1` property of `JointInstance`.
@external(javascript, "roblox:get_option", "Part1")
pub fn part1(
  self: Instance(JointInstance(sub)),
) -> Option(Instance(PVInstance(BasePart(Unknown))))

/// Sets the `Part1` property of `JointInstance`.
@external(javascript, "roblox:set_option", "Part1")
pub fn set_part1(
  self: Instance(JointInstance(sub)),
  value value: Option(Instance(PVInstance(BasePart(sub_1)))),
) -> Nil

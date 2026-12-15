import roblox/types.{
  type BodyColors, type BrickColor, type ClassToken, type Color3, type Instance,
}

/// Class token for narrowing values to `BodyColors`.
pub fn class() -> ClassToken(Instance(BodyColors)) {
  types.class_token("BodyColors")
}

/// Creates a new `BodyColors` instance.
@external(javascript, "roblox:new", "BodyColors")
pub fn new() -> Instance(BodyColors)

/// Reads the `HeadColor` property of `BodyColors`.
@external(javascript, "roblox:get", "HeadColor")
pub fn head_color(self: Instance(BodyColors)) -> BrickColor

/// Sets the `HeadColor` property of `BodyColors`.
@external(javascript, "roblox:set", "HeadColor")
pub fn set_head_color(
  self: Instance(BodyColors),
  value value: BrickColor,
) -> Nil

/// Reads the `HeadColor3` property of `BodyColors`.
@external(javascript, "roblox:get", "HeadColor3")
pub fn head_color3(self: Instance(BodyColors)) -> Color3

/// Sets the `HeadColor3` property of `BodyColors`.
@external(javascript, "roblox:set", "HeadColor3")
pub fn set_head_color3(self: Instance(BodyColors), value value: Color3) -> Nil

/// Reads the `LeftArmColor` property of `BodyColors`.
@external(javascript, "roblox:get", "LeftArmColor")
pub fn left_arm_color(self: Instance(BodyColors)) -> BrickColor

/// Sets the `LeftArmColor` property of `BodyColors`.
@external(javascript, "roblox:set", "LeftArmColor")
pub fn set_left_arm_color(
  self: Instance(BodyColors),
  value value: BrickColor,
) -> Nil

/// Reads the `LeftArmColor3` property of `BodyColors`.
@external(javascript, "roblox:get", "LeftArmColor3")
pub fn left_arm_color3(self: Instance(BodyColors)) -> Color3

/// Sets the `LeftArmColor3` property of `BodyColors`.
@external(javascript, "roblox:set", "LeftArmColor3")
pub fn set_left_arm_color3(
  self: Instance(BodyColors),
  value value: Color3,
) -> Nil

/// Reads the `LeftLegColor` property of `BodyColors`.
@external(javascript, "roblox:get", "LeftLegColor")
pub fn left_leg_color(self: Instance(BodyColors)) -> BrickColor

/// Sets the `LeftLegColor` property of `BodyColors`.
@external(javascript, "roblox:set", "LeftLegColor")
pub fn set_left_leg_color(
  self: Instance(BodyColors),
  value value: BrickColor,
) -> Nil

/// Reads the `LeftLegColor3` property of `BodyColors`.
@external(javascript, "roblox:get", "LeftLegColor3")
pub fn left_leg_color3(self: Instance(BodyColors)) -> Color3

/// Sets the `LeftLegColor3` property of `BodyColors`.
@external(javascript, "roblox:set", "LeftLegColor3")
pub fn set_left_leg_color3(
  self: Instance(BodyColors),
  value value: Color3,
) -> Nil

/// Reads the `RightArmColor` property of `BodyColors`.
@external(javascript, "roblox:get", "RightArmColor")
pub fn right_arm_color(self: Instance(BodyColors)) -> BrickColor

/// Sets the `RightArmColor` property of `BodyColors`.
@external(javascript, "roblox:set", "RightArmColor")
pub fn set_right_arm_color(
  self: Instance(BodyColors),
  value value: BrickColor,
) -> Nil

/// Reads the `RightArmColor3` property of `BodyColors`.
@external(javascript, "roblox:get", "RightArmColor3")
pub fn right_arm_color3(self: Instance(BodyColors)) -> Color3

/// Sets the `RightArmColor3` property of `BodyColors`.
@external(javascript, "roblox:set", "RightArmColor3")
pub fn set_right_arm_color3(
  self: Instance(BodyColors),
  value value: Color3,
) -> Nil

/// Reads the `RightLegColor` property of `BodyColors`.
@external(javascript, "roblox:get", "RightLegColor")
pub fn right_leg_color(self: Instance(BodyColors)) -> BrickColor

/// Sets the `RightLegColor` property of `BodyColors`.
@external(javascript, "roblox:set", "RightLegColor")
pub fn set_right_leg_color(
  self: Instance(BodyColors),
  value value: BrickColor,
) -> Nil

/// Reads the `RightLegColor3` property of `BodyColors`.
@external(javascript, "roblox:get", "RightLegColor3")
pub fn right_leg_color3(self: Instance(BodyColors)) -> Color3

/// Sets the `RightLegColor3` property of `BodyColors`.
@external(javascript, "roblox:set", "RightLegColor3")
pub fn set_right_leg_color3(
  self: Instance(BodyColors),
  value value: Color3,
) -> Nil

/// Reads the `TorsoColor` property of `BodyColors`.
@external(javascript, "roblox:get", "TorsoColor")
pub fn torso_color(self: Instance(BodyColors)) -> BrickColor

/// Sets the `TorsoColor` property of `BodyColors`.
@external(javascript, "roblox:set", "TorsoColor")
pub fn set_torso_color(
  self: Instance(BodyColors),
  value value: BrickColor,
) -> Nil

/// Reads the `TorsoColor3` property of `BodyColors`.
@external(javascript, "roblox:get", "TorsoColor3")
pub fn torso_color3(self: Instance(BodyColors)) -> Color3

/// Sets the `TorsoColor3` property of `BodyColors`.
@external(javascript, "roblox:set", "TorsoColor3")
pub fn set_torso_color3(self: Instance(BodyColors), value value: Color3) -> Nil

import gleam/option.{type Option}
import roblox/types.{
  type Attachment, type BrickColor, type ClassToken, type Constraint,
  type Instance, type Unknown,
}

/// Class token for narrowing values to `Constraint`.
pub fn class() -> ClassToken(Instance(Constraint(Unknown))) {
  types.class_token("Constraint")
}

/// Reads the `Active` property of `Constraint`.
@external(javascript, "roblox:get", "Active")
pub fn active(self: Instance(Constraint(sub))) -> Bool

/// Reads the `Attachment0` property of `Constraint`.
@external(javascript, "roblox:get_option", "Attachment0")
pub fn attachment0(
  self: Instance(Constraint(sub)),
) -> Option(Instance(Attachment(Unknown)))

/// Sets the `Attachment0` property of `Constraint`.
@external(javascript, "roblox:set_option", "Attachment0")
pub fn set_attachment0(
  self: Instance(Constraint(sub)),
  value value: Option(Instance(Attachment(sub_1))),
) -> Nil

/// Reads the `Attachment1` property of `Constraint`.
@external(javascript, "roblox:get_option", "Attachment1")
pub fn attachment1(
  self: Instance(Constraint(sub)),
) -> Option(Instance(Attachment(Unknown)))

/// Sets the `Attachment1` property of `Constraint`.
@external(javascript, "roblox:set_option", "Attachment1")
pub fn set_attachment1(
  self: Instance(Constraint(sub)),
  value value: Option(Instance(Attachment(sub_1))),
) -> Nil

/// Reads the `Color` property of `Constraint`.
@external(javascript, "roblox:get", "Color")
pub fn color(self: Instance(Constraint(sub))) -> BrickColor

/// Sets the `Color` property of `Constraint`.
@external(javascript, "roblox:set", "Color")
pub fn set_color(
  self: Instance(Constraint(sub)),
  value value: BrickColor,
) -> Nil

/// Reads the `Enabled` property of `Constraint`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(self: Instance(Constraint(sub))) -> Bool

/// Sets the `Enabled` property of `Constraint`.
@external(javascript, "roblox:set", "Enabled")
pub fn set_enabled(self: Instance(Constraint(sub)), value value: Bool) -> Nil

/// Reads the `Visible` property of `Constraint`.
@external(javascript, "roblox:get", "Visible")
pub fn visible(self: Instance(Constraint(sub))) -> Bool

/// Sets the `Visible` property of `Constraint`.
@external(javascript, "roblox:set", "Visible")
pub fn set_visible(self: Instance(Constraint(sub)), value value: Bool) -> Nil

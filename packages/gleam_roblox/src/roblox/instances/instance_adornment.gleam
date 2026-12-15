import gleam/option.{type Option}
import roblox/types.{
  type ClassToken, type GuiBase3d, type Instance, type InstanceAdornment,
  type Unknown,
}

/// Class token for narrowing values to `InstanceAdornment`.
pub fn class() -> ClassToken(Instance(GuiBase3d(InstanceAdornment(Unknown)))) {
  types.class_token("InstanceAdornment")
}

/// Reads the `Adornee` property of `InstanceAdornment`.
@external(javascript, "roblox:get_option", "Adornee")
pub fn adornee(
  self: Instance(GuiBase3d(InstanceAdornment(sub))),
) -> Option(Instance(Unknown))

/// Sets the `Adornee` property of `InstanceAdornment`.
@external(javascript, "roblox:set_option", "Adornee")
pub fn set_adornee(
  self: Instance(GuiBase3d(InstanceAdornment(sub))),
  value value: Option(Instance(sub_1)),
) -> Nil

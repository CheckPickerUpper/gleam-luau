import gleam/option.{type Option}
import roblox/types.{
  type ClassToken, type GuiBase3d, type Instance, type PVAdornment,
  type PVInstance, type Unknown,
}

/// Class token for narrowing values to `PVAdornment`.
pub fn class() -> ClassToken(Instance(GuiBase3d(PVAdornment(Unknown)))) {
  types.class_token("PVAdornment")
}

/// Reads the `Adornee` property of `PVAdornment`.
@external(javascript, "roblox:get_option", "Adornee")
pub fn adornee(
  self: Instance(GuiBase3d(PVAdornment(sub))),
) -> Option(Instance(PVInstance(Unknown)))

/// Sets the `Adornee` property of `PVAdornment`.
@external(javascript, "roblox:set_option", "Adornee")
pub fn set_adornee(
  self: Instance(GuiBase3d(PVAdornment(sub))),
  value value: Option(Instance(PVInstance(sub_1))),
) -> Nil

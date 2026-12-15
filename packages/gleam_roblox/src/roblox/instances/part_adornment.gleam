import gleam/option.{type Option}
import roblox/types.{
  type BasePart, type ClassToken, type GuiBase3d, type Instance, type PVInstance,
  type PartAdornment, type Unknown,
}

/// Class token for narrowing values to `PartAdornment`.
pub fn class() -> ClassToken(Instance(GuiBase3d(PartAdornment(Unknown)))) {
  types.class_token("PartAdornment")
}

/// Reads the `Adornee` property of `PartAdornment`.
@external(javascript, "roblox:get_option", "Adornee")
pub fn adornee(
  self: Instance(GuiBase3d(PartAdornment(sub))),
) -> Option(Instance(PVInstance(BasePart(Unknown))))

/// Sets the `Adornee` property of `PartAdornment`.
@external(javascript, "roblox:set_option", "Adornee")
pub fn set_adornee(
  self: Instance(GuiBase3d(PartAdornment(sub))),
  value value: Option(Instance(PVInstance(BasePart(sub_1)))),
) -> Nil

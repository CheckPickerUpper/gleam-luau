import roblox/types.{
  type ClassToken, type GuiBase3d, type Instance, type PVAdornment,
  type ParabolaAdornment,
}

/// Class token for narrowing values to `ParabolaAdornment`.
pub fn class() -> ClassToken(
  Instance(GuiBase3d(PVAdornment(ParabolaAdornment))),
) {
  types.class_token("ParabolaAdornment")
}

/// Creates a new `ParabolaAdornment` instance.
@external(javascript, "roblox:new", "ParabolaAdornment")
pub fn new() -> Instance(GuiBase3d(PVAdornment(ParabolaAdornment)))

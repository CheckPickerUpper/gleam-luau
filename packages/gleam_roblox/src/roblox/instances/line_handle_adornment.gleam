import roblox/types.{
  type ClassToken, type GuiBase3d, type HandleAdornment, type Instance,
  type LineHandleAdornment, type PVAdornment,
}

/// Class token for narrowing values to `LineHandleAdornment`.
pub fn class() -> ClassToken(
  Instance(GuiBase3d(PVAdornment(HandleAdornment(LineHandleAdornment)))),
) {
  types.class_token("LineHandleAdornment")
}

/// Creates a new `LineHandleAdornment` instance.
@external(javascript, "roblox:new", "LineHandleAdornment")
pub fn new() -> Instance(
  GuiBase3d(PVAdornment(HandleAdornment(LineHandleAdornment))),
)

/// Reads the `Length` property of `LineHandleAdornment`.
@external(javascript, "roblox:get", "Length")
pub fn length(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(LineHandleAdornment)))),
) -> Float

/// Sets the `Length` property of `LineHandleAdornment`.
@external(javascript, "roblox:set", "Length")
pub fn set_length(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(LineHandleAdornment)))),
  value value: Float,
) -> Nil

/// Reads the `Thickness` property of `LineHandleAdornment`.
@external(javascript, "roblox:get", "Thickness")
pub fn thickness(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(LineHandleAdornment)))),
) -> Float

/// Sets the `Thickness` property of `LineHandleAdornment`.
@external(javascript, "roblox:set", "Thickness")
pub fn set_thickness(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(LineHandleAdornment)))),
  value value: Float,
) -> Nil

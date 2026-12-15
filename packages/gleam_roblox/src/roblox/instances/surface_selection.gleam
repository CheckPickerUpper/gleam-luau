import roblox/enums/normal_id
import roblox/types.{
  type ClassToken, type GuiBase3d, type Instance, type PartAdornment,
  type SurfaceSelection,
}

/// Class token for narrowing values to `SurfaceSelection`.
pub fn class() -> ClassToken(
  Instance(GuiBase3d(PartAdornment(SurfaceSelection))),
) {
  types.class_token("SurfaceSelection")
}

/// Creates a new `SurfaceSelection` instance.
@external(javascript, "roblox:new", "SurfaceSelection")
pub fn new() -> Instance(GuiBase3d(PartAdornment(SurfaceSelection)))

/// Reads the `TargetSurface` property of `SurfaceSelection`.
@external(javascript, "roblox:get", "TargetSurface")
pub fn target_surface(
  self: Instance(GuiBase3d(PartAdornment(SurfaceSelection))),
) -> normal_id.NormalId

/// Sets the `TargetSurface` property of `SurfaceSelection`.
@external(javascript, "roblox:set", "TargetSurface")
pub fn set_target_surface(
  self: Instance(GuiBase3d(PartAdornment(SurfaceSelection))),
  value value: normal_id.NormalId,
) -> Nil

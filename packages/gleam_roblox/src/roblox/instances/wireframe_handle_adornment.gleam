import roblox/types.{
  type Array, type ClassToken, type GuiBase3d, type HandleAdornment,
  type Instance, type PVAdornment, type Variant, type Vector3,
  type WireframeHandleAdornment,
}

/// Class token for narrowing values to `WireframeHandleAdornment`.
pub fn class() -> ClassToken(
  Instance(GuiBase3d(PVAdornment(HandleAdornment(WireframeHandleAdornment)))),
) {
  types.class_token("WireframeHandleAdornment")
}

/// Creates a new `WireframeHandleAdornment` instance.
@external(javascript, "roblox:new", "WireframeHandleAdornment")
pub fn new() -> Instance(
  GuiBase3d(PVAdornment(HandleAdornment(WireframeHandleAdornment))),
)

/// Reads the `Scale` property of `WireframeHandleAdornment`.
@external(javascript, "roblox:get", "Scale")
pub fn scale(
  self: Instance(
    GuiBase3d(PVAdornment(HandleAdornment(WireframeHandleAdornment))),
  ),
) -> Vector3

/// Sets the `Scale` property of `WireframeHandleAdornment`.
@external(javascript, "roblox:set", "Scale")
pub fn set_scale(
  self: Instance(
    GuiBase3d(PVAdornment(HandleAdornment(WireframeHandleAdornment))),
  ),
  value value: Vector3,
) -> Nil

/// Reads the `Thickness` property of `WireframeHandleAdornment`.
@external(javascript, "roblox:get", "Thickness")
pub fn thickness(
  self: Instance(
    GuiBase3d(PVAdornment(HandleAdornment(WireframeHandleAdornment))),
  ),
) -> Float

/// Sets the `Thickness` property of `WireframeHandleAdornment`.
@external(javascript, "roblox:set", "Thickness")
pub fn set_thickness(
  self: Instance(
    GuiBase3d(PVAdornment(HandleAdornment(WireframeHandleAdornment))),
  ),
  value value: Float,
) -> Nil

/// Calls `WireframeHandleAdornment:AddLine`.
@external(javascript, "roblox:method", "AddLine")
pub fn add_line(
  self: Instance(
    GuiBase3d(PVAdornment(HandleAdornment(WireframeHandleAdornment))),
  ),
  from from: Vector3,
  to to: Vector3,
) -> Nil

/// Calls `WireframeHandleAdornment:AddLines`.
@external(javascript, "roblox:method", "AddLines")
pub fn add_lines(
  self: Instance(
    GuiBase3d(PVAdornment(HandleAdornment(WireframeHandleAdornment))),
  ),
  points points: Array(Variant),
) -> Nil

/// Calls `WireframeHandleAdornment:AddPath`.
@external(javascript, "roblox:method", "AddPath")
pub fn add_path(
  self: Instance(
    GuiBase3d(PVAdornment(HandleAdornment(WireframeHandleAdornment))),
  ),
  points points: Array(Variant),
  loop loop: Bool,
) -> Nil

/// Calls `WireframeHandleAdornment:AddText`.
@external(javascript, "roblox:method", "AddText")
pub fn add_text(
  self: Instance(
    GuiBase3d(PVAdornment(HandleAdornment(WireframeHandleAdornment))),
  ),
  point point: Vector3,
  text text: String,
  size size: Int,
) -> Nil

/// Calls `WireframeHandleAdornment:Clear`.
@external(javascript, "roblox:method", "Clear")
pub fn clear(
  self: Instance(
    GuiBase3d(PVAdornment(HandleAdornment(WireframeHandleAdornment))),
  ),
) -> Nil

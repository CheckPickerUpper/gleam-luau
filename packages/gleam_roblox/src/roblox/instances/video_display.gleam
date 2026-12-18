import roblox/enums/resampler_mode
import roblox/enums/scale_type
import roblox/types.{
  type Array, type ClassToken, type Color3, type Connection, type GuiBase2d,
  type GuiObject, type Instance, type UDim2, type Unknown, type Variant,
  type Vector2, type VideoDisplay, type Wire, type Yield,
}

/// Class token for narrowing values to `VideoDisplay`.
pub fn class() -> ClassToken(Instance(GuiBase2d(GuiObject(VideoDisplay)))) {
  types.class_token("VideoDisplay")
}

/// Creates a new `VideoDisplay` instance.
@external(javascript, "roblox:new", "VideoDisplay")
pub fn new() -> Instance(GuiBase2d(GuiObject(VideoDisplay)))

/// Reads the `ResampleMode` property of `VideoDisplay`.
@external(javascript, "roblox:get", "ResampleMode")
pub fn resample_mode(
  self: Instance(GuiBase2d(GuiObject(VideoDisplay))),
) -> resampler_mode.ResamplerMode

/// Sets the `ResampleMode` property of `VideoDisplay`.
@external(javascript, "roblox:set", "ResampleMode")
pub fn set_resample_mode(
  self: Instance(GuiBase2d(GuiObject(VideoDisplay))),
  value value: resampler_mode.ResamplerMode,
) -> Nil

/// Reads the `ScaleType` property of `VideoDisplay`.
@external(javascript, "roblox:get", "ScaleType")
pub fn scale_type(
  self: Instance(GuiBase2d(GuiObject(VideoDisplay))),
) -> scale_type.ScaleType

/// Sets the `ScaleType` property of `VideoDisplay`.
@external(javascript, "roblox:set", "ScaleType")
pub fn set_scale_type(
  self: Instance(GuiBase2d(GuiObject(VideoDisplay))),
  value value: scale_type.ScaleType,
) -> Nil

/// Reads the `TileSize` property of `VideoDisplay`.
@external(javascript, "roblox:get", "TileSize")
pub fn tile_size(self: Instance(GuiBase2d(GuiObject(VideoDisplay)))) -> UDim2

/// Sets the `TileSize` property of `VideoDisplay`.
@external(javascript, "roblox:set", "TileSize")
pub fn set_tile_size(
  self: Instance(GuiBase2d(GuiObject(VideoDisplay))),
  value value: UDim2,
) -> Nil

/// Reads the `VideoColor3` property of `VideoDisplay`.
@external(javascript, "roblox:get", "VideoColor3")
pub fn video_color3(
  self: Instance(GuiBase2d(GuiObject(VideoDisplay))),
) -> Color3

/// Sets the `VideoColor3` property of `VideoDisplay`.
@external(javascript, "roblox:set", "VideoColor3")
pub fn set_video_color3(
  self: Instance(GuiBase2d(GuiObject(VideoDisplay))),
  value value: Color3,
) -> Nil

/// Reads the `VideoRectOffset` property of `VideoDisplay`.
@external(javascript, "roblox:get", "VideoRectOffset")
pub fn video_rect_offset(
  self: Instance(GuiBase2d(GuiObject(VideoDisplay))),
) -> Vector2

/// Sets the `VideoRectOffset` property of `VideoDisplay`.
@external(javascript, "roblox:set", "VideoRectOffset")
pub fn set_video_rect_offset(
  self: Instance(GuiBase2d(GuiObject(VideoDisplay))),
  value value: Vector2,
) -> Nil

/// Reads the `VideoRectSize` property of `VideoDisplay`.
@external(javascript, "roblox:get", "VideoRectSize")
pub fn video_rect_size(
  self: Instance(GuiBase2d(GuiObject(VideoDisplay))),
) -> Vector2

/// Sets the `VideoRectSize` property of `VideoDisplay`.
@external(javascript, "roblox:set", "VideoRectSize")
pub fn set_video_rect_size(
  self: Instance(GuiBase2d(GuiObject(VideoDisplay))),
  value value: Vector2,
) -> Nil

/// Reads the `VideoTransparency` property of `VideoDisplay`.
@external(javascript, "roblox:get", "VideoTransparency")
pub fn video_transparency(
  self: Instance(GuiBase2d(GuiObject(VideoDisplay))),
) -> Float

/// Sets the `VideoTransparency` property of `VideoDisplay`.
@external(javascript, "roblox:set", "VideoTransparency")
pub fn set_video_transparency(
  self: Instance(GuiBase2d(GuiObject(VideoDisplay))),
  value value: Float,
) -> Nil

/// Calls `VideoDisplay:GetConnectedWires`.
@external(javascript, "roblox:method_array", "GetConnectedWires")
pub fn get_connected_wires(
  self: Instance(GuiBase2d(GuiObject(VideoDisplay))),
  pin pin: String,
) -> Array(Instance(Unknown))

/// Calls `VideoDisplay:GetInputPins`.
@external(javascript, "roblox:method_array", "GetInputPins")
pub fn get_input_pins(
  self: Instance(GuiBase2d(GuiObject(VideoDisplay))),
) -> Array(Variant)

/// Calls `VideoDisplay:GetOutputPins`.
@external(javascript, "roblox:method_array", "GetOutputPins")
pub fn get_output_pins(
  self: Instance(GuiBase2d(GuiObject(VideoDisplay))),
) -> Array(Variant)

/// Connects to the `VideoDisplay.WiringChanged` event.
@external(javascript, "roblox:event_connect", "WiringChanged")
pub fn on_wiring_changed(
  self: Instance(GuiBase2d(GuiObject(VideoDisplay))),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `VideoDisplay.WiringChanged` event.
@external(javascript, "roblox:event_once", "WiringChanged")
pub fn once_wiring_changed(
  self: Instance(GuiBase2d(GuiObject(VideoDisplay))),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `VideoDisplay.WiringChanged` fires.
@external(javascript, "roblox:event_wait_tuple", "WiringChanged")
pub fn wait_wiring_changed(
  self: Instance(GuiBase2d(GuiObject(VideoDisplay))),
  yield: Yield,
) -> #(Bool, String, Instance(Wire), Instance(Unknown))

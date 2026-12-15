import roblox/types.{
  type ClassToken, type Content, type ContentId, type Instance,
  type ScreenshotHud, type UDim2,
}

/// Class token for narrowing values to `ScreenshotHud`.
pub fn class() -> ClassToken(Instance(ScreenshotHud)) {
  types.class_token("ScreenshotHud")
}

/// Reads the `CameraButtonIcon` property of `ScreenshotHud`.
@external(javascript, "roblox:get", "CameraButtonIcon")
pub fn camera_button_icon(self: Instance(ScreenshotHud)) -> ContentId

/// Sets the `CameraButtonIcon` property of `ScreenshotHud`.
@external(javascript, "roblox:set", "CameraButtonIcon")
pub fn set_camera_button_icon(
  self: Instance(ScreenshotHud),
  value value: ContentId,
) -> Nil

/// Reads the `CameraButtonIconContent` property of `ScreenshotHud`.
@external(javascript, "roblox:get", "CameraButtonIconContent")
pub fn camera_button_icon_content(self: Instance(ScreenshotHud)) -> Content

/// Sets the `CameraButtonIconContent` property of `ScreenshotHud`.
@external(javascript, "roblox:set", "CameraButtonIconContent")
pub fn set_camera_button_icon_content(
  self: Instance(ScreenshotHud),
  value value: Content,
) -> Nil

/// Reads the `CameraButtonPosition` property of `ScreenshotHud`.
@external(javascript, "roblox:get", "CameraButtonPosition")
pub fn camera_button_position(self: Instance(ScreenshotHud)) -> UDim2

/// Sets the `CameraButtonPosition` property of `ScreenshotHud`.
@external(javascript, "roblox:set", "CameraButtonPosition")
pub fn set_camera_button_position(
  self: Instance(ScreenshotHud),
  value value: UDim2,
) -> Nil

/// Reads the `CloseButtonPosition` property of `ScreenshotHud`.
@external(javascript, "roblox:get", "CloseButtonPosition")
pub fn close_button_position(self: Instance(ScreenshotHud)) -> UDim2

/// Sets the `CloseButtonPosition` property of `ScreenshotHud`.
@external(javascript, "roblox:set", "CloseButtonPosition")
pub fn set_close_button_position(
  self: Instance(ScreenshotHud),
  value value: UDim2,
) -> Nil

/// Reads the `CloseWhenScreenshotTaken` property of `ScreenshotHud`.
@external(javascript, "roblox:get", "CloseWhenScreenshotTaken")
pub fn close_when_screenshot_taken(self: Instance(ScreenshotHud)) -> Bool

/// Sets the `CloseWhenScreenshotTaken` property of `ScreenshotHud`.
@external(javascript, "roblox:set", "CloseWhenScreenshotTaken")
pub fn set_close_when_screenshot_taken(
  self: Instance(ScreenshotHud),
  value value: Bool,
) -> Nil

/// Reads the `HideCoreGuiForCaptures` property of `ScreenshotHud`.
@external(javascript, "roblox:get", "HideCoreGuiForCaptures")
pub fn hide_core_gui_for_captures(self: Instance(ScreenshotHud)) -> Bool

/// Sets the `HideCoreGuiForCaptures` property of `ScreenshotHud`.
@external(javascript, "roblox:set", "HideCoreGuiForCaptures")
pub fn set_hide_core_gui_for_captures(
  self: Instance(ScreenshotHud),
  value value: Bool,
) -> Nil

/// Reads the `HidePlayerGuiForCaptures` property of `ScreenshotHud`.
@external(javascript, "roblox:get", "HidePlayerGuiForCaptures")
pub fn hide_player_gui_for_captures(self: Instance(ScreenshotHud)) -> Bool

/// Sets the `HidePlayerGuiForCaptures` property of `ScreenshotHud`.
@external(javascript, "roblox:set", "HidePlayerGuiForCaptures")
pub fn set_hide_player_gui_for_captures(
  self: Instance(ScreenshotHud),
  value value: Bool,
) -> Nil

/// Reads the `Visible` property of `ScreenshotHud`.
@external(javascript, "roblox:get", "Visible")
pub fn visible(self: Instance(ScreenshotHud)) -> Bool

/// Sets the `Visible` property of `ScreenshotHud`.
@external(javascript, "roblox:set", "Visible")
pub fn set_visible(self: Instance(ScreenshotHud), value value: Bool) -> Nil

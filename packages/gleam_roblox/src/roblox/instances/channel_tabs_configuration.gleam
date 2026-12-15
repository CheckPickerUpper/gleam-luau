import roblox/types.{
  type ChannelTabsConfiguration, type ClassToken, type Color3, type Font,
  type Instance, type Vector2,
}

/// Class token for narrowing values to `ChannelTabsConfiguration`.
pub fn class() -> ClassToken(Instance(ChannelTabsConfiguration)) {
  types.class_token("ChannelTabsConfiguration")
}

/// Reads the `AbsolutePosition` property of `ChannelTabsConfiguration`.
@external(javascript, "roblox:get", "AbsolutePosition")
pub fn absolute_position(self: Instance(ChannelTabsConfiguration)) -> Vector2

/// Reads the `AbsoluteSize` property of `ChannelTabsConfiguration`.
@external(javascript, "roblox:get", "AbsoluteSize")
pub fn absolute_size(self: Instance(ChannelTabsConfiguration)) -> Vector2

/// Reads the `BackgroundColor3` property of `ChannelTabsConfiguration`.
@external(javascript, "roblox:get", "BackgroundColor3")
pub fn background_color3(self: Instance(ChannelTabsConfiguration)) -> Color3

/// Sets the `BackgroundColor3` property of `ChannelTabsConfiguration`.
@external(javascript, "roblox:set", "BackgroundColor3")
pub fn set_background_color3(
  self: Instance(ChannelTabsConfiguration),
  value value: Color3,
) -> Nil

/// Reads the `BackgroundTransparency` property of `ChannelTabsConfiguration`.
@external(javascript, "roblox:get", "BackgroundTransparency")
pub fn background_transparency(
  self: Instance(ChannelTabsConfiguration),
) -> Float

/// Sets the `BackgroundTransparency` property of `ChannelTabsConfiguration`.
@external(javascript, "roblox:set", "BackgroundTransparency")
pub fn set_background_transparency(
  self: Instance(ChannelTabsConfiguration),
  value value: Float,
) -> Nil

/// Reads the `Enabled` property of `ChannelTabsConfiguration`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(self: Instance(ChannelTabsConfiguration)) -> Bool

/// Sets the `Enabled` property of `ChannelTabsConfiguration`.
@external(javascript, "roblox:set", "Enabled")
pub fn set_enabled(
  self: Instance(ChannelTabsConfiguration),
  value value: Bool,
) -> Nil

/// Reads the `FontFace` property of `ChannelTabsConfiguration`.
@external(javascript, "roblox:get", "FontFace")
pub fn font_face(self: Instance(ChannelTabsConfiguration)) -> Font

/// Sets the `FontFace` property of `ChannelTabsConfiguration`.
@external(javascript, "roblox:set", "FontFace")
pub fn set_font_face(
  self: Instance(ChannelTabsConfiguration),
  value value: Font,
) -> Nil

/// Reads the `HoverBackgroundColor3` property of `ChannelTabsConfiguration`.
@external(javascript, "roblox:get", "HoverBackgroundColor3")
pub fn hover_background_color3(
  self: Instance(ChannelTabsConfiguration),
) -> Color3

/// Sets the `HoverBackgroundColor3` property of `ChannelTabsConfiguration`.
@external(javascript, "roblox:set", "HoverBackgroundColor3")
pub fn set_hover_background_color3(
  self: Instance(ChannelTabsConfiguration),
  value value: Color3,
) -> Nil

/// Reads the `SelectedTabTextColor3` property of `ChannelTabsConfiguration`.
@external(javascript, "roblox:get", "SelectedTabTextColor3")
pub fn selected_tab_text_color3(
  self: Instance(ChannelTabsConfiguration),
) -> Color3

/// Sets the `SelectedTabTextColor3` property of `ChannelTabsConfiguration`.
@external(javascript, "roblox:set", "SelectedTabTextColor3")
pub fn set_selected_tab_text_color3(
  self: Instance(ChannelTabsConfiguration),
  value value: Color3,
) -> Nil

/// Reads the `TextColor3` property of `ChannelTabsConfiguration`.
@external(javascript, "roblox:get", "TextColor3")
pub fn text_color3(self: Instance(ChannelTabsConfiguration)) -> Color3

/// Sets the `TextColor3` property of `ChannelTabsConfiguration`.
@external(javascript, "roblox:set", "TextColor3")
pub fn set_text_color3(
  self: Instance(ChannelTabsConfiguration),
  value value: Color3,
) -> Nil

/// Reads the `TextSize` property of `ChannelTabsConfiguration`.
@external(javascript, "roblox:get", "TextSize")
pub fn text_size(self: Instance(ChannelTabsConfiguration)) -> Int

/// Sets the `TextSize` property of `ChannelTabsConfiguration`.
@external(javascript, "roblox:set", "TextSize")
pub fn set_text_size(
  self: Instance(ChannelTabsConfiguration),
  value value: Int,
) -> Nil

/// Reads the `TextStrokeColor3` property of `ChannelTabsConfiguration`.
@external(javascript, "roblox:get", "TextStrokeColor3")
pub fn text_stroke_color3(self: Instance(ChannelTabsConfiguration)) -> Color3

/// Sets the `TextStrokeColor3` property of `ChannelTabsConfiguration`.
@external(javascript, "roblox:set", "TextStrokeColor3")
pub fn set_text_stroke_color3(
  self: Instance(ChannelTabsConfiguration),
  value value: Color3,
) -> Nil

/// Reads the `TextStrokeTransparency` property of `ChannelTabsConfiguration`.
@external(javascript, "roblox:get", "TextStrokeTransparency")
pub fn text_stroke_transparency(
  self: Instance(ChannelTabsConfiguration),
) -> Float

/// Sets the `TextStrokeTransparency` property of `ChannelTabsConfiguration`.
@external(javascript, "roblox:set", "TextStrokeTransparency")
pub fn set_text_stroke_transparency(
  self: Instance(ChannelTabsConfiguration),
  value value: Float,
) -> Nil

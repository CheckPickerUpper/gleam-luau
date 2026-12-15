import roblox/types.{
  type BubbleChatConfiguration, type ClassToken, type Color3, type Font,
  type Instance, type Vector3,
}

/// Class token for narrowing values to `BubbleChatConfiguration`.
pub fn class() -> ClassToken(Instance(BubbleChatConfiguration)) {
  types.class_token("BubbleChatConfiguration")
}

/// Reads the `AdorneeName` property of `BubbleChatConfiguration`.
@external(javascript, "roblox:get", "AdorneeName")
pub fn adornee_name(self: Instance(BubbleChatConfiguration)) -> String

/// Sets the `AdorneeName` property of `BubbleChatConfiguration`.
@external(javascript, "roblox:set", "AdorneeName")
pub fn set_adornee_name(
  self: Instance(BubbleChatConfiguration),
  value value: String,
) -> Nil

/// Reads the `BackgroundColor3` property of `BubbleChatConfiguration`.
@external(javascript, "roblox:get", "BackgroundColor3")
pub fn background_color3(self: Instance(BubbleChatConfiguration)) -> Color3

/// Sets the `BackgroundColor3` property of `BubbleChatConfiguration`.
@external(javascript, "roblox:set", "BackgroundColor3")
pub fn set_background_color3(
  self: Instance(BubbleChatConfiguration),
  value value: Color3,
) -> Nil

/// Reads the `BackgroundTransparency` property of `BubbleChatConfiguration`.
@external(javascript, "roblox:get", "BackgroundTransparency")
pub fn background_transparency(self: Instance(BubbleChatConfiguration)) -> Float

/// Sets the `BackgroundTransparency` property of `BubbleChatConfiguration`.
@external(javascript, "roblox:set", "BackgroundTransparency")
pub fn set_background_transparency(
  self: Instance(BubbleChatConfiguration),
  value value: Float,
) -> Nil

/// Reads the `BubbleDuration` property of `BubbleChatConfiguration`.
@external(javascript, "roblox:get", "BubbleDuration")
pub fn bubble_duration(self: Instance(BubbleChatConfiguration)) -> Float

/// Sets the `BubbleDuration` property of `BubbleChatConfiguration`.
@external(javascript, "roblox:set", "BubbleDuration")
pub fn set_bubble_duration(
  self: Instance(BubbleChatConfiguration),
  value value: Float,
) -> Nil

/// Reads the `BubblesSpacing` property of `BubbleChatConfiguration`.
@external(javascript, "roblox:get", "BubblesSpacing")
pub fn bubbles_spacing(self: Instance(BubbleChatConfiguration)) -> Float

/// Sets the `BubblesSpacing` property of `BubbleChatConfiguration`.
@external(javascript, "roblox:set", "BubblesSpacing")
pub fn set_bubbles_spacing(
  self: Instance(BubbleChatConfiguration),
  value value: Float,
) -> Nil

/// Reads the `Enabled` property of `BubbleChatConfiguration`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(self: Instance(BubbleChatConfiguration)) -> Bool

/// Sets the `Enabled` property of `BubbleChatConfiguration`.
@external(javascript, "roblox:set", "Enabled")
pub fn set_enabled(
  self: Instance(BubbleChatConfiguration),
  value value: Bool,
) -> Nil

/// Reads the `FontFace` property of `BubbleChatConfiguration`.
@external(javascript, "roblox:get", "FontFace")
pub fn font_face(self: Instance(BubbleChatConfiguration)) -> Font

/// Sets the `FontFace` property of `BubbleChatConfiguration`.
@external(javascript, "roblox:set", "FontFace")
pub fn set_font_face(
  self: Instance(BubbleChatConfiguration),
  value value: Font,
) -> Nil

/// Reads the `LocalPlayerStudsOffset` property of `BubbleChatConfiguration`.
@external(javascript, "roblox:get", "LocalPlayerStudsOffset")
pub fn local_player_studs_offset(
  self: Instance(BubbleChatConfiguration),
) -> Vector3

/// Sets the `LocalPlayerStudsOffset` property of `BubbleChatConfiguration`.
@external(javascript, "roblox:set", "LocalPlayerStudsOffset")
pub fn set_local_player_studs_offset(
  self: Instance(BubbleChatConfiguration),
  value value: Vector3,
) -> Nil

/// Reads the `MaxBubbles` property of `BubbleChatConfiguration`.
@external(javascript, "roblox:get", "MaxBubbles")
pub fn max_bubbles(self: Instance(BubbleChatConfiguration)) -> Float

/// Sets the `MaxBubbles` property of `BubbleChatConfiguration`.
@external(javascript, "roblox:set", "MaxBubbles")
pub fn set_max_bubbles(
  self: Instance(BubbleChatConfiguration),
  value value: Float,
) -> Nil

/// Reads the `MaxDistance` property of `BubbleChatConfiguration`.
@external(javascript, "roblox:get", "MaxDistance")
pub fn max_distance(self: Instance(BubbleChatConfiguration)) -> Float

/// Sets the `MaxDistance` property of `BubbleChatConfiguration`.
@external(javascript, "roblox:set", "MaxDistance")
pub fn set_max_distance(
  self: Instance(BubbleChatConfiguration),
  value value: Float,
) -> Nil

/// Reads the `MinimizeDistance` property of `BubbleChatConfiguration`.
@external(javascript, "roblox:get", "MinimizeDistance")
pub fn minimize_distance(self: Instance(BubbleChatConfiguration)) -> Float

/// Sets the `MinimizeDistance` property of `BubbleChatConfiguration`.
@external(javascript, "roblox:set", "MinimizeDistance")
pub fn set_minimize_distance(
  self: Instance(BubbleChatConfiguration),
  value value: Float,
) -> Nil

/// Reads the `TailVisible` property of `BubbleChatConfiguration`.
@external(javascript, "roblox:get", "TailVisible")
pub fn tail_visible(self: Instance(BubbleChatConfiguration)) -> Bool

/// Sets the `TailVisible` property of `BubbleChatConfiguration`.
@external(javascript, "roblox:set", "TailVisible")
pub fn set_tail_visible(
  self: Instance(BubbleChatConfiguration),
  value value: Bool,
) -> Nil

/// Reads the `TextColor3` property of `BubbleChatConfiguration`.
@external(javascript, "roblox:get", "TextColor3")
pub fn text_color3(self: Instance(BubbleChatConfiguration)) -> Color3

/// Sets the `TextColor3` property of `BubbleChatConfiguration`.
@external(javascript, "roblox:set", "TextColor3")
pub fn set_text_color3(
  self: Instance(BubbleChatConfiguration),
  value value: Color3,
) -> Nil

/// Reads the `TextSize` property of `BubbleChatConfiguration`.
@external(javascript, "roblox:get", "TextSize")
pub fn text_size(self: Instance(BubbleChatConfiguration)) -> Int

/// Sets the `TextSize` property of `BubbleChatConfiguration`.
@external(javascript, "roblox:set", "TextSize")
pub fn set_text_size(
  self: Instance(BubbleChatConfiguration),
  value value: Int,
) -> Nil

/// Reads the `VerticalStudsOffset` property of `BubbleChatConfiguration`.
@external(javascript, "roblox:get", "VerticalStudsOffset")
pub fn vertical_studs_offset(self: Instance(BubbleChatConfiguration)) -> Float

/// Sets the `VerticalStudsOffset` property of `BubbleChatConfiguration`.
@external(javascript, "roblox:set", "VerticalStudsOffset")
pub fn set_vertical_studs_offset(
  self: Instance(BubbleChatConfiguration),
  value value: Float,
) -> Nil

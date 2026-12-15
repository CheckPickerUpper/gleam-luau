import roblox/enums/text_direction
import roblox/enums/text_truncate
import roblox/enums/text_x_alignment
import roblox/enums/text_y_alignment
import roblox/types.{
  type ClassToken, type Color3, type Font, type GuiBase2d, type GuiObject,
  type Instance, type TextLabel, type Vector2,
}

/// Class token for narrowing values to `TextLabel`.
pub fn class() -> ClassToken(Instance(GuiBase2d(GuiObject(TextLabel)))) {
  types.class_token("TextLabel")
}

/// Creates a new `TextLabel` instance.
@external(javascript, "roblox:new", "TextLabel")
pub fn new() -> Instance(GuiBase2d(GuiObject(TextLabel)))

/// Reads the `ContentText` property of `TextLabel`.
@external(javascript, "roblox:get", "ContentText")
pub fn content_text(self: Instance(GuiBase2d(GuiObject(TextLabel)))) -> String

/// Reads the `FontFace` property of `TextLabel`.
@external(javascript, "roblox:get", "FontFace")
pub fn font_face(self: Instance(GuiBase2d(GuiObject(TextLabel)))) -> Font

/// Sets the `FontFace` property of `TextLabel`.
@external(javascript, "roblox:set", "FontFace")
pub fn set_font_face(
  self: Instance(GuiBase2d(GuiObject(TextLabel))),
  value value: Font,
) -> Nil

/// Reads the `LineHeight` property of `TextLabel`.
@external(javascript, "roblox:get", "LineHeight")
pub fn line_height(self: Instance(GuiBase2d(GuiObject(TextLabel)))) -> Float

/// Sets the `LineHeight` property of `TextLabel`.
@external(javascript, "roblox:set", "LineHeight")
pub fn set_line_height(
  self: Instance(GuiBase2d(GuiObject(TextLabel))),
  value value: Float,
) -> Nil

/// Reads the `MaxVisibleGraphemes` property of `TextLabel`.
@external(javascript, "roblox:get", "MaxVisibleGraphemes")
pub fn max_visible_graphemes(
  self: Instance(GuiBase2d(GuiObject(TextLabel))),
) -> Int

/// Sets the `MaxVisibleGraphemes` property of `TextLabel`.
@external(javascript, "roblox:set", "MaxVisibleGraphemes")
pub fn set_max_visible_graphemes(
  self: Instance(GuiBase2d(GuiObject(TextLabel))),
  value value: Int,
) -> Nil

/// Reads the `OpenTypeFeatures` property of `TextLabel`.
@external(javascript, "roblox:get", "OpenTypeFeatures")
pub fn open_type_features(
  self: Instance(GuiBase2d(GuiObject(TextLabel))),
) -> String

/// Sets the `OpenTypeFeatures` property of `TextLabel`.
@external(javascript, "roblox:set", "OpenTypeFeatures")
pub fn set_open_type_features(
  self: Instance(GuiBase2d(GuiObject(TextLabel))),
  value value: String,
) -> Nil

/// Reads the `OpenTypeFeaturesError` property of `TextLabel`.
@external(javascript, "roblox:get", "OpenTypeFeaturesError")
pub fn open_type_features_error(
  self: Instance(GuiBase2d(GuiObject(TextLabel))),
) -> String

/// Reads the `RichText` property of `TextLabel`.
@external(javascript, "roblox:get", "RichText")
pub fn rich_text(self: Instance(GuiBase2d(GuiObject(TextLabel)))) -> Bool

/// Sets the `RichText` property of `TextLabel`.
@external(javascript, "roblox:set", "RichText")
pub fn set_rich_text(
  self: Instance(GuiBase2d(GuiObject(TextLabel))),
  value value: Bool,
) -> Nil

/// Reads the `Text` property of `TextLabel`.
@external(javascript, "roblox:get", "Text")
pub fn text(self: Instance(GuiBase2d(GuiObject(TextLabel)))) -> String

/// Sets the `Text` property of `TextLabel`.
@external(javascript, "roblox:set", "Text")
pub fn set_text(
  self: Instance(GuiBase2d(GuiObject(TextLabel))),
  value value: String,
) -> Nil

/// Reads the `TextBounds` property of `TextLabel`.
@external(javascript, "roblox:get", "TextBounds")
pub fn text_bounds(self: Instance(GuiBase2d(GuiObject(TextLabel)))) -> Vector2

/// Reads the `TextColor3` property of `TextLabel`.
@external(javascript, "roblox:get", "TextColor3")
pub fn text_color3(self: Instance(GuiBase2d(GuiObject(TextLabel)))) -> Color3

/// Sets the `TextColor3` property of `TextLabel`.
@external(javascript, "roblox:set", "TextColor3")
pub fn set_text_color3(
  self: Instance(GuiBase2d(GuiObject(TextLabel))),
  value value: Color3,
) -> Nil

/// Reads the `TextDirection` property of `TextLabel`.
@external(javascript, "roblox:get", "TextDirection")
pub fn text_direction(
  self: Instance(GuiBase2d(GuiObject(TextLabel))),
) -> text_direction.TextDirection

/// Sets the `TextDirection` property of `TextLabel`.
@external(javascript, "roblox:set", "TextDirection")
pub fn set_text_direction(
  self: Instance(GuiBase2d(GuiObject(TextLabel))),
  value value: text_direction.TextDirection,
) -> Nil

/// Reads the `TextFits` property of `TextLabel`.
@external(javascript, "roblox:get", "TextFits")
pub fn text_fits(self: Instance(GuiBase2d(GuiObject(TextLabel)))) -> Bool

/// Reads the `TextScaled` property of `TextLabel`.
@external(javascript, "roblox:get", "TextScaled")
pub fn text_scaled(self: Instance(GuiBase2d(GuiObject(TextLabel)))) -> Bool

/// Sets the `TextScaled` property of `TextLabel`.
@external(javascript, "roblox:set", "TextScaled")
pub fn set_text_scaled(
  self: Instance(GuiBase2d(GuiObject(TextLabel))),
  value value: Bool,
) -> Nil

/// Reads the `TextSize` property of `TextLabel`.
@external(javascript, "roblox:get", "TextSize")
pub fn text_size(self: Instance(GuiBase2d(GuiObject(TextLabel)))) -> Float

/// Sets the `TextSize` property of `TextLabel`.
@external(javascript, "roblox:set", "TextSize")
pub fn set_text_size(
  self: Instance(GuiBase2d(GuiObject(TextLabel))),
  value value: Float,
) -> Nil

/// Reads the `TextStrokeColor3` property of `TextLabel`.
@external(javascript, "roblox:get", "TextStrokeColor3")
pub fn text_stroke_color3(
  self: Instance(GuiBase2d(GuiObject(TextLabel))),
) -> Color3

/// Sets the `TextStrokeColor3` property of `TextLabel`.
@external(javascript, "roblox:set", "TextStrokeColor3")
pub fn set_text_stroke_color3(
  self: Instance(GuiBase2d(GuiObject(TextLabel))),
  value value: Color3,
) -> Nil

/// Reads the `TextStrokeTransparency` property of `TextLabel`.
@external(javascript, "roblox:get", "TextStrokeTransparency")
pub fn text_stroke_transparency(
  self: Instance(GuiBase2d(GuiObject(TextLabel))),
) -> Float

/// Sets the `TextStrokeTransparency` property of `TextLabel`.
@external(javascript, "roblox:set", "TextStrokeTransparency")
pub fn set_text_stroke_transparency(
  self: Instance(GuiBase2d(GuiObject(TextLabel))),
  value value: Float,
) -> Nil

/// Reads the `TextTransparency` property of `TextLabel`.
@external(javascript, "roblox:get", "TextTransparency")
pub fn text_transparency(
  self: Instance(GuiBase2d(GuiObject(TextLabel))),
) -> Float

/// Sets the `TextTransparency` property of `TextLabel`.
@external(javascript, "roblox:set", "TextTransparency")
pub fn set_text_transparency(
  self: Instance(GuiBase2d(GuiObject(TextLabel))),
  value value: Float,
) -> Nil

/// Reads the `TextTruncate` property of `TextLabel`.
@external(javascript, "roblox:get", "TextTruncate")
pub fn text_truncate(
  self: Instance(GuiBase2d(GuiObject(TextLabel))),
) -> text_truncate.TextTruncate

/// Sets the `TextTruncate` property of `TextLabel`.
@external(javascript, "roblox:set", "TextTruncate")
pub fn set_text_truncate(
  self: Instance(GuiBase2d(GuiObject(TextLabel))),
  value value: text_truncate.TextTruncate,
) -> Nil

/// Reads the `TextWrapped` property of `TextLabel`.
@external(javascript, "roblox:get", "TextWrapped")
pub fn text_wrapped(self: Instance(GuiBase2d(GuiObject(TextLabel)))) -> Bool

/// Sets the `TextWrapped` property of `TextLabel`.
@external(javascript, "roblox:set", "TextWrapped")
pub fn set_text_wrapped(
  self: Instance(GuiBase2d(GuiObject(TextLabel))),
  value value: Bool,
) -> Nil

/// Reads the `TextXAlignment` property of `TextLabel`.
@external(javascript, "roblox:get", "TextXAlignment")
pub fn text_x_alignment(
  self: Instance(GuiBase2d(GuiObject(TextLabel))),
) -> text_x_alignment.TextXAlignment

/// Sets the `TextXAlignment` property of `TextLabel`.
@external(javascript, "roblox:set", "TextXAlignment")
pub fn set_text_x_alignment(
  self: Instance(GuiBase2d(GuiObject(TextLabel))),
  value value: text_x_alignment.TextXAlignment,
) -> Nil

/// Reads the `TextYAlignment` property of `TextLabel`.
@external(javascript, "roblox:get", "TextYAlignment")
pub fn text_y_alignment(
  self: Instance(GuiBase2d(GuiObject(TextLabel))),
) -> text_y_alignment.TextYAlignment

/// Sets the `TextYAlignment` property of `TextLabel`.
@external(javascript, "roblox:set", "TextYAlignment")
pub fn set_text_y_alignment(
  self: Instance(GuiBase2d(GuiObject(TextLabel))),
  value value: text_y_alignment.TextYAlignment,
) -> Nil

import gleam/option.{type Option}
import roblox/enums/text_x_alignment
import roblox/enums/text_y_alignment
import roblox/types.{
  type ClassToken, type Color3, type Content, type Font, type GuiBase2d,
  type GuiObject, type InputAction, type InputActionLabel, type Instance,
}

/// Class token for narrowing values to `InputActionLabel`.
pub fn class() -> ClassToken(Instance(GuiBase2d(GuiObject(InputActionLabel)))) {
  types.class_token("InputActionLabel")
}

/// Creates a new `InputActionLabel` instance.
@external(javascript, "roblox:new", "InputActionLabel")
pub fn new() -> Instance(GuiBase2d(GuiObject(InputActionLabel)))

/// Reads the `FontFace` property of `InputActionLabel`.
@external(javascript, "roblox:get", "FontFace")
pub fn font_face(self: Instance(GuiBase2d(GuiObject(InputActionLabel)))) -> Font

/// Sets the `FontFace` property of `InputActionLabel`.
@external(javascript, "roblox:set", "FontFace")
pub fn set_font_face(
  self: Instance(GuiBase2d(GuiObject(InputActionLabel))),
  value value: Font,
) -> Nil

/// Reads the `ImageColor3` property of `InputActionLabel`.
@external(javascript, "roblox:get", "ImageColor3")
pub fn image_color3(
  self: Instance(GuiBase2d(GuiObject(InputActionLabel))),
) -> Color3

/// Sets the `ImageColor3` property of `InputActionLabel`.
@external(javascript, "roblox:set", "ImageColor3")
pub fn set_image_color3(
  self: Instance(GuiBase2d(GuiObject(InputActionLabel))),
  value value: Color3,
) -> Nil

/// Reads the `ImageTransparency` property of `InputActionLabel`.
@external(javascript, "roblox:get", "ImageTransparency")
pub fn image_transparency(
  self: Instance(GuiBase2d(GuiObject(InputActionLabel))),
) -> Float

/// Sets the `ImageTransparency` property of `InputActionLabel`.
@external(javascript, "roblox:set", "ImageTransparency")
pub fn set_image_transparency(
  self: Instance(GuiBase2d(GuiObject(InputActionLabel))),
  value value: Float,
) -> Nil

/// Reads the `InputAction` property of `InputActionLabel`.
@external(javascript, "roblox:get_option", "InputAction")
pub fn input_action(
  self: Instance(GuiBase2d(GuiObject(InputActionLabel))),
) -> Option(Instance(InputAction))

/// Sets the `InputAction` property of `InputActionLabel`.
@external(javascript, "roblox:set_option", "InputAction")
pub fn set_input_action(
  self: Instance(GuiBase2d(GuiObject(InputActionLabel))),
  value value: Option(Instance(InputAction)),
) -> Nil

/// Reads the `ResolvedImageContent` property of `InputActionLabel`.
@external(javascript, "roblox:get", "ResolvedImageContent")
pub fn resolved_image_content(
  self: Instance(GuiBase2d(GuiObject(InputActionLabel))),
) -> Content

/// Reads the `ResolvedText` property of `InputActionLabel`.
@external(javascript, "roblox:get", "ResolvedText")
pub fn resolved_text(
  self: Instance(GuiBase2d(GuiObject(InputActionLabel))),
) -> String

/// Reads the `TextColor3` property of `InputActionLabel`.
@external(javascript, "roblox:get", "TextColor3")
pub fn text_color3(
  self: Instance(GuiBase2d(GuiObject(InputActionLabel))),
) -> Color3

/// Sets the `TextColor3` property of `InputActionLabel`.
@external(javascript, "roblox:set", "TextColor3")
pub fn set_text_color3(
  self: Instance(GuiBase2d(GuiObject(InputActionLabel))),
  value value: Color3,
) -> Nil

/// Reads the `TextSize` property of `InputActionLabel`.
@external(javascript, "roblox:get", "TextSize")
pub fn text_size(
  self: Instance(GuiBase2d(GuiObject(InputActionLabel))),
) -> Float

/// Sets the `TextSize` property of `InputActionLabel`.
@external(javascript, "roblox:set", "TextSize")
pub fn set_text_size(
  self: Instance(GuiBase2d(GuiObject(InputActionLabel))),
  value value: Float,
) -> Nil

/// Reads the `TextTransparency` property of `InputActionLabel`.
@external(javascript, "roblox:get", "TextTransparency")
pub fn text_transparency(
  self: Instance(GuiBase2d(GuiObject(InputActionLabel))),
) -> Float

/// Sets the `TextTransparency` property of `InputActionLabel`.
@external(javascript, "roblox:set", "TextTransparency")
pub fn set_text_transparency(
  self: Instance(GuiBase2d(GuiObject(InputActionLabel))),
  value value: Float,
) -> Nil

/// Reads the `TextWrapped` property of `InputActionLabel`.
@external(javascript, "roblox:get", "TextWrapped")
pub fn text_wrapped(
  self: Instance(GuiBase2d(GuiObject(InputActionLabel))),
) -> Bool

/// Sets the `TextWrapped` property of `InputActionLabel`.
@external(javascript, "roblox:set", "TextWrapped")
pub fn set_text_wrapped(
  self: Instance(GuiBase2d(GuiObject(InputActionLabel))),
  value value: Bool,
) -> Nil

/// Reads the `TextXAlignment` property of `InputActionLabel`.
@external(javascript, "roblox:get", "TextXAlignment")
pub fn text_x_alignment(
  self: Instance(GuiBase2d(GuiObject(InputActionLabel))),
) -> text_x_alignment.TextXAlignment

/// Sets the `TextXAlignment` property of `InputActionLabel`.
@external(javascript, "roblox:set", "TextXAlignment")
pub fn set_text_x_alignment(
  self: Instance(GuiBase2d(GuiObject(InputActionLabel))),
  value value: text_x_alignment.TextXAlignment,
) -> Nil

/// Reads the `TextYAlignment` property of `InputActionLabel`.
@external(javascript, "roblox:get", "TextYAlignment")
pub fn text_y_alignment(
  self: Instance(GuiBase2d(GuiObject(InputActionLabel))),
) -> text_y_alignment.TextYAlignment

/// Sets the `TextYAlignment` property of `InputActionLabel`.
@external(javascript, "roblox:set", "TextYAlignment")
pub fn set_text_y_alignment(
  self: Instance(GuiBase2d(GuiObject(InputActionLabel))),
  value value: text_y_alignment.TextYAlignment,
) -> Nil

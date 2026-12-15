import roblox/enums/text_direction
import roblox/enums/text_truncate
import roblox/enums/text_x_alignment
import roblox/enums/text_y_alignment
import roblox/types.{
  type ClassToken, type Color3, type Connection, type Font, type GuiBase2d,
  type GuiObject, type InputObject, type Instance, type TextBox, type Vector2,
  type Yield,
}

/// Class token for narrowing values to `TextBox`.
pub fn class() -> ClassToken(Instance(GuiBase2d(GuiObject(TextBox)))) {
  types.class_token("TextBox")
}

/// Creates a new `TextBox` instance.
@external(javascript, "roblox:new", "TextBox")
pub fn new() -> Instance(GuiBase2d(GuiObject(TextBox)))

/// Reads the `ClearTextOnFocus` property of `TextBox`.
@external(javascript, "roblox:get", "ClearTextOnFocus")
pub fn clear_text_on_focus(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
) -> Bool

/// Sets the `ClearTextOnFocus` property of `TextBox`.
@external(javascript, "roblox:set", "ClearTextOnFocus")
pub fn set_clear_text_on_focus(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
  value value: Bool,
) -> Nil

/// Reads the `ContentText` property of `TextBox`.
@external(javascript, "roblox:get", "ContentText")
pub fn content_text(self: Instance(GuiBase2d(GuiObject(TextBox)))) -> String

/// Reads the `CursorPosition` property of `TextBox`.
@external(javascript, "roblox:get", "CursorPosition")
pub fn cursor_position(self: Instance(GuiBase2d(GuiObject(TextBox)))) -> Int

/// Sets the `CursorPosition` property of `TextBox`.
@external(javascript, "roblox:set", "CursorPosition")
pub fn set_cursor_position(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
  value value: Int,
) -> Nil

/// Reads the `FontFace` property of `TextBox`.
@external(javascript, "roblox:get", "FontFace")
pub fn font_face(self: Instance(GuiBase2d(GuiObject(TextBox)))) -> Font

/// Sets the `FontFace` property of `TextBox`.
@external(javascript, "roblox:set", "FontFace")
pub fn set_font_face(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
  value value: Font,
) -> Nil

/// Reads the `LineHeight` property of `TextBox`.
@external(javascript, "roblox:get", "LineHeight")
pub fn line_height(self: Instance(GuiBase2d(GuiObject(TextBox)))) -> Float

/// Sets the `LineHeight` property of `TextBox`.
@external(javascript, "roblox:set", "LineHeight")
pub fn set_line_height(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
  value value: Float,
) -> Nil

/// Reads the `MaxVisibleGraphemes` property of `TextBox`.
@external(javascript, "roblox:get", "MaxVisibleGraphemes")
pub fn max_visible_graphemes(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
) -> Int

/// Sets the `MaxVisibleGraphemes` property of `TextBox`.
@external(javascript, "roblox:set", "MaxVisibleGraphemes")
pub fn set_max_visible_graphemes(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
  value value: Int,
) -> Nil

/// Reads the `MultiLine` property of `TextBox`.
@external(javascript, "roblox:get", "MultiLine")
pub fn multi_line(self: Instance(GuiBase2d(GuiObject(TextBox)))) -> Bool

/// Sets the `MultiLine` property of `TextBox`.
@external(javascript, "roblox:set", "MultiLine")
pub fn set_multi_line(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
  value value: Bool,
) -> Nil

/// Reads the `OpenTypeFeatures` property of `TextBox`.
@external(javascript, "roblox:get", "OpenTypeFeatures")
pub fn open_type_features(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
) -> String

/// Sets the `OpenTypeFeatures` property of `TextBox`.
@external(javascript, "roblox:set", "OpenTypeFeatures")
pub fn set_open_type_features(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
  value value: String,
) -> Nil

/// Reads the `OpenTypeFeaturesError` property of `TextBox`.
@external(javascript, "roblox:get", "OpenTypeFeaturesError")
pub fn open_type_features_error(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
) -> String

/// Reads the `PlaceholderColor3` property of `TextBox`.
@external(javascript, "roblox:get", "PlaceholderColor3")
pub fn placeholder_color3(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
) -> Color3

/// Sets the `PlaceholderColor3` property of `TextBox`.
@external(javascript, "roblox:set", "PlaceholderColor3")
pub fn set_placeholder_color3(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
  value value: Color3,
) -> Nil

/// Reads the `PlaceholderText` property of `TextBox`.
@external(javascript, "roblox:get", "PlaceholderText")
pub fn placeholder_text(self: Instance(GuiBase2d(GuiObject(TextBox)))) -> String

/// Sets the `PlaceholderText` property of `TextBox`.
@external(javascript, "roblox:set", "PlaceholderText")
pub fn set_placeholder_text(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
  value value: String,
) -> Nil

/// Reads the `RichText` property of `TextBox`.
@external(javascript, "roblox:get", "RichText")
pub fn rich_text(self: Instance(GuiBase2d(GuiObject(TextBox)))) -> Bool

/// Sets the `RichText` property of `TextBox`.
@external(javascript, "roblox:set", "RichText")
pub fn set_rich_text(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
  value value: Bool,
) -> Nil

/// Reads the `SelectionStart` property of `TextBox`.
@external(javascript, "roblox:get", "SelectionStart")
pub fn selection_start(self: Instance(GuiBase2d(GuiObject(TextBox)))) -> Int

/// Sets the `SelectionStart` property of `TextBox`.
@external(javascript, "roblox:set", "SelectionStart")
pub fn set_selection_start(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
  value value: Int,
) -> Nil

/// Reads the `ShowNativeInput` property of `TextBox`.
@external(javascript, "roblox:get", "ShowNativeInput")
pub fn show_native_input(self: Instance(GuiBase2d(GuiObject(TextBox)))) -> Bool

/// Sets the `ShowNativeInput` property of `TextBox`.
@external(javascript, "roblox:set", "ShowNativeInput")
pub fn set_show_native_input(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
  value value: Bool,
) -> Nil

/// Reads the `Text` property of `TextBox`.
@external(javascript, "roblox:get", "Text")
pub fn text(self: Instance(GuiBase2d(GuiObject(TextBox)))) -> String

/// Sets the `Text` property of `TextBox`.
@external(javascript, "roblox:set", "Text")
pub fn set_text(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
  value value: String,
) -> Nil

/// Reads the `TextBounds` property of `TextBox`.
@external(javascript, "roblox:get", "TextBounds")
pub fn text_bounds(self: Instance(GuiBase2d(GuiObject(TextBox)))) -> Vector2

/// Reads the `TextColor3` property of `TextBox`.
@external(javascript, "roblox:get", "TextColor3")
pub fn text_color3(self: Instance(GuiBase2d(GuiObject(TextBox)))) -> Color3

/// Sets the `TextColor3` property of `TextBox`.
@external(javascript, "roblox:set", "TextColor3")
pub fn set_text_color3(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
  value value: Color3,
) -> Nil

/// Reads the `TextDirection` property of `TextBox`.
@external(javascript, "roblox:get", "TextDirection")
pub fn text_direction(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
) -> text_direction.TextDirection

/// Sets the `TextDirection` property of `TextBox`.
@external(javascript, "roblox:set", "TextDirection")
pub fn set_text_direction(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
  value value: text_direction.TextDirection,
) -> Nil

/// Reads the `TextEditable` property of `TextBox`.
@external(javascript, "roblox:get", "TextEditable")
pub fn text_editable(self: Instance(GuiBase2d(GuiObject(TextBox)))) -> Bool

/// Sets the `TextEditable` property of `TextBox`.
@external(javascript, "roblox:set", "TextEditable")
pub fn set_text_editable(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
  value value: Bool,
) -> Nil

/// Reads the `TextFits` property of `TextBox`.
@external(javascript, "roblox:get", "TextFits")
pub fn text_fits(self: Instance(GuiBase2d(GuiObject(TextBox)))) -> Bool

/// Reads the `TextScaled` property of `TextBox`.
@external(javascript, "roblox:get", "TextScaled")
pub fn text_scaled(self: Instance(GuiBase2d(GuiObject(TextBox)))) -> Bool

/// Sets the `TextScaled` property of `TextBox`.
@external(javascript, "roblox:set", "TextScaled")
pub fn set_text_scaled(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
  value value: Bool,
) -> Nil

/// Reads the `TextSize` property of `TextBox`.
@external(javascript, "roblox:get", "TextSize")
pub fn text_size(self: Instance(GuiBase2d(GuiObject(TextBox)))) -> Float

/// Sets the `TextSize` property of `TextBox`.
@external(javascript, "roblox:set", "TextSize")
pub fn set_text_size(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
  value value: Float,
) -> Nil

/// Reads the `TextStrokeColor3` property of `TextBox`.
@external(javascript, "roblox:get", "TextStrokeColor3")
pub fn text_stroke_color3(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
) -> Color3

/// Sets the `TextStrokeColor3` property of `TextBox`.
@external(javascript, "roblox:set", "TextStrokeColor3")
pub fn set_text_stroke_color3(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
  value value: Color3,
) -> Nil

/// Reads the `TextStrokeTransparency` property of `TextBox`.
@external(javascript, "roblox:get", "TextStrokeTransparency")
pub fn text_stroke_transparency(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
) -> Float

/// Sets the `TextStrokeTransparency` property of `TextBox`.
@external(javascript, "roblox:set", "TextStrokeTransparency")
pub fn set_text_stroke_transparency(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
  value value: Float,
) -> Nil

/// Reads the `TextTransparency` property of `TextBox`.
@external(javascript, "roblox:get", "TextTransparency")
pub fn text_transparency(self: Instance(GuiBase2d(GuiObject(TextBox)))) -> Float

/// Sets the `TextTransparency` property of `TextBox`.
@external(javascript, "roblox:set", "TextTransparency")
pub fn set_text_transparency(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
  value value: Float,
) -> Nil

/// Reads the `TextTruncate` property of `TextBox`.
@external(javascript, "roblox:get", "TextTruncate")
pub fn text_truncate(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
) -> text_truncate.TextTruncate

/// Sets the `TextTruncate` property of `TextBox`.
@external(javascript, "roblox:set", "TextTruncate")
pub fn set_text_truncate(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
  value value: text_truncate.TextTruncate,
) -> Nil

/// Reads the `TextWrapped` property of `TextBox`.
@external(javascript, "roblox:get", "TextWrapped")
pub fn text_wrapped(self: Instance(GuiBase2d(GuiObject(TextBox)))) -> Bool

/// Sets the `TextWrapped` property of `TextBox`.
@external(javascript, "roblox:set", "TextWrapped")
pub fn set_text_wrapped(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
  value value: Bool,
) -> Nil

/// Reads the `TextXAlignment` property of `TextBox`.
@external(javascript, "roblox:get", "TextXAlignment")
pub fn text_x_alignment(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
) -> text_x_alignment.TextXAlignment

/// Sets the `TextXAlignment` property of `TextBox`.
@external(javascript, "roblox:set", "TextXAlignment")
pub fn set_text_x_alignment(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
  value value: text_x_alignment.TextXAlignment,
) -> Nil

/// Reads the `TextYAlignment` property of `TextBox`.
@external(javascript, "roblox:get", "TextYAlignment")
pub fn text_y_alignment(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
) -> text_y_alignment.TextYAlignment

/// Sets the `TextYAlignment` property of `TextBox`.
@external(javascript, "roblox:set", "TextYAlignment")
pub fn set_text_y_alignment(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
  value value: text_y_alignment.TextYAlignment,
) -> Nil

/// Calls `TextBox:CaptureFocus`.
@external(javascript, "roblox:method", "CaptureFocus")
pub fn capture_focus(self: Instance(GuiBase2d(GuiObject(TextBox)))) -> Nil

/// Calls `TextBox:IsFocused`.
@external(javascript, "roblox:method", "IsFocused")
pub fn is_focused(self: Instance(GuiBase2d(GuiObject(TextBox)))) -> Bool

/// Calls `TextBox:ReleaseFocus`.
@external(javascript, "roblox:method", "ReleaseFocus")
pub fn release_focus(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
  submitted submitted: Bool,
) -> Nil

/// Connects to the `TextBox.FocusLost` event.
@external(javascript, "roblox:event_connect", "FocusLost")
pub fn on_focus_lost(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
  notify: fn(Bool, Instance(InputObject)) -> Nil,
) -> Connection

/// Connects once to the `TextBox.FocusLost` event.
@external(javascript, "roblox:event_once", "FocusLost")
pub fn once_focus_lost(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
  notify: fn(Bool, Instance(InputObject)) -> Nil,
) -> Connection

/// Yields until `TextBox.FocusLost` fires.
@external(javascript, "roblox:event_wait_tuple", "FocusLost")
pub fn wait_focus_lost(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
  yield: Yield,
) -> #(Bool, Instance(InputObject))

/// Connects to the `TextBox.Focused` event.
@external(javascript, "roblox:event_connect", "Focused")
pub fn on_focused(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `TextBox.Focused` event.
@external(javascript, "roblox:event_once", "Focused")
pub fn once_focused(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `TextBox.Focused` fires.
@external(javascript, "roblox:event_wait", "Focused")
pub fn wait_focused(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
  yield: Yield,
) -> Nil

/// Connects to the `TextBox.ReturnPressedFromOnScreenKeyboard` event.
@external(javascript, "roblox:event_connect", "ReturnPressedFromOnScreenKeyboard")
pub fn on_return_pressed_from_on_screen_keyboard(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `TextBox.ReturnPressedFromOnScreenKeyboard` event.
@external(javascript, "roblox:event_once", "ReturnPressedFromOnScreenKeyboard")
pub fn once_return_pressed_from_on_screen_keyboard(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `TextBox.ReturnPressedFromOnScreenKeyboard` fires.
@external(javascript, "roblox:event_wait", "ReturnPressedFromOnScreenKeyboard")
pub fn wait_return_pressed_from_on_screen_keyboard(
  self: Instance(GuiBase2d(GuiObject(TextBox))),
  yield: Yield,
) -> Nil

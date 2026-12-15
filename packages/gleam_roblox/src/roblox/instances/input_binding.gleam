import gleam/option.{type Option}
import roblox/enums/input_binding_type
import roblox/enums/key_code
import roblox/types.{
  type ClassToken, type Content, type GuiBase2d, type GuiButton, type GuiObject,
  type InputBinding, type Instance, type NumberRange, type Unknown, type Variant,
  type Vector2, type Vector3,
}

/// Class token for narrowing values to `InputBinding`.
pub fn class() -> ClassToken(Instance(InputBinding)) {
  types.class_token("InputBinding")
}

/// Creates a new `InputBinding` instance.
@external(javascript, "roblox:new", "InputBinding")
pub fn new() -> Instance(InputBinding)

/// Reads the `Backward` property of `InputBinding`.
@external(javascript, "roblox:get", "Backward")
pub fn backward(self: Instance(InputBinding)) -> key_code.KeyCode

/// Sets the `Backward` property of `InputBinding`.
@external(javascript, "roblox:set", "Backward")
pub fn set_backward(
  self: Instance(InputBinding),
  value value: key_code.KeyCode,
) -> Nil

/// Reads the `ClampMagnitudeToOne` property of `InputBinding`.
@external(javascript, "roblox:get", "ClampMagnitudeToOne")
pub fn clamp_magnitude_to_one(self: Instance(InputBinding)) -> Bool

/// Sets the `ClampMagnitudeToOne` property of `InputBinding`.
@external(javascript, "roblox:set", "ClampMagnitudeToOne")
pub fn set_clamp_magnitude_to_one(
  self: Instance(InputBinding),
  value value: Bool,
) -> Nil

/// Reads the `Deadzone` property of `InputBinding`.
@external(javascript, "roblox:get", "Deadzone")
pub fn deadzone(self: Instance(InputBinding)) -> NumberRange

/// Sets the `Deadzone` property of `InputBinding`.
@external(javascript, "roblox:set", "Deadzone")
pub fn set_deadzone(
  self: Instance(InputBinding),
  value value: NumberRange,
) -> Nil

/// Reads the `DisplayImage` property of `InputBinding`.
@external(javascript, "roblox:get", "DisplayImage")
pub fn display_image(self: Instance(InputBinding)) -> Content

/// Sets the `DisplayImage` property of `InputBinding`.
@external(javascript, "roblox:set", "DisplayImage")
pub fn set_display_image(
  self: Instance(InputBinding),
  value value: Content,
) -> Nil

/// Reads the `DisplayName` property of `InputBinding`.
@external(javascript, "roblox:get", "DisplayName")
pub fn display_name(self: Instance(InputBinding)) -> String

/// Sets the `DisplayName` property of `InputBinding`.
@external(javascript, "roblox:set", "DisplayName")
pub fn set_display_name(
  self: Instance(InputBinding),
  value value: String,
) -> Nil

/// Reads the `Down` property of `InputBinding`.
@external(javascript, "roblox:get", "Down")
pub fn down(self: Instance(InputBinding)) -> key_code.KeyCode

/// Sets the `Down` property of `InputBinding`.
@external(javascript, "roblox:set", "Down")
pub fn set_down(
  self: Instance(InputBinding),
  value value: key_code.KeyCode,
) -> Nil

/// Reads the `Forward` property of `InputBinding`.
@external(javascript, "roblox:get", "Forward")
pub fn forward(self: Instance(InputBinding)) -> key_code.KeyCode

/// Sets the `Forward` property of `InputBinding`.
@external(javascript, "roblox:set", "Forward")
pub fn set_forward(
  self: Instance(InputBinding),
  value value: key_code.KeyCode,
) -> Nil

/// Reads the `KeyCode` property of `InputBinding`.
@external(javascript, "roblox:get", "KeyCode")
pub fn key_code(self: Instance(InputBinding)) -> key_code.KeyCode

/// Sets the `KeyCode` property of `InputBinding`.
@external(javascript, "roblox:set", "KeyCode")
pub fn set_key_code(
  self: Instance(InputBinding),
  value value: key_code.KeyCode,
) -> Nil

/// Reads the `Left` property of `InputBinding`.
@external(javascript, "roblox:get", "Left")
pub fn left(self: Instance(InputBinding)) -> key_code.KeyCode

/// Sets the `Left` property of `InputBinding`.
@external(javascript, "roblox:set", "Left")
pub fn set_left(
  self: Instance(InputBinding),
  value value: key_code.KeyCode,
) -> Nil

/// Reads the `PointerIndex` property of `InputBinding`.
@external(javascript, "roblox:get", "PointerIndex")
pub fn pointer_index(self: Instance(InputBinding)) -> Int

/// Sets the `PointerIndex` property of `InputBinding`.
@external(javascript, "roblox:set", "PointerIndex")
pub fn set_pointer_index(self: Instance(InputBinding), value value: Int) -> Nil

/// Reads the `PressedThreshold` property of `InputBinding`.
@external(javascript, "roblox:get", "PressedThreshold")
pub fn pressed_threshold(self: Instance(InputBinding)) -> Float

/// Sets the `PressedThreshold` property of `InputBinding`.
@external(javascript, "roblox:set", "PressedThreshold")
pub fn set_pressed_threshold(
  self: Instance(InputBinding),
  value value: Float,
) -> Nil

/// Reads the `PrimaryModifier` property of `InputBinding`.
@external(javascript, "roblox:get", "PrimaryModifier")
pub fn primary_modifier(self: Instance(InputBinding)) -> key_code.KeyCode

/// Sets the `PrimaryModifier` property of `InputBinding`.
@external(javascript, "roblox:set", "PrimaryModifier")
pub fn set_primary_modifier(
  self: Instance(InputBinding),
  value value: key_code.KeyCode,
) -> Nil

/// Reads the `ReleasedThreshold` property of `InputBinding`.
@external(javascript, "roblox:get", "ReleasedThreshold")
pub fn released_threshold(self: Instance(InputBinding)) -> Float

/// Sets the `ReleasedThreshold` property of `InputBinding`.
@external(javascript, "roblox:set", "ReleasedThreshold")
pub fn set_released_threshold(
  self: Instance(InputBinding),
  value value: Float,
) -> Nil

/// Reads the `ResponseCurve` property of `InputBinding`.
@external(javascript, "roblox:get", "ResponseCurve")
pub fn response_curve(self: Instance(InputBinding)) -> Float

/// Sets the `ResponseCurve` property of `InputBinding`.
@external(javascript, "roblox:set", "ResponseCurve")
pub fn set_response_curve(
  self: Instance(InputBinding),
  value value: Float,
) -> Nil

/// Reads the `Right` property of `InputBinding`.
@external(javascript, "roblox:get", "Right")
pub fn right(self: Instance(InputBinding)) -> key_code.KeyCode

/// Sets the `Right` property of `InputBinding`.
@external(javascript, "roblox:set", "Right")
pub fn set_right(
  self: Instance(InputBinding),
  value value: key_code.KeyCode,
) -> Nil

/// Reads the `Scale` property of `InputBinding`.
@external(javascript, "roblox:get", "Scale")
pub fn scale(self: Instance(InputBinding)) -> Float

/// Sets the `Scale` property of `InputBinding`.
@external(javascript, "roblox:set", "Scale")
pub fn set_scale(self: Instance(InputBinding), value value: Float) -> Nil

/// Reads the `SecondaryModifier` property of `InputBinding`.
@external(javascript, "roblox:get", "SecondaryModifier")
pub fn secondary_modifier(self: Instance(InputBinding)) -> key_code.KeyCode

/// Sets the `SecondaryModifier` property of `InputBinding`.
@external(javascript, "roblox:set", "SecondaryModifier")
pub fn set_secondary_modifier(
  self: Instance(InputBinding),
  value value: key_code.KeyCode,
) -> Nil

/// Reads the `Type` property of `InputBinding`.
@external(javascript, "roblox:get", "Type")
pub fn type_(
  self: Instance(InputBinding),
) -> input_binding_type.InputBindingType

/// Sets the `Type` property of `InputBinding`.
@external(javascript, "roblox:set", "Type")
pub fn set_type(
  self: Instance(InputBinding),
  value value: input_binding_type.InputBindingType,
) -> Nil

/// Reads the `UIButton` property of `InputBinding`.
@external(javascript, "roblox:get_option", "UIButton")
pub fn ui_button(
  self: Instance(InputBinding),
) -> Option(Instance(GuiBase2d(GuiObject(GuiButton(Unknown)))))

/// Sets the `UIButton` property of `InputBinding`.
@external(javascript, "roblox:set_option", "UIButton")
pub fn set_ui_button(
  self: Instance(InputBinding),
  value value: Option(Instance(GuiBase2d(GuiObject(GuiButton(sub_1))))),
) -> Nil

/// Reads the `UIModifier` property of `InputBinding`.
@external(javascript, "roblox:get_option", "UIModifier")
pub fn ui_modifier(
  self: Instance(InputBinding),
) -> Option(Instance(GuiBase2d(GuiObject(GuiButton(Unknown)))))

/// Sets the `UIModifier` property of `InputBinding`.
@external(javascript, "roblox:set_option", "UIModifier")
pub fn set_ui_modifier(
  self: Instance(InputBinding),
  value value: Option(Instance(GuiBase2d(GuiObject(GuiButton(sub_1))))),
) -> Nil

/// Reads the `Up` property of `InputBinding`.
@external(javascript, "roblox:get", "Up")
pub fn up(self: Instance(InputBinding)) -> key_code.KeyCode

/// Sets the `Up` property of `InputBinding`.
@external(javascript, "roblox:set", "Up")
pub fn set_up(
  self: Instance(InputBinding),
  value value: key_code.KeyCode,
) -> Nil

/// Reads the `Vector2Scale` property of `InputBinding`.
@external(javascript, "roblox:get", "Vector2Scale")
pub fn vector2_scale(self: Instance(InputBinding)) -> Vector2

/// Sets the `Vector2Scale` property of `InputBinding`.
@external(javascript, "roblox:set", "Vector2Scale")
pub fn set_vector2_scale(
  self: Instance(InputBinding),
  value value: Vector2,
) -> Nil

/// Reads the `Vector3Scale` property of `InputBinding`.
@external(javascript, "roblox:get", "Vector3Scale")
pub fn vector3_scale(self: Instance(InputBinding)) -> Vector3

/// Sets the `Vector3Scale` property of `InputBinding`.
@external(javascript, "roblox:set", "Vector3Scale")
pub fn set_vector3_scale(
  self: Instance(InputBinding),
  value value: Vector3,
) -> Nil

/// Calls `InputBinding:Fire`.
@external(javascript, "roblox:method", "Fire")
pub fn fire(self: Instance(InputBinding), state state: Variant) -> Nil

/// Calls `InputBinding:Recalibrate`.
@external(javascript, "roblox:method", "Recalibrate")
pub fn recalibrate(self: Instance(InputBinding)) -> Nil

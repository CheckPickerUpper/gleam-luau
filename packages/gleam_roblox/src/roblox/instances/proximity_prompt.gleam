import gleam/option.{type Option}
import roblox/enums/key_code
import roblox/enums/proximity_prompt_exclusivity
import roblox/enums/proximity_prompt_input_type
import roblox/enums/proximity_prompt_style
import roblox/types.{
  type ClassToken, type Connection, type Instance, type LocalizationTable,
  type Player, type ProximityPrompt, type Vector2, type Yield,
}

/// Class token for narrowing values to `ProximityPrompt`.
pub fn class() -> ClassToken(Instance(ProximityPrompt)) {
  types.class_token("ProximityPrompt")
}

/// Creates a new `ProximityPrompt` instance.
@external(javascript, "roblox:new", "ProximityPrompt")
pub fn new() -> Instance(ProximityPrompt)

/// Reads the `ActionText` property of `ProximityPrompt`.
@external(javascript, "roblox:get", "ActionText")
pub fn action_text(self: Instance(ProximityPrompt)) -> String

/// Sets the `ActionText` property of `ProximityPrompt`.
@external(javascript, "roblox:set", "ActionText")
pub fn set_action_text(
  self: Instance(ProximityPrompt),
  value value: String,
) -> Nil

/// Reads the `AutoLocalize` property of `ProximityPrompt`.
@external(javascript, "roblox:get", "AutoLocalize")
pub fn auto_localize(self: Instance(ProximityPrompt)) -> Bool

/// Sets the `AutoLocalize` property of `ProximityPrompt`.
@external(javascript, "roblox:set", "AutoLocalize")
pub fn set_auto_localize(
  self: Instance(ProximityPrompt),
  value value: Bool,
) -> Nil

/// Reads the `ClickablePrompt` property of `ProximityPrompt`.
@external(javascript, "roblox:get", "ClickablePrompt")
pub fn clickable_prompt(self: Instance(ProximityPrompt)) -> Bool

/// Sets the `ClickablePrompt` property of `ProximityPrompt`.
@external(javascript, "roblox:set", "ClickablePrompt")
pub fn set_clickable_prompt(
  self: Instance(ProximityPrompt),
  value value: Bool,
) -> Nil

/// Reads the `CollisionGroup` property of `ProximityPrompt`.
@external(javascript, "roblox:get", "CollisionGroup")
pub fn collision_group(self: Instance(ProximityPrompt)) -> String

/// Sets the `CollisionGroup` property of `ProximityPrompt`.
@external(javascript, "roblox:set", "CollisionGroup")
pub fn set_collision_group(
  self: Instance(ProximityPrompt),
  value value: String,
) -> Nil

/// Reads the `Enabled` property of `ProximityPrompt`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(self: Instance(ProximityPrompt)) -> Bool

/// Sets the `Enabled` property of `ProximityPrompt`.
@external(javascript, "roblox:set", "Enabled")
pub fn set_enabled(self: Instance(ProximityPrompt), value value: Bool) -> Nil

/// Reads the `Exclusivity` property of `ProximityPrompt`.
@external(javascript, "roblox:get", "Exclusivity")
pub fn exclusivity(
  self: Instance(ProximityPrompt),
) -> proximity_prompt_exclusivity.ProximityPromptExclusivity

/// Sets the `Exclusivity` property of `ProximityPrompt`.
@external(javascript, "roblox:set", "Exclusivity")
pub fn set_exclusivity(
  self: Instance(ProximityPrompt),
  value value: proximity_prompt_exclusivity.ProximityPromptExclusivity,
) -> Nil

/// Reads the `GamepadKeyCode` property of `ProximityPrompt`.
@external(javascript, "roblox:get", "GamepadKeyCode")
pub fn gamepad_key_code(self: Instance(ProximityPrompt)) -> key_code.KeyCode

/// Sets the `GamepadKeyCode` property of `ProximityPrompt`.
@external(javascript, "roblox:set", "GamepadKeyCode")
pub fn set_gamepad_key_code(
  self: Instance(ProximityPrompt),
  value value: key_code.KeyCode,
) -> Nil

/// Reads the `HoldDuration` property of `ProximityPrompt`.
@external(javascript, "roblox:get", "HoldDuration")
pub fn hold_duration(self: Instance(ProximityPrompt)) -> Float

/// Sets the `HoldDuration` property of `ProximityPrompt`.
@external(javascript, "roblox:set", "HoldDuration")
pub fn set_hold_duration(
  self: Instance(ProximityPrompt),
  value value: Float,
) -> Nil

/// Reads the `KeyboardKeyCode` property of `ProximityPrompt`.
@external(javascript, "roblox:get", "KeyboardKeyCode")
pub fn keyboard_key_code(self: Instance(ProximityPrompt)) -> key_code.KeyCode

/// Sets the `KeyboardKeyCode` property of `ProximityPrompt`.
@external(javascript, "roblox:set", "KeyboardKeyCode")
pub fn set_keyboard_key_code(
  self: Instance(ProximityPrompt),
  value value: key_code.KeyCode,
) -> Nil

/// Reads the `MaxActivationDistance` property of `ProximityPrompt`.
@external(javascript, "roblox:get", "MaxActivationDistance")
pub fn max_activation_distance(self: Instance(ProximityPrompt)) -> Float

/// Sets the `MaxActivationDistance` property of `ProximityPrompt`.
@external(javascript, "roblox:set", "MaxActivationDistance")
pub fn set_max_activation_distance(
  self: Instance(ProximityPrompt),
  value value: Float,
) -> Nil

/// Reads the `MaxIndicatorDistance` property of `ProximityPrompt`.
@external(javascript, "roblox:get", "MaxIndicatorDistance")
pub fn max_indicator_distance(self: Instance(ProximityPrompt)) -> Float

/// Sets the `MaxIndicatorDistance` property of `ProximityPrompt`.
@external(javascript, "roblox:set", "MaxIndicatorDistance")
pub fn set_max_indicator_distance(
  self: Instance(ProximityPrompt),
  value value: Float,
) -> Nil

/// Reads the `ObjectText` property of `ProximityPrompt`.
@external(javascript, "roblox:get", "ObjectText")
pub fn object_text(self: Instance(ProximityPrompt)) -> String

/// Sets the `ObjectText` property of `ProximityPrompt`.
@external(javascript, "roblox:set", "ObjectText")
pub fn set_object_text(
  self: Instance(ProximityPrompt),
  value value: String,
) -> Nil

/// Reads the `RequiresLineOfSight` property of `ProximityPrompt`.
@external(javascript, "roblox:get", "RequiresLineOfSight")
pub fn requires_line_of_sight(self: Instance(ProximityPrompt)) -> Bool

/// Sets the `RequiresLineOfSight` property of `ProximityPrompt`.
@external(javascript, "roblox:set", "RequiresLineOfSight")
pub fn set_requires_line_of_sight(
  self: Instance(ProximityPrompt),
  value value: Bool,
) -> Nil

/// Reads the `RootLocalizationTable` property of `ProximityPrompt`.
@external(javascript, "roblox:get_option", "RootLocalizationTable")
pub fn root_localization_table(
  self: Instance(ProximityPrompt),
) -> Option(Instance(LocalizationTable))

/// Sets the `RootLocalizationTable` property of `ProximityPrompt`.
@external(javascript, "roblox:set_option", "RootLocalizationTable")
pub fn set_root_localization_table(
  self: Instance(ProximityPrompt),
  value value: Option(Instance(LocalizationTable)),
) -> Nil

/// Reads the `Style` property of `ProximityPrompt`.
@external(javascript, "roblox:get", "Style")
pub fn style(
  self: Instance(ProximityPrompt),
) -> proximity_prompt_style.ProximityPromptStyle

/// Sets the `Style` property of `ProximityPrompt`.
@external(javascript, "roblox:set", "Style")
pub fn set_style(
  self: Instance(ProximityPrompt),
  value value: proximity_prompt_style.ProximityPromptStyle,
) -> Nil

/// Reads the `UIOffset` property of `ProximityPrompt`.
@external(javascript, "roblox:get", "UIOffset")
pub fn ui_offset(self: Instance(ProximityPrompt)) -> Vector2

/// Sets the `UIOffset` property of `ProximityPrompt`.
@external(javascript, "roblox:set", "UIOffset")
pub fn set_ui_offset(
  self: Instance(ProximityPrompt),
  value value: Vector2,
) -> Nil

/// Calls `ProximityPrompt:InputHoldBegin`.
@external(javascript, "roblox:method", "InputHoldBegin")
pub fn input_hold_begin(self: Instance(ProximityPrompt)) -> Nil

/// Calls `ProximityPrompt:InputHoldEnd`.
@external(javascript, "roblox:method", "InputHoldEnd")
pub fn input_hold_end(self: Instance(ProximityPrompt)) -> Nil

/// Connects to the `ProximityPrompt.IndicatorHidden` event.
@external(javascript, "roblox:event_connect", "IndicatorHidden")
pub fn on_indicator_hidden(
  self: Instance(ProximityPrompt),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `ProximityPrompt.IndicatorHidden` event.
@external(javascript, "roblox:event_once", "IndicatorHidden")
pub fn once_indicator_hidden(
  self: Instance(ProximityPrompt),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `ProximityPrompt.IndicatorHidden` fires.
@external(javascript, "roblox:event_wait", "IndicatorHidden")
pub fn wait_indicator_hidden(
  self: Instance(ProximityPrompt),
  yield: Yield,
) -> Nil

/// Connects to the `ProximityPrompt.IndicatorShown` event.
@external(javascript, "roblox:event_connect", "IndicatorShown")
pub fn on_indicator_shown(
  self: Instance(ProximityPrompt),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `ProximityPrompt.IndicatorShown` event.
@external(javascript, "roblox:event_once", "IndicatorShown")
pub fn once_indicator_shown(
  self: Instance(ProximityPrompt),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `ProximityPrompt.IndicatorShown` fires.
@external(javascript, "roblox:event_wait", "IndicatorShown")
pub fn wait_indicator_shown(
  self: Instance(ProximityPrompt),
  yield: Yield,
) -> Nil

/// Connects to the `ProximityPrompt.PromptButtonHoldBegan` event.
@external(javascript, "roblox:event_connect", "PromptButtonHoldBegan")
pub fn on_prompt_button_hold_began(
  self: Instance(ProximityPrompt),
  notify: fn(Instance(Player)) -> Nil,
) -> Connection

/// Connects once to the `ProximityPrompt.PromptButtonHoldBegan` event.
@external(javascript, "roblox:event_once", "PromptButtonHoldBegan")
pub fn once_prompt_button_hold_began(
  self: Instance(ProximityPrompt),
  notify: fn(Instance(Player)) -> Nil,
) -> Connection

/// Yields until `ProximityPrompt.PromptButtonHoldBegan` fires.
@external(javascript, "roblox:event_wait", "PromptButtonHoldBegan")
pub fn wait_prompt_button_hold_began(
  self: Instance(ProximityPrompt),
  yield: Yield,
) -> Instance(Player)

/// Connects to the `ProximityPrompt.PromptButtonHoldEnded` event.
@external(javascript, "roblox:event_connect", "PromptButtonHoldEnded")
pub fn on_prompt_button_hold_ended(
  self: Instance(ProximityPrompt),
  notify: fn(Instance(Player)) -> Nil,
) -> Connection

/// Connects once to the `ProximityPrompt.PromptButtonHoldEnded` event.
@external(javascript, "roblox:event_once", "PromptButtonHoldEnded")
pub fn once_prompt_button_hold_ended(
  self: Instance(ProximityPrompt),
  notify: fn(Instance(Player)) -> Nil,
) -> Connection

/// Yields until `ProximityPrompt.PromptButtonHoldEnded` fires.
@external(javascript, "roblox:event_wait", "PromptButtonHoldEnded")
pub fn wait_prompt_button_hold_ended(
  self: Instance(ProximityPrompt),
  yield: Yield,
) -> Instance(Player)

/// Connects to the `ProximityPrompt.PromptHidden` event.
@external(javascript, "roblox:event_connect", "PromptHidden")
pub fn on_prompt_hidden(
  self: Instance(ProximityPrompt),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `ProximityPrompt.PromptHidden` event.
@external(javascript, "roblox:event_once", "PromptHidden")
pub fn once_prompt_hidden(
  self: Instance(ProximityPrompt),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `ProximityPrompt.PromptHidden` fires.
@external(javascript, "roblox:event_wait", "PromptHidden")
pub fn wait_prompt_hidden(self: Instance(ProximityPrompt), yield: Yield) -> Nil

/// Connects to the `ProximityPrompt.PromptShown` event.
@external(javascript, "roblox:event_connect", "PromptShown")
pub fn on_prompt_shown(
  self: Instance(ProximityPrompt),
  notify: fn(proximity_prompt_input_type.ProximityPromptInputType) -> Nil,
) -> Connection

/// Connects once to the `ProximityPrompt.PromptShown` event.
@external(javascript, "roblox:event_once", "PromptShown")
pub fn once_prompt_shown(
  self: Instance(ProximityPrompt),
  notify: fn(proximity_prompt_input_type.ProximityPromptInputType) -> Nil,
) -> Connection

/// Yields until `ProximityPrompt.PromptShown` fires.
@external(javascript, "roblox:event_wait", "PromptShown")
pub fn wait_prompt_shown(
  self: Instance(ProximityPrompt),
  yield: Yield,
) -> proximity_prompt_input_type.ProximityPromptInputType

/// Connects to the `ProximityPrompt.TriggerEnded` event.
@external(javascript, "roblox:event_connect", "TriggerEnded")
pub fn on_trigger_ended(
  self: Instance(ProximityPrompt),
  notify: fn(Instance(Player)) -> Nil,
) -> Connection

/// Connects once to the `ProximityPrompt.TriggerEnded` event.
@external(javascript, "roblox:event_once", "TriggerEnded")
pub fn once_trigger_ended(
  self: Instance(ProximityPrompt),
  notify: fn(Instance(Player)) -> Nil,
) -> Connection

/// Yields until `ProximityPrompt.TriggerEnded` fires.
@external(javascript, "roblox:event_wait", "TriggerEnded")
pub fn wait_trigger_ended(
  self: Instance(ProximityPrompt),
  yield: Yield,
) -> Instance(Player)

/// Connects to the `ProximityPrompt.Triggered` event.
@external(javascript, "roblox:event_connect", "Triggered")
pub fn on_triggered(
  self: Instance(ProximityPrompt),
  notify: fn(Instance(Player)) -> Nil,
) -> Connection

/// Connects once to the `ProximityPrompt.Triggered` event.
@external(javascript, "roblox:event_once", "Triggered")
pub fn once_triggered(
  self: Instance(ProximityPrompt),
  notify: fn(Instance(Player)) -> Nil,
) -> Connection

/// Yields until `ProximityPrompt.Triggered` fires.
@external(javascript, "roblox:event_wait", "Triggered")
pub fn wait_triggered(
  self: Instance(ProximityPrompt),
  yield: Yield,
) -> Instance(Player)

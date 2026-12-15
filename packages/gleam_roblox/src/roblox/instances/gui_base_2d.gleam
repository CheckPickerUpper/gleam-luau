import gleam/option.{type Option}
import roblox/enums/selection_behavior
import roblox/types.{
  type ClassToken, type Connection, type GuiBase2d, type GuiObject,
  type Instance, type LocalizationTable, type Unknown, type Vector2, type Yield,
}

/// Class token for narrowing values to `GuiBase2d`.
pub fn class() -> ClassToken(Instance(GuiBase2d(Unknown))) {
  types.class_token("GuiBase2d")
}

/// Reads the `AbsolutePosition` property of `GuiBase2d`.
@external(javascript, "roblox:get", "AbsolutePosition")
pub fn absolute_position(self: Instance(GuiBase2d(sub))) -> Vector2

/// Reads the `AbsoluteRotation` property of `GuiBase2d`.
@external(javascript, "roblox:get", "AbsoluteRotation")
pub fn absolute_rotation(self: Instance(GuiBase2d(sub))) -> Float

/// Reads the `AbsoluteSize` property of `GuiBase2d`.
@external(javascript, "roblox:get", "AbsoluteSize")
pub fn absolute_size(self: Instance(GuiBase2d(sub))) -> Vector2

/// Reads the `AutoLocalize` property of `GuiBase2d`.
@external(javascript, "roblox:get", "AutoLocalize")
pub fn auto_localize(self: Instance(GuiBase2d(sub))) -> Bool

/// Sets the `AutoLocalize` property of `GuiBase2d`.
@external(javascript, "roblox:set", "AutoLocalize")
pub fn set_auto_localize(
  self: Instance(GuiBase2d(sub)),
  value value: Bool,
) -> Nil

/// Reads the `RootLocalizationTable` property of `GuiBase2d`.
@external(javascript, "roblox:get_option", "RootLocalizationTable")
pub fn root_localization_table(
  self: Instance(GuiBase2d(sub)),
) -> Option(Instance(LocalizationTable))

/// Sets the `RootLocalizationTable` property of `GuiBase2d`.
@external(javascript, "roblox:set_option", "RootLocalizationTable")
pub fn set_root_localization_table(
  self: Instance(GuiBase2d(sub)),
  value value: Option(Instance(LocalizationTable)),
) -> Nil

/// Reads the `SelectionBehaviorDown` property of `GuiBase2d`.
@external(javascript, "roblox:get", "SelectionBehaviorDown")
pub fn selection_behavior_down(
  self: Instance(GuiBase2d(sub)),
) -> selection_behavior.SelectionBehavior

/// Sets the `SelectionBehaviorDown` property of `GuiBase2d`.
@external(javascript, "roblox:set", "SelectionBehaviorDown")
pub fn set_selection_behavior_down(
  self: Instance(GuiBase2d(sub)),
  value value: selection_behavior.SelectionBehavior,
) -> Nil

/// Reads the `SelectionBehaviorLeft` property of `GuiBase2d`.
@external(javascript, "roblox:get", "SelectionBehaviorLeft")
pub fn selection_behavior_left(
  self: Instance(GuiBase2d(sub)),
) -> selection_behavior.SelectionBehavior

/// Sets the `SelectionBehaviorLeft` property of `GuiBase2d`.
@external(javascript, "roblox:set", "SelectionBehaviorLeft")
pub fn set_selection_behavior_left(
  self: Instance(GuiBase2d(sub)),
  value value: selection_behavior.SelectionBehavior,
) -> Nil

/// Reads the `SelectionBehaviorRight` property of `GuiBase2d`.
@external(javascript, "roblox:get", "SelectionBehaviorRight")
pub fn selection_behavior_right(
  self: Instance(GuiBase2d(sub)),
) -> selection_behavior.SelectionBehavior

/// Sets the `SelectionBehaviorRight` property of `GuiBase2d`.
@external(javascript, "roblox:set", "SelectionBehaviorRight")
pub fn set_selection_behavior_right(
  self: Instance(GuiBase2d(sub)),
  value value: selection_behavior.SelectionBehavior,
) -> Nil

/// Reads the `SelectionBehaviorUp` property of `GuiBase2d`.
@external(javascript, "roblox:get", "SelectionBehaviorUp")
pub fn selection_behavior_up(
  self: Instance(GuiBase2d(sub)),
) -> selection_behavior.SelectionBehavior

/// Sets the `SelectionBehaviorUp` property of `GuiBase2d`.
@external(javascript, "roblox:set", "SelectionBehaviorUp")
pub fn set_selection_behavior_up(
  self: Instance(GuiBase2d(sub)),
  value value: selection_behavior.SelectionBehavior,
) -> Nil

/// Reads the `SelectionGroup` property of `GuiBase2d`.
@external(javascript, "roblox:get", "SelectionGroup")
pub fn selection_group(self: Instance(GuiBase2d(sub))) -> Bool

/// Sets the `SelectionGroup` property of `GuiBase2d`.
@external(javascript, "roblox:set", "SelectionGroup")
pub fn set_selection_group(
  self: Instance(GuiBase2d(sub)),
  value value: Bool,
) -> Nil

/// Connects to the `GuiBase2d.SelectionChanged` event.
@external(javascript, "roblox:event_connect", "SelectionChanged")
pub fn on_selection_changed(
  self: Instance(GuiBase2d(sub)),
  notify: fn(
    Bool,
    Instance(GuiBase2d(GuiObject(Unknown))),
    Instance(GuiBase2d(GuiObject(Unknown))),
  ) -> Nil,
) -> Connection

/// Connects once to the `GuiBase2d.SelectionChanged` event.
@external(javascript, "roblox:event_once", "SelectionChanged")
pub fn once_selection_changed(
  self: Instance(GuiBase2d(sub)),
  notify: fn(
    Bool,
    Instance(GuiBase2d(GuiObject(Unknown))),
    Instance(GuiBase2d(GuiObject(Unknown))),
  ) -> Nil,
) -> Connection

/// Yields until `GuiBase2d.SelectionChanged` fires.
@external(javascript, "roblox:event_wait_tuple", "SelectionChanged")
pub fn wait_selection_changed(
  self: Instance(GuiBase2d(sub)),
  yield: Yield,
) -> #(
  Bool,
  Instance(GuiBase2d(GuiObject(Unknown))),
  Instance(GuiBase2d(GuiObject(Unknown))),
)

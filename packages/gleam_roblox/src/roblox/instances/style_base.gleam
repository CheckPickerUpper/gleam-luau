import gleam/option.{type Option}
import roblox/types.{
  type Array, type ClassToken, type Connection, type Instance, type StyleBase,
  type StyleRule, type Unknown, type Yield,
}

/// Class token for narrowing values to `StyleBase`.
pub fn class() -> ClassToken(Instance(StyleBase(Unknown))) {
  types.class_token("StyleBase")
}

/// Calls `StyleBase:GetStyleRules`.
@external(javascript, "roblox:method_array", "GetStyleRules")
pub fn get_style_rules(
  self: Instance(StyleBase(sub)),
) -> Array(Instance(Unknown))

/// Calls `StyleBase:InsertStyleRule`.
@external(javascript, "roblox:method", "InsertStyleRule")
pub fn insert_style_rule(
  self: Instance(StyleBase(sub)),
  rule rule: Instance(StyleBase(StyleRule)),
  priority priority: Option(Int),
) -> Nil

/// Calls `StyleBase:SetStyleRules`.
@external(javascript, "roblox:method", "SetStyleRules")
pub fn set_style_rules(
  self: Instance(StyleBase(sub)),
  rules rules: Array(Instance(sub_1)),
) -> Nil

/// Connects to the `StyleBase.StyleRulesChanged` event.
@external(javascript, "roblox:event_connect", "StyleRulesChanged")
pub fn on_style_rules_changed(
  self: Instance(StyleBase(sub)),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `StyleBase.StyleRulesChanged` event.
@external(javascript, "roblox:event_once", "StyleRulesChanged")
pub fn once_style_rules_changed(
  self: Instance(StyleBase(sub)),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `StyleBase.StyleRulesChanged` fires.
@external(javascript, "roblox:event_wait", "StyleRulesChanged")
pub fn wait_style_rules_changed(
  self: Instance(StyleBase(sub)),
  yield: Yield,
) -> Nil

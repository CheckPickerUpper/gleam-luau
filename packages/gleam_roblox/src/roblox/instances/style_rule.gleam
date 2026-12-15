import roblox/types.{
  type ClassToken, type Instance, type StyleBase, type StyleRule, type Variant,
}

/// Class token for narrowing values to `StyleRule`.
pub fn class() -> ClassToken(Instance(StyleBase(StyleRule))) {
  types.class_token("StyleRule")
}

/// Creates a new `StyleRule` instance.
@external(javascript, "roblox:new", "StyleRule")
pub fn new() -> Instance(StyleBase(StyleRule))

/// Reads the `Priority` property of `StyleRule`.
@external(javascript, "roblox:get", "Priority")
pub fn priority(self: Instance(StyleBase(StyleRule))) -> Int

/// Sets the `Priority` property of `StyleRule`.
@external(javascript, "roblox:set", "Priority")
pub fn set_priority(
  self: Instance(StyleBase(StyleRule)),
  value value: Int,
) -> Nil

/// Reads the `Selector` property of `StyleRule`.
@external(javascript, "roblox:get", "Selector")
pub fn selector(self: Instance(StyleBase(StyleRule))) -> String

/// Sets the `Selector` property of `StyleRule`.
@external(javascript, "roblox:set", "Selector")
pub fn set_selector(
  self: Instance(StyleBase(StyleRule)),
  value value: String,
) -> Nil

/// Reads the `SelectorError` property of `StyleRule`.
@external(javascript, "roblox:get", "SelectorError")
pub fn selector_error(self: Instance(StyleBase(StyleRule))) -> String

/// Calls `StyleRule:GetDefaultPropertyTransition`.
@external(javascript, "roblox:method", "GetDefaultPropertyTransition")
pub fn get_default_property_transition(
  self: Instance(StyleBase(StyleRule)),
) -> Variant

/// Calls `StyleRule:GetProperties`.
@external(javascript, "roblox:method", "GetProperties")
pub fn get_properties(self: Instance(StyleBase(StyleRule))) -> Variant

/// Calls `StyleRule:GetProperty`.
@external(javascript, "roblox:method", "GetProperty")
pub fn get_property(
  self: Instance(StyleBase(StyleRule)),
  name name: String,
) -> Variant

/// Calls `StyleRule:GetPropertyTransitions`.
@external(javascript, "roblox:method", "GetPropertyTransitions")
pub fn get_property_transitions(self: Instance(StyleBase(StyleRule))) -> Variant

/// Calls `StyleRule:SetDefaultPropertyTransition`.
@external(javascript, "roblox:method", "SetDefaultPropertyTransition")
pub fn set_default_property_transition(
  self: Instance(StyleBase(StyleRule)),
  transition_params transition_params: Variant,
) -> Nil

/// Calls `StyleRule:SetProperties`.
@external(javascript, "roblox:method", "SetProperties")
pub fn set_properties(
  self: Instance(StyleBase(StyleRule)),
  style_properties style_properties: Variant,
) -> Nil

/// Calls `StyleRule:SetProperty`.
@external(javascript, "roblox:method", "SetProperty")
pub fn set_property(
  self: Instance(StyleBase(StyleRule)),
  name name: String,
  value value: Variant,
) -> Nil

/// Calls `StyleRule:SetPropertyTransition`.
@external(javascript, "roblox:method", "SetPropertyTransition")
pub fn set_property_transition(
  self: Instance(StyleBase(StyleRule)),
  property property: String,
  transition_params transition_params: Variant,
) -> Nil

/// Calls `StyleRule:SetPropertyTransitions`.
@external(javascript, "roblox:method", "SetPropertyTransitions")
pub fn set_property_transitions(
  self: Instance(StyleBase(StyleRule)),
  properties properties: Variant,
) -> Nil

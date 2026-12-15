import roblox/types.{
  type ClassToken, type Instance, type StyleBase, type StyleSheet, type Unknown,
}

/// Class token for narrowing values to `StyleSheet`.
pub fn class() -> ClassToken(Instance(StyleBase(StyleSheet))) {
  types.class_token("StyleSheet")
}

/// Creates a new `StyleSheet` instance.
@external(javascript, "roblox:new", "StyleSheet")
pub fn new() -> Instance(StyleBase(StyleSheet))

/// Calls `StyleSheet:GetDerives`.
@external(javascript, "roblox:method_list", "GetDerives")
pub fn get_derives(
  self: Instance(StyleBase(StyleSheet)),
) -> List(Instance(Unknown))

/// Calls `StyleSheet:SetDerives`.
@external(javascript, "roblox:method", "SetDerives")
pub fn set_derives(
  self: Instance(StyleBase(StyleSheet)),
  derives derives: List(Instance(sub_1)),
) -> Nil

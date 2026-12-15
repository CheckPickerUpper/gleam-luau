import gleam/option.{type Option}
import roblox/types.{
  type ClassToken, type Instance, type StyleBase, type StyleDerive,
  type StyleSheet,
}

/// Class token for narrowing values to `StyleDerive`.
pub fn class() -> ClassToken(Instance(StyleDerive)) {
  types.class_token("StyleDerive")
}

/// Creates a new `StyleDerive` instance.
@external(javascript, "roblox:new", "StyleDerive")
pub fn new() -> Instance(StyleDerive)

/// Reads the `Priority` property of `StyleDerive`.
@external(javascript, "roblox:get", "Priority")
pub fn priority(self: Instance(StyleDerive)) -> Int

/// Sets the `Priority` property of `StyleDerive`.
@external(javascript, "roblox:set", "Priority")
pub fn set_priority(self: Instance(StyleDerive), value value: Int) -> Nil

/// Reads the `StyleSheet` property of `StyleDerive`.
@external(javascript, "roblox:get_option", "StyleSheet")
pub fn style_sheet(
  self: Instance(StyleDerive),
) -> Option(Instance(StyleBase(StyleSheet)))

/// Sets the `StyleSheet` property of `StyleDerive`.
@external(javascript, "roblox:set_option", "StyleSheet")
pub fn set_style_sheet(
  self: Instance(StyleDerive),
  value value: Option(Instance(StyleBase(StyleSheet))),
) -> Nil

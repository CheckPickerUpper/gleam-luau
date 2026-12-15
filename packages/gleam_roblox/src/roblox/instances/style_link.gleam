import gleam/option.{type Option}
import roblox/types.{
  type ClassToken, type Instance, type StyleBase, type StyleLink,
  type StyleSheet,
}

/// Class token for narrowing values to `StyleLink`.
pub fn class() -> ClassToken(Instance(StyleLink)) {
  types.class_token("StyleLink")
}

/// Creates a new `StyleLink` instance.
@external(javascript, "roblox:new", "StyleLink")
pub fn new() -> Instance(StyleLink)

/// Reads the `StyleSheet` property of `StyleLink`.
@external(javascript, "roblox:get_option", "StyleSheet")
pub fn style_sheet(
  self: Instance(StyleLink),
) -> Option(Instance(StyleBase(StyleSheet)))

/// Sets the `StyleSheet` property of `StyleLink`.
@external(javascript, "roblox:set_option", "StyleSheet")
pub fn set_style_sheet(
  self: Instance(StyleLink),
  value value: Option(Instance(StyleBase(StyleSheet))),
) -> Nil

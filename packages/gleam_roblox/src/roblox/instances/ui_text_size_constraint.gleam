import roblox/types.{type ClassToken, type Instance, type UITextSizeConstraint}

/// Class token for narrowing values to `UITextSizeConstraint`.
pub fn class() -> ClassToken(Instance(UITextSizeConstraint)) {
  types.class_token("UITextSizeConstraint")
}

/// Creates a new `UITextSizeConstraint` instance.
@external(javascript, "roblox:new", "UITextSizeConstraint")
pub fn new() -> Instance(UITextSizeConstraint)

/// Reads the `MaxTextSize` property of `UITextSizeConstraint`.
@external(javascript, "roblox:get", "MaxTextSize")
pub fn max_text_size(self: Instance(UITextSizeConstraint)) -> Int

/// Sets the `MaxTextSize` property of `UITextSizeConstraint`.
@external(javascript, "roblox:set", "MaxTextSize")
pub fn set_max_text_size(
  self: Instance(UITextSizeConstraint),
  value value: Int,
) -> Nil

/// Reads the `MinTextSize` property of `UITextSizeConstraint`.
@external(javascript, "roblox:get", "MinTextSize")
pub fn min_text_size(self: Instance(UITextSizeConstraint)) -> Int

/// Sets the `MinTextSize` property of `UITextSizeConstraint`.
@external(javascript, "roblox:set", "MinTextSize")
pub fn set_min_text_size(
  self: Instance(UITextSizeConstraint),
  value value: Int,
) -> Nil

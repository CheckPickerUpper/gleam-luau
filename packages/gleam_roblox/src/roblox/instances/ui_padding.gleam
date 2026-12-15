import roblox/types.{type ClassToken, type Instance, type UDim, type UIPadding}

/// Class token for narrowing values to `UIPadding`.
pub fn class() -> ClassToken(Instance(UIPadding)) {
  types.class_token("UIPadding")
}

/// Creates a new `UIPadding` instance.
@external(javascript, "roblox:new", "UIPadding")
pub fn new() -> Instance(UIPadding)

/// Reads the `PaddingBottom` property of `UIPadding`.
@external(javascript, "roblox:get", "PaddingBottom")
pub fn padding_bottom(self: Instance(UIPadding)) -> UDim

/// Sets the `PaddingBottom` property of `UIPadding`.
@external(javascript, "roblox:set", "PaddingBottom")
pub fn set_padding_bottom(self: Instance(UIPadding), value value: UDim) -> Nil

/// Reads the `PaddingLeft` property of `UIPadding`.
@external(javascript, "roblox:get", "PaddingLeft")
pub fn padding_left(self: Instance(UIPadding)) -> UDim

/// Sets the `PaddingLeft` property of `UIPadding`.
@external(javascript, "roblox:set", "PaddingLeft")
pub fn set_padding_left(self: Instance(UIPadding), value value: UDim) -> Nil

/// Reads the `PaddingRight` property of `UIPadding`.
@external(javascript, "roblox:get", "PaddingRight")
pub fn padding_right(self: Instance(UIPadding)) -> UDim

/// Sets the `PaddingRight` property of `UIPadding`.
@external(javascript, "roblox:set", "PaddingRight")
pub fn set_padding_right(self: Instance(UIPadding), value value: UDim) -> Nil

/// Reads the `PaddingTop` property of `UIPadding`.
@external(javascript, "roblox:get", "PaddingTop")
pub fn padding_top(self: Instance(UIPadding)) -> UDim

/// Sets the `PaddingTop` property of `UIPadding`.
@external(javascript, "roblox:set", "PaddingTop")
pub fn set_padding_top(self: Instance(UIPadding), value value: UDim) -> Nil

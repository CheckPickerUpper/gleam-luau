import roblox/types.{type ClassToken, type Instance, type UDim, type UICorner}

/// Class token for narrowing values to `UICorner`.
pub fn class() -> ClassToken(Instance(UICorner)) {
  types.class_token("UICorner")
}

/// Creates a new `UICorner` instance.
@external(javascript, "roblox:new", "UICorner")
pub fn new() -> Instance(UICorner)

/// Reads the `BottomLeftRadius` property of `UICorner`.
@external(javascript, "roblox:get", "BottomLeftRadius")
pub fn bottom_left_radius(self: Instance(UICorner)) -> UDim

/// Sets the `BottomLeftRadius` property of `UICorner`.
@external(javascript, "roblox:set", "BottomLeftRadius")
pub fn set_bottom_left_radius(
  self: Instance(UICorner),
  value value: UDim,
) -> Nil

/// Reads the `BottomRightRadius` property of `UICorner`.
@external(javascript, "roblox:get", "BottomRightRadius")
pub fn bottom_right_radius(self: Instance(UICorner)) -> UDim

/// Sets the `BottomRightRadius` property of `UICorner`.
@external(javascript, "roblox:set", "BottomRightRadius")
pub fn set_bottom_right_radius(
  self: Instance(UICorner),
  value value: UDim,
) -> Nil

/// Reads the `CornerRadius` property of `UICorner`.
@external(javascript, "roblox:get", "CornerRadius")
pub fn corner_radius(self: Instance(UICorner)) -> UDim

/// Sets the `CornerRadius` property of `UICorner`.
@external(javascript, "roblox:set", "CornerRadius")
pub fn set_corner_radius(self: Instance(UICorner), value value: UDim) -> Nil

/// Reads the `TopLeftRadius` property of `UICorner`.
@external(javascript, "roblox:get", "TopLeftRadius")
pub fn top_left_radius(self: Instance(UICorner)) -> UDim

/// Sets the `TopLeftRadius` property of `UICorner`.
@external(javascript, "roblox:set", "TopLeftRadius")
pub fn set_top_left_radius(self: Instance(UICorner), value value: UDim) -> Nil

/// Reads the `TopRightRadius` property of `UICorner`.
@external(javascript, "roblox:get", "TopRightRadius")
pub fn top_right_radius(self: Instance(UICorner)) -> UDim

/// Sets the `TopRightRadius` property of `UICorner`.
@external(javascript, "roblox:set", "TopRightRadius")
pub fn set_top_right_radius(self: Instance(UICorner), value value: UDim) -> Nil

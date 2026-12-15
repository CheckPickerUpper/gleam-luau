import roblox/types.{type UDim}

/// Constructs a `UDim` from `scale` and pixel `offset`.
@external(javascript, "roblox:call:UDim", "new")
pub fn new(scale scale: Float, offset offset: Int) -> UDim

/// Returns the `Scale` component of a `UDim`.
@external(javascript, "roblox:get", "Scale")
pub fn scale(udim: UDim) -> Float

/// Returns the `Offset` component of a `UDim`.
@external(javascript, "roblox:get", "Offset")
pub fn offset(udim: UDim) -> Int

/// Adds two `UDim` values component-wise.
@external(javascript, "roblox:op", "add")
pub fn add(left left: UDim, right right: UDim) -> UDim

/// Subtracts `right` from `left` component-wise.
@external(javascript, "roblox:op", "sub")
pub fn sub(left left: UDim, right right: UDim) -> UDim

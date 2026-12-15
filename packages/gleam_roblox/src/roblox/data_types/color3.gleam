import roblox/types.{type Color3}

/// Constructs a `Color3` from normalized `[0.0, 1.0]` channel values.
@external(javascript, "roblox:call:Color3", "new")
pub fn new(red red: Float, green green: Float, blue blue: Float) -> Color3

/// Constructs a `Color3` from `0..255` RGB integer channels.
@external(javascript, "roblox:call:Color3", "fromRGB")
pub fn from_rgb(red red: Int, green green: Int, blue blue: Int) -> Color3

/// Constructs a `Color3` from normalized HSV components.
@external(javascript, "roblox:call:Color3", "fromHSV")
pub fn from_hsv(
  hue hue: Float,
  saturation saturation: Float,
  value value: Float,
) -> Color3

/// Constructs a `Color3` from a hexadecimal string such as `"#ff6d2b"`.
@external(javascript, "roblox:call:Color3", "fromHex")
pub fn from_hex(hex: String) -> Color3

/// Returns the red channel of a `Color3`.
@external(javascript, "roblox:get", "R")
pub fn r(color: Color3) -> Float

/// Returns the green channel of a `Color3`.
@external(javascript, "roblox:get", "G")
pub fn g(color: Color3) -> Float

/// Returns the blue channel of a `Color3`.
@external(javascript, "roblox:get", "B")
pub fn b(color: Color3) -> Float

/// Linearly interpolates from `a` toward `b` by `alpha`.
@external(javascript, "roblox:method", "Lerp")
pub fn lerp(from a: Color3, to b: Color3, alpha alpha: Float) -> Color3

/// Returns the normalized `#(hue, saturation, value)` components of a `Color3`.
@external(javascript, "roblox:method_tuple", "ToHSV")
pub fn to_hsv(color: Color3) -> #(Float, Float, Float)

/// Returns the six-digit hexadecimal RGB string of a `Color3`.
@external(javascript, "roblox:method", "ToHex")
pub fn to_hex(color: Color3) -> String

import roblox/types.{type ClassToken, type Instance, type KeyframeMarker}

/// Class token for narrowing values to `KeyframeMarker`.
pub fn class() -> ClassToken(Instance(KeyframeMarker)) {
  types.class_token("KeyframeMarker")
}

/// Creates a new `KeyframeMarker` instance.
@external(javascript, "roblox:new", "KeyframeMarker")
pub fn new() -> Instance(KeyframeMarker)

/// Reads the `Value` property of `KeyframeMarker`.
@external(javascript, "roblox:get", "Value")
pub fn value(self: Instance(KeyframeMarker)) -> String

/// Sets the `Value` property of `KeyframeMarker`.
@external(javascript, "roblox:set", "Value")
pub fn set_value(self: Instance(KeyframeMarker), value value: String) -> Nil

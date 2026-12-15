import gleam/option.{type Option}
import roblox/types.{
  type ClassToken, type Instance, type Tween, type TweenBase, type TweenInfo,
  type Unknown,
}

/// Class token for narrowing values to `Tween`.
pub fn class() -> ClassToken(Instance(TweenBase(Tween))) {
  types.class_token("Tween")
}

/// Creates a new `Tween` instance.
@external(javascript, "roblox:new", "Tween")
pub fn new() -> Instance(TweenBase(Tween))

/// Reads the `Instance` property of `Tween`.
@external(javascript, "roblox:get_option", "Instance")
pub fn instance(self: Instance(TweenBase(Tween))) -> Option(Instance(Unknown))

/// Reads the `TweenInfo` property of `Tween`.
@external(javascript, "roblox:get", "TweenInfo")
pub fn tween_info(self: Instance(TweenBase(Tween))) -> TweenInfo

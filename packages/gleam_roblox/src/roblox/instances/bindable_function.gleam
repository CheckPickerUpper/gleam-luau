import roblox/types.{
  type BindableFunction, type ClassToken, type Instance, type Variant,
  type Yield,
}

/// Class token for narrowing values to `BindableFunction`.
pub fn class() -> ClassToken(Instance(BindableFunction)) {
  types.class_token("BindableFunction")
}

/// Creates a new `BindableFunction` instance.
@external(javascript, "roblox:new", "BindableFunction")
pub fn new() -> Instance(BindableFunction)

/// Calls `BindableFunction:Invoke`.
@external(javascript, "roblox:yield_method", "Invoke")
pub fn invoke(
  self: Instance(BindableFunction),
  arguments arguments: Variant,
  yield yield: Yield,
) -> Variant

/// Assigns the `BindableFunction.OnInvoke` callback.
@external(javascript, "roblox:callback_set", "OnInvoke")
pub fn set_on_invoke(
  self: Instance(BindableFunction),
  callback: fn(Variant) -> Variant,
) -> Nil

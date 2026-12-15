import roblox/types.{type ClassToken, type Instance, type LuauExpressionService}

/// Class token for narrowing values to `LuauExpressionService`.
pub fn class() -> ClassToken(Instance(LuauExpressionService)) {
  types.class_token("LuauExpressionService")
}

/// Returns the `LuauExpressionService` singleton service.
@external(javascript, "roblox:service", "LuauExpressionService")
pub fn service() -> Instance(LuauExpressionService)

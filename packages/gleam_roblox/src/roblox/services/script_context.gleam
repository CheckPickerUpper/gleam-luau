import roblox/types.{
  type Array, type ClassToken, type Connection, type Instance,
  type ScriptContext, type Unknown, type Variant, type Yield,
}

/// Class token for narrowing values to `ScriptContext`.
pub fn class() -> ClassToken(Instance(ScriptContext)) {
  types.class_token("ScriptContext")
}

/// Returns the `ScriptContext` singleton service.
@external(javascript, "roblox:service", "ScriptContext")
pub fn service() -> Instance(ScriptContext)

/// Calls `ScriptContext:EnableCoverage`.
@external(javascript, "roblox:method", "EnableCoverage")
pub fn enable_coverage(
  self: Instance(ScriptContext),
  instance instance: Instance(sub_1),
) -> Nil

/// Calls `ScriptContext:GetCoverageStats`.
@external(javascript, "roblox:method_array", "GetCoverageStats")
pub fn get_coverage_stats(self: Instance(ScriptContext)) -> Array(Variant)

/// Connects to the `ScriptContext.Error` event.
@external(javascript, "roblox:event_connect", "Error")
pub fn on_error(
  self: Instance(ScriptContext),
  notify: fn(String, String, Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `ScriptContext.Error` event.
@external(javascript, "roblox:event_once", "Error")
pub fn once_error(
  self: Instance(ScriptContext),
  notify: fn(String, String, Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `ScriptContext.Error` fires.
@external(javascript, "roblox:event_wait_tuple", "Error")
pub fn wait_error(
  self: Instance(ScriptContext),
  yield: Yield,
) -> #(String, String, Instance(Unknown))

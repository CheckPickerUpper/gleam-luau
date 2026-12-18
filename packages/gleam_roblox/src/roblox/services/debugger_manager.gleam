import gleam/option.{type Option}
import roblox/types.{
  type Array, type ClassToken, type Connection, type DebuggerManager,
  type Instance, type Unknown, type Yield,
}

/// Class token for narrowing values to `DebuggerManager`.
pub fn class() -> ClassToken(Instance(DebuggerManager)) {
  types.class_token("DebuggerManager")
}

/// Returns the `DebuggerManager` singleton service.
@external(javascript, "roblox:service", "DebuggerManager")
pub fn service() -> Instance(DebuggerManager)

/// Reads the `DebuggingEnabled` property of `DebuggerManager`.
@external(javascript, "roblox:get", "DebuggingEnabled")
pub fn debugging_enabled(self: Instance(DebuggerManager)) -> Bool

/// Calls `DebuggerManager:AddDebugger`.
@external(javascript, "roblox:method_option", "AddDebugger")
pub fn add_debugger(
  self: Instance(DebuggerManager),
  script script: Instance(sub_1),
) -> Option(Instance(Unknown))

/// Calls `DebuggerManager:GetDebuggers`.
@external(javascript, "roblox:method_array", "GetDebuggers")
pub fn get_debuggers(
  self: Instance(DebuggerManager),
) -> Array(Instance(Unknown))

/// Calls `DebuggerManager:Resume`.
@external(javascript, "roblox:method", "Resume")
pub fn resume(self: Instance(DebuggerManager)) -> Nil

/// Connects to the `DebuggerManager.DebuggerAdded` event.
@external(javascript, "roblox:event_connect", "DebuggerAdded")
pub fn on_debugger_added(
  self: Instance(DebuggerManager),
  notify: fn(Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `DebuggerManager.DebuggerAdded` event.
@external(javascript, "roblox:event_once", "DebuggerAdded")
pub fn once_debugger_added(
  self: Instance(DebuggerManager),
  notify: fn(Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `DebuggerManager.DebuggerAdded` fires.
@external(javascript, "roblox:event_wait", "DebuggerAdded")
pub fn wait_debugger_added(
  self: Instance(DebuggerManager),
  yield: Yield,
) -> Instance(Unknown)

/// Connects to the `DebuggerManager.DebuggerRemoved` event.
@external(javascript, "roblox:event_connect", "DebuggerRemoved")
pub fn on_debugger_removed(
  self: Instance(DebuggerManager),
  notify: fn(Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `DebuggerManager.DebuggerRemoved` event.
@external(javascript, "roblox:event_once", "DebuggerRemoved")
pub fn once_debugger_removed(
  self: Instance(DebuggerManager),
  notify: fn(Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `DebuggerManager.DebuggerRemoved` fires.
@external(javascript, "roblox:event_wait", "DebuggerRemoved")
pub fn wait_debugger_removed(
  self: Instance(DebuggerManager),
  yield: Yield,
) -> Instance(Unknown)

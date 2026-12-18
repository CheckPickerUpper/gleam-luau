import gleam/option.{type Option}
import roblox/enums/break_reason
import roblox/types.{
  type Array, type ClassToken, type Connection, type Instance,
  type ScriptDebugger, type Unknown, type Variant, type Yield,
}

/// Class token for narrowing values to `ScriptDebugger`.
pub fn class() -> ClassToken(Instance(ScriptDebugger)) {
  types.class_token("ScriptDebugger")
}

/// Reads the `CurrentLine` property of `ScriptDebugger`.
@external(javascript, "roblox:get", "CurrentLine")
pub fn current_line(self: Instance(ScriptDebugger)) -> Int

/// Reads the `IsDebugging` property of `ScriptDebugger`.
@external(javascript, "roblox:get", "IsDebugging")
pub fn is_debugging(self: Instance(ScriptDebugger)) -> Bool

/// Reads the `IsPaused` property of `ScriptDebugger`.
@external(javascript, "roblox:get", "IsPaused")
pub fn is_paused(self: Instance(ScriptDebugger)) -> Bool

/// Reads the `Script` property of `ScriptDebugger`.
@external(javascript, "roblox:get_option", "Script")
pub fn script(self: Instance(ScriptDebugger)) -> Option(Instance(Unknown))

/// Calls `ScriptDebugger:AddWatch`.
@external(javascript, "roblox:method_option", "AddWatch")
pub fn add_watch(
  self: Instance(ScriptDebugger),
  expression expression: String,
) -> Option(Instance(Unknown))

/// Calls `ScriptDebugger:GetBreakpoints`.
@external(javascript, "roblox:method_array", "GetBreakpoints")
pub fn get_breakpoints(
  self: Instance(ScriptDebugger),
) -> Array(Instance(Unknown))

/// Calls `ScriptDebugger:GetGlobals`.
@external(javascript, "roblox:method", "GetGlobals")
pub fn get_globals(
  self: Instance(ScriptDebugger),
  stack_frame stack_frame: Int,
) -> Variant

/// Calls `ScriptDebugger:GetLocals`.
@external(javascript, "roblox:method", "GetLocals")
pub fn get_locals(
  self: Instance(ScriptDebugger),
  stack_frame stack_frame: Int,
) -> Variant

/// Calls `ScriptDebugger:GetStack`.
@external(javascript, "roblox:method_array", "GetStack")
pub fn get_stack(self: Instance(ScriptDebugger)) -> Array(Variant)

/// Calls `ScriptDebugger:GetUpvalues`.
@external(javascript, "roblox:method", "GetUpvalues")
pub fn get_upvalues(
  self: Instance(ScriptDebugger),
  stack_frame stack_frame: Int,
) -> Variant

/// Calls `ScriptDebugger:GetWatchValue`.
@external(javascript, "roblox:method", "GetWatchValue")
pub fn get_watch_value(
  self: Instance(ScriptDebugger),
  watch watch: Instance(sub_1),
) -> Variant

/// Calls `ScriptDebugger:GetWatches`.
@external(javascript, "roblox:method_array", "GetWatches")
pub fn get_watches(self: Instance(ScriptDebugger)) -> Array(Instance(Unknown))

/// Calls `ScriptDebugger:SetBreakpoint`.
@external(javascript, "roblox:method_option", "SetBreakpoint")
pub fn set_breakpoint(
  self: Instance(ScriptDebugger),
  line line: Int,
  is_context_dependent_breakpoint is_context_dependent_breakpoint: Bool,
) -> Option(Instance(Unknown))

/// Calls `ScriptDebugger:SetGlobal`.
@external(javascript, "roblox:method", "SetGlobal")
pub fn set_global(
  self: Instance(ScriptDebugger),
  name name: String,
  value value: Variant,
  stack_frame stack_frame: Int,
) -> Nil

/// Calls `ScriptDebugger:SetLocal`.
@external(javascript, "roblox:method", "SetLocal")
pub fn set_local(
  self: Instance(ScriptDebugger),
  name name: String,
  value value: Variant,
  stack_frame stack_frame: Int,
) -> Nil

/// Calls `ScriptDebugger:SetUpvalue`.
@external(javascript, "roblox:method", "SetUpvalue")
pub fn set_upvalue(
  self: Instance(ScriptDebugger),
  name name: String,
  value value: Variant,
  stack_frame stack_frame: Int,
) -> Nil

/// Connects to the `ScriptDebugger.BreakpointAdded` event.
@external(javascript, "roblox:event_connect", "BreakpointAdded")
pub fn on_breakpoint_added(
  self: Instance(ScriptDebugger),
  notify: fn(Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `ScriptDebugger.BreakpointAdded` event.
@external(javascript, "roblox:event_once", "BreakpointAdded")
pub fn once_breakpoint_added(
  self: Instance(ScriptDebugger),
  notify: fn(Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `ScriptDebugger.BreakpointAdded` fires.
@external(javascript, "roblox:event_wait", "BreakpointAdded")
pub fn wait_breakpoint_added(
  self: Instance(ScriptDebugger),
  yield: Yield,
) -> Instance(Unknown)

/// Connects to the `ScriptDebugger.BreakpointRemoved` event.
@external(javascript, "roblox:event_connect", "BreakpointRemoved")
pub fn on_breakpoint_removed(
  self: Instance(ScriptDebugger),
  notify: fn(Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `ScriptDebugger.BreakpointRemoved` event.
@external(javascript, "roblox:event_once", "BreakpointRemoved")
pub fn once_breakpoint_removed(
  self: Instance(ScriptDebugger),
  notify: fn(Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `ScriptDebugger.BreakpointRemoved` fires.
@external(javascript, "roblox:event_wait", "BreakpointRemoved")
pub fn wait_breakpoint_removed(
  self: Instance(ScriptDebugger),
  yield: Yield,
) -> Instance(Unknown)

/// Connects to the `ScriptDebugger.EncounteredBreak` event.
@external(javascript, "roblox:event_connect", "EncounteredBreak")
pub fn on_encountered_break(
  self: Instance(ScriptDebugger),
  notify: fn(Int, break_reason.BreakReason) -> Nil,
) -> Connection

/// Connects once to the `ScriptDebugger.EncounteredBreak` event.
@external(javascript, "roblox:event_once", "EncounteredBreak")
pub fn once_encountered_break(
  self: Instance(ScriptDebugger),
  notify: fn(Int, break_reason.BreakReason) -> Nil,
) -> Connection

/// Yields until `ScriptDebugger.EncounteredBreak` fires.
@external(javascript, "roblox:event_wait_tuple", "EncounteredBreak")
pub fn wait_encountered_break(
  self: Instance(ScriptDebugger),
  yield: Yield,
) -> #(Int, break_reason.BreakReason)

/// Connects to the `ScriptDebugger.Resuming` event.
@external(javascript, "roblox:event_connect", "Resuming")
pub fn on_resuming(
  self: Instance(ScriptDebugger),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `ScriptDebugger.Resuming` event.
@external(javascript, "roblox:event_once", "Resuming")
pub fn once_resuming(
  self: Instance(ScriptDebugger),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `ScriptDebugger.Resuming` fires.
@external(javascript, "roblox:event_wait", "Resuming")
pub fn wait_resuming(self: Instance(ScriptDebugger), yield: Yield) -> Nil

/// Connects to the `ScriptDebugger.WatchAdded` event.
@external(javascript, "roblox:event_connect", "WatchAdded")
pub fn on_watch_added(
  self: Instance(ScriptDebugger),
  notify: fn(Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `ScriptDebugger.WatchAdded` event.
@external(javascript, "roblox:event_once", "WatchAdded")
pub fn once_watch_added(
  self: Instance(ScriptDebugger),
  notify: fn(Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `ScriptDebugger.WatchAdded` fires.
@external(javascript, "roblox:event_wait", "WatchAdded")
pub fn wait_watch_added(
  self: Instance(ScriptDebugger),
  yield: Yield,
) -> Instance(Unknown)

/// Connects to the `ScriptDebugger.WatchRemoved` event.
@external(javascript, "roblox:event_connect", "WatchRemoved")
pub fn on_watch_removed(
  self: Instance(ScriptDebugger),
  notify: fn(Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `ScriptDebugger.WatchRemoved` event.
@external(javascript, "roblox:event_once", "WatchRemoved")
pub fn once_watch_removed(
  self: Instance(ScriptDebugger),
  notify: fn(Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `ScriptDebugger.WatchRemoved` fires.
@external(javascript, "roblox:event_wait", "WatchRemoved")
pub fn wait_watch_removed(
  self: Instance(ScriptDebugger),
  yield: Yield,
) -> Instance(Unknown)

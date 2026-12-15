import roblox/types.{type ClassToken, type DebuggerBreakpoint, type Instance}

/// Class token for narrowing values to `DebuggerBreakpoint`.
pub fn class() -> ClassToken(Instance(DebuggerBreakpoint)) {
  types.class_token("DebuggerBreakpoint")
}

/// Reads the `Condition` property of `DebuggerBreakpoint`.
@external(javascript, "roblox:get", "Condition")
pub fn condition(self: Instance(DebuggerBreakpoint)) -> String

/// Sets the `Condition` property of `DebuggerBreakpoint`.
@external(javascript, "roblox:set", "Condition")
pub fn set_condition(
  self: Instance(DebuggerBreakpoint),
  value value: String,
) -> Nil

/// Reads the `ContinueExecution` property of `DebuggerBreakpoint`.
@external(javascript, "roblox:get", "ContinueExecution")
pub fn continue_execution(self: Instance(DebuggerBreakpoint)) -> Bool

/// Sets the `ContinueExecution` property of `DebuggerBreakpoint`.
@external(javascript, "roblox:set", "ContinueExecution")
pub fn set_continue_execution(
  self: Instance(DebuggerBreakpoint),
  value value: Bool,
) -> Nil

/// Reads the `IsEnabled` property of `DebuggerBreakpoint`.
@external(javascript, "roblox:get", "IsEnabled")
pub fn is_enabled(self: Instance(DebuggerBreakpoint)) -> Bool

/// Sets the `IsEnabled` property of `DebuggerBreakpoint`.
@external(javascript, "roblox:set", "IsEnabled")
pub fn set_is_enabled(
  self: Instance(DebuggerBreakpoint),
  value value: Bool,
) -> Nil

/// Reads the `Line` property of `DebuggerBreakpoint`.
@external(javascript, "roblox:get", "Line")
pub fn line(self: Instance(DebuggerBreakpoint)) -> Int

/// Reads the `LogExpression` property of `DebuggerBreakpoint`.
@external(javascript, "roblox:get", "LogExpression")
pub fn log_expression(self: Instance(DebuggerBreakpoint)) -> String

/// Sets the `LogExpression` property of `DebuggerBreakpoint`.
@external(javascript, "roblox:set", "LogExpression")
pub fn set_log_expression(
  self: Instance(DebuggerBreakpoint),
  value value: String,
) -> Nil

/// Reads the `isContextDependentBreakpoint` property of `DebuggerBreakpoint`.
@external(javascript, "roblox:get", "isContextDependentBreakpoint")
pub fn is_context_dependent_breakpoint(
  self: Instance(DebuggerBreakpoint),
) -> Bool

/// Sets the `isContextDependentBreakpoint` property of `DebuggerBreakpoint`.
@external(javascript, "roblox:set", "isContextDependentBreakpoint")
pub fn set_is_context_dependent_breakpoint(
  self: Instance(DebuggerBreakpoint),
  value value: Bool,
) -> Nil

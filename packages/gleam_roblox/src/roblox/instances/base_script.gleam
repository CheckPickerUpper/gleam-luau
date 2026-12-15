import roblox/enums/run_context
import roblox/types.{
  type BaseScript, type ClassToken, type Instance, type Unknown,
}

/// Class token for narrowing values to `BaseScript`.
pub fn class() -> ClassToken(Instance(BaseScript(Unknown))) {
  types.class_token("BaseScript")
}

/// Reads the `Disabled` property of `BaseScript`.
@external(javascript, "roblox:get", "Disabled")
pub fn disabled(self: Instance(BaseScript(sub))) -> Bool

/// Sets the `Disabled` property of `BaseScript`.
@external(javascript, "roblox:set", "Disabled")
pub fn set_disabled(self: Instance(BaseScript(sub)), value value: Bool) -> Nil

/// Reads the `Enabled` property of `BaseScript`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(self: Instance(BaseScript(sub))) -> Bool

/// Sets the `Enabled` property of `BaseScript`.
@external(javascript, "roblox:set", "Enabled")
pub fn set_enabled(self: Instance(BaseScript(sub)), value value: Bool) -> Nil

/// Reads the `RunContext` property of `BaseScript`.
@external(javascript, "roblox:get", "RunContext")
pub fn run_context(self: Instance(BaseScript(sub))) -> run_context.RunContext

/// Sets the `RunContext` property of `BaseScript`.
@external(javascript, "roblox:set", "RunContext")
pub fn set_run_context(
  self: Instance(BaseScript(sub)),
  value value: run_context.RunContext,
) -> Nil

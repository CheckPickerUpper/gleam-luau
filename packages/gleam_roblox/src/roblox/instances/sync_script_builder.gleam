import roblox/enums/compile_target
import roblox/types.{type ClassToken, type Instance, type SyncScriptBuilder}

/// Class token for narrowing values to `SyncScriptBuilder`.
pub fn class() -> ClassToken(Instance(SyncScriptBuilder)) {
  types.class_token("SyncScriptBuilder")
}

/// Reads the `CompileTarget` property of `SyncScriptBuilder`.
@external(javascript, "roblox:get", "CompileTarget")
pub fn compile_target(
  self: Instance(SyncScriptBuilder),
) -> compile_target.CompileTarget

/// Sets the `CompileTarget` property of `SyncScriptBuilder`.
@external(javascript, "roblox:set", "CompileTarget")
pub fn set_compile_target(
  self: Instance(SyncScriptBuilder),
  value value: compile_target.CompileTarget,
) -> Nil

/// Reads the `CoverageInfo` property of `SyncScriptBuilder`.
@external(javascript, "roblox:get", "CoverageInfo")
pub fn coverage_info(self: Instance(SyncScriptBuilder)) -> Bool

/// Sets the `CoverageInfo` property of `SyncScriptBuilder`.
@external(javascript, "roblox:set", "CoverageInfo")
pub fn set_coverage_info(
  self: Instance(SyncScriptBuilder),
  value value: Bool,
) -> Nil

/// Reads the `DebugInfo` property of `SyncScriptBuilder`.
@external(javascript, "roblox:get", "DebugInfo")
pub fn debug_info(self: Instance(SyncScriptBuilder)) -> Bool

/// Sets the `DebugInfo` property of `SyncScriptBuilder`.
@external(javascript, "roblox:set", "DebugInfo")
pub fn set_debug_info(
  self: Instance(SyncScriptBuilder),
  value value: Bool,
) -> Nil

/// Reads the `PackAsSource` property of `SyncScriptBuilder`.
@external(javascript, "roblox:get", "PackAsSource")
pub fn pack_as_source(self: Instance(SyncScriptBuilder)) -> Bool

/// Sets the `PackAsSource` property of `SyncScriptBuilder`.
@external(javascript, "roblox:set", "PackAsSource")
pub fn set_pack_as_source(
  self: Instance(SyncScriptBuilder),
  value value: Bool,
) -> Nil

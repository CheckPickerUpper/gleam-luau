import roblox/types.{type ClassToken, type Instance, type MetaBreakpointManager}

/// Class token for narrowing values to `MetaBreakpointManager`.
pub fn class() -> ClassToken(Instance(MetaBreakpointManager)) {
  types.class_token("MetaBreakpointManager")
}

/// Returns the `MetaBreakpointManager` singleton service.
@external(javascript, "roblox:service", "MetaBreakpointManager")
pub fn service() -> Instance(MetaBreakpointManager)

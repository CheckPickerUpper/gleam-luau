import roblox/types.{type ClassToken, type Instance, type PluginPolicyService}

/// Class token for narrowing values to `PluginPolicyService`.
pub fn class() -> ClassToken(Instance(PluginPolicyService)) {
  types.class_token("PluginPolicyService")
}

/// Returns the `PluginPolicyService` singleton service.
@external(javascript, "roblox:service", "PluginPolicyService")
pub fn service() -> Instance(PluginPolicyService)

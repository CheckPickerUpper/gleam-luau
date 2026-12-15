import roblox/types.{type ClassToken, type Instance, type RobloxPluginGuiService}

/// Class token for narrowing values to `RobloxPluginGuiService`.
pub fn class() -> ClassToken(Instance(RobloxPluginGuiService)) {
  types.class_token("RobloxPluginGuiService")
}

/// Returns the `RobloxPluginGuiService` singleton service.
@external(javascript, "roblox:service", "RobloxPluginGuiService")
pub fn service() -> Instance(RobloxPluginGuiService)

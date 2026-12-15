import roblox/types.{type ClassToken, type Instance, type SystemThemeService}

/// Class token for narrowing values to `SystemThemeService`.
pub fn class() -> ClassToken(Instance(SystemThemeService)) {
  types.class_token("SystemThemeService")
}

/// Returns the `SystemThemeService` singleton service.
@external(javascript, "roblox:service", "SystemThemeService")
pub fn service() -> Instance(SystemThemeService)

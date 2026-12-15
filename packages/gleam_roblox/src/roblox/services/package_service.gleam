import roblox/types.{type ClassToken, type Instance, type PackageService}

/// Class token for narrowing values to `PackageService`.
pub fn class() -> ClassToken(Instance(PackageService)) {
  types.class_token("PackageService")
}

/// Returns the `PackageService` singleton service.
@external(javascript, "roblox:service", "PackageService")
pub fn service() -> Instance(PackageService)

import roblox/types.{type ClassToken, type Instance, type PackageUIService}

/// Class token for narrowing values to `PackageUIService`.
pub fn class() -> ClassToken(Instance(PackageUIService)) {
  types.class_token("PackageUIService")
}

/// Returns the `PackageUIService` singleton service.
@external(javascript, "roblox:service", "PackageUIService")
pub fn service() -> Instance(PackageUIService)

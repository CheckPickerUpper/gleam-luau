import roblox/types.{type ClassToken, type Instance, type Packages}

/// Class token for narrowing values to `Packages`.
pub fn class() -> ClassToken(Instance(Packages)) {
  types.class_token("Packages")
}

/// Returns the `Packages` singleton service.
@external(javascript, "roblox:service", "Packages")
pub fn service() -> Instance(Packages)

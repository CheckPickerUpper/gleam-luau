import roblox/types.{type ClassToken, type Instance, type Preloaded}

/// Class token for narrowing values to `Preloaded`.
pub fn class() -> ClassToken(Instance(Preloaded)) {
  types.class_token("Preloaded")
}

/// Returns the `Preloaded` singleton service.
@external(javascript, "roblox:service", "Preloaded")
pub fn service() -> Instance(Preloaded)

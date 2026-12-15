import roblox/types.{type ClassToken, type Instance, type StarterPack}

/// Class token for narrowing values to `StarterPack`.
pub fn class() -> ClassToken(Instance(StarterPack)) {
  types.class_token("StarterPack")
}

/// Returns the `StarterPack` singleton service.
@external(javascript, "roblox:service", "StarterPack")
pub fn service() -> Instance(StarterPack)

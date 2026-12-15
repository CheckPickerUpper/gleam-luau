import roblox/types.{type ClassToken, type Instance, type RobloxServerStorage}

/// Class token for narrowing values to `RobloxServerStorage`.
pub fn class() -> ClassToken(Instance(RobloxServerStorage)) {
  types.class_token("RobloxServerStorage")
}

/// Returns the `RobloxServerStorage` singleton service.
@external(javascript, "roblox:service", "RobloxServerStorage")
pub fn service() -> Instance(RobloxServerStorage)

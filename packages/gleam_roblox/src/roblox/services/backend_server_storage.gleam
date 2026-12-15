import roblox/types.{type BackendServerStorage, type ClassToken, type Instance}

/// Class token for narrowing values to `BackendServerStorage`.
pub fn class() -> ClassToken(Instance(BackendServerStorage)) {
  types.class_token("BackendServerStorage")
}

/// Returns the `BackendServerStorage` singleton service.
@external(javascript, "roblox:service", "BackendServerStorage")
pub fn service() -> Instance(BackendServerStorage)

import roblox/types.{type ClassToken, type ConnectivityService, type Instance}

/// Class token for narrowing values to `ConnectivityService`.
pub fn class() -> ClassToken(Instance(ConnectivityService)) {
  types.class_token("ConnectivityService")
}

/// Returns the `ConnectivityService` singleton service.
@external(javascript, "roblox:service", "ConnectivityService")
pub fn service() -> Instance(ConnectivityService)

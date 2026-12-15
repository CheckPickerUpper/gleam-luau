import roblox/types.{type ClassToken, type HiddenPlayerService, type Instance}

/// Class token for narrowing values to `HiddenPlayerService`.
pub fn class() -> ClassToken(Instance(HiddenPlayerService)) {
  types.class_token("HiddenPlayerService")
}

/// Returns the `HiddenPlayerService` singleton service.
@external(javascript, "roblox:service", "HiddenPlayerService")
pub fn service() -> Instance(HiddenPlayerService)

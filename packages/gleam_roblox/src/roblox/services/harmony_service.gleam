import roblox/types.{type ClassToken, type HarmonyService, type Instance}

/// Class token for narrowing values to `HarmonyService`.
pub fn class() -> ClassToken(Instance(HarmonyService)) {
  types.class_token("HarmonyService")
}

/// Returns the `HarmonyService` singleton service.
@external(javascript, "roblox:service", "HarmonyService")
pub fn service() -> Instance(HarmonyService)

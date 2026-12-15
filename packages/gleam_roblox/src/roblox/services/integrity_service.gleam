import roblox/types.{
  type ClassToken, type Instance, type IntegrityService, type Player,
  type Variant,
}

/// Class token for narrowing values to `IntegrityService`.
pub fn class() -> ClassToken(Instance(IntegrityService)) {
  types.class_token("IntegrityService")
}

/// Returns the `IntegrityService` singleton service.
@external(javascript, "roblox:service", "IntegrityService")
pub fn service() -> Instance(IntegrityService)

/// Assigns the `IntegrityService.EvaluatePlayerDeviceTrust` callback.
@external(javascript, "roblox:callback_set", "EvaluatePlayerDeviceTrust")
pub fn set_evaluate_player_device_trust(
  self: Instance(IntegrityService),
  callback: fn(Instance(Player), Variant) -> Variant,
) -> Nil

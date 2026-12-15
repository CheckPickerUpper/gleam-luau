import roblox/types.{
  type CFrame, type ClassToken, type Instance, type Player,
  type PlayerViewService,
}

/// Class token for narrowing values to `PlayerViewService`.
pub fn class() -> ClassToken(Instance(PlayerViewService)) {
  types.class_token("PlayerViewService")
}

/// Returns the `PlayerViewService` singleton service.
@external(javascript, "roblox:service", "PlayerViewService")
pub fn service() -> Instance(PlayerViewService)

/// Calls `PlayerViewService:GetDeviceCameraCFrame`.
@external(javascript, "roblox:method", "GetDeviceCameraCFrame")
pub fn get_device_camera_cframe(
  self: Instance(PlayerViewService),
  player player: Instance(Player),
) -> CFrame

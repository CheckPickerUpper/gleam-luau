import roblox/types.{
  type ClassToken, type Instance, type StudioTestService, type Variant,
}

/// Class token for narrowing values to `StudioTestService`.
pub fn class() -> ClassToken(Instance(StudioTestService)) {
  types.class_token("StudioTestService")
}

/// Returns the `StudioTestService` singleton service.
@external(javascript, "roblox:service", "StudioTestService")
pub fn service() -> Instance(StudioTestService)

/// Calls `StudioTestService:AddPlayers`.
@external(javascript, "roblox:method", "AddPlayers")
pub fn add_players(
  self: Instance(StudioTestService),
  num_players num_players: Int,
) -> Nil

/// Calls `StudioTestService:CanLeaveTest`.
@external(javascript, "roblox:method", "CanLeaveTest")
pub fn can_leave_test(self: Instance(StudioTestService)) -> Bool

/// Calls `StudioTestService:EndTest`.
@external(javascript, "roblox:method", "EndTest")
pub fn end_test(self: Instance(StudioTestService), value value: Variant) -> Nil

/// Calls `StudioTestService:GetTestArgs`.
@external(javascript, "roblox:method", "GetTestArgs")
pub fn get_test_args(self: Instance(StudioTestService)) -> Variant

/// Calls `StudioTestService:LeaveTest`.
@external(javascript, "roblox:method", "LeaveTest")
pub fn leave_test(self: Instance(StudioTestService)) -> Nil

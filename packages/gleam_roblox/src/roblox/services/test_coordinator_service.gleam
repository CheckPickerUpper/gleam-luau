import gleam/option.{type Option}
import roblox/types.{
  type Array, type ClassToken, type Instance, type ParticipantHandle,
  type TestCoordinatorService, type Variant, type Yield,
}

/// Class token for narrowing values to `TestCoordinatorService`.
pub fn class() -> ClassToken(Instance(TestCoordinatorService)) {
  types.class_token("TestCoordinatorService")
}

/// Returns the `TestCoordinatorService` singleton service.
@external(javascript, "roblox:service", "TestCoordinatorService")
pub fn service() -> Instance(TestCoordinatorService)

/// Calls `TestCoordinatorService:Participant`.
@external(javascript, "roblox:method_option", "Participant")
pub fn participant(
  self: Instance(TestCoordinatorService),
  id id: String,
) -> Option(ParticipantHandle)

/// Calls `TestCoordinatorService:Signal`.
@external(javascript, "roblox:method", "Signal")
pub fn signal(
  self: Instance(TestCoordinatorService),
  topic topic: String,
  payload payload: Variant,
) -> Nil

/// Calls `TestCoordinatorService:AwaitAllAsync`.
@external(javascript, "roblox:yield_method_array", "AwaitAllAsync")
pub fn await_all_async(
  self: Instance(TestCoordinatorService),
  pending_ids pending_ids: Array(Variant),
  yield yield: Yield,
) -> Array(Variant)

/// Calls `TestCoordinatorService:AwaitAnyAsync`.
@external(javascript, "roblox:yield_method", "AwaitAnyAsync")
pub fn await_any_async(
  self: Instance(TestCoordinatorService),
  pending_ids pending_ids: Array(Variant),
  yield yield: Yield,
) -> Variant

/// Calls `TestCoordinatorService:AwaitSignalAsync`.
@external(javascript, "roblox:yield_method", "AwaitSignalAsync")
pub fn await_signal_async(
  self: Instance(TestCoordinatorService),
  topic topic: String,
  yield yield: Yield,
) -> Variant

/// Calls `TestCoordinatorService:BarrierAsync`.
@external(javascript, "roblox:yield_method", "BarrierAsync")
pub fn barrier_async(
  self: Instance(TestCoordinatorService),
  name name: String,
  participant_ids participant_ids: Array(Variant),
  yield yield: Yield,
) -> Nil

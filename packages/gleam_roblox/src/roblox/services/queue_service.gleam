import gleam/option.{type Option}
import roblox/types.{
  type ClassToken, type Instance, type QueueService, type StandardQueue,
}

/// Class token for narrowing values to `QueueService`.
pub fn class() -> ClassToken(Instance(QueueService)) {
  types.class_token("QueueService")
}

/// Returns the `QueueService` singleton service.
@external(javascript, "roblox:service", "QueueService")
pub fn service() -> Instance(QueueService)

/// Calls `QueueService:GetStandardQueue`.
@external(javascript, "roblox:method_option", "GetStandardQueue")
pub fn get_standard_queue(
  self: Instance(QueueService),
  name name: String,
) -> Option(Instance(StandardQueue))

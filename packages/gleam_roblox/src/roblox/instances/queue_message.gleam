import roblox/types.{
  type ClassToken, type Instance, type QueueMessage, type Variant,
}

/// Class token for narrowing values to `QueueMessage`.
pub fn class() -> ClassToken(Instance(QueueMessage)) {
  types.class_token("QueueMessage")
}

/// Reads the `Id` property of `QueueMessage`.
@external(javascript, "roblox:get", "Id")
pub fn id(self: Instance(QueueMessage)) -> String

/// Reads the `Key` property of `QueueMessage`.
@external(javascript, "roblox:get", "Key")
pub fn key(self: Instance(QueueMessage)) -> String

/// Reads the `PublishedAt` property of `QueueMessage`.
@external(javascript, "roblox:get", "PublishedAt")
pub fn published_at(self: Instance(QueueMessage)) -> Int

/// Calls `QueueMessage:GetValue`.
@external(javascript, "roblox:method", "GetValue")
pub fn get_value(self: Instance(QueueMessage)) -> Variant

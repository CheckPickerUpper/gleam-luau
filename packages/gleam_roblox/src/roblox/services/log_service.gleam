import gleam/option.{type Option}
import roblox/enums/message_type
import roblox/types.{
  type Array, type ClassToken, type Connection, type Instance, type LogService,
  type Logger, type User, type Variant, type Yield,
}

/// Class token for narrowing values to `LogService`.
pub fn class() -> ClassToken(Instance(LogService)) {
  types.class_token("LogService")
}

/// Returns the `LogService` singleton service.
@external(javascript, "roblox:service", "LogService")
pub fn service() -> Instance(LogService)

/// Calls `LogService:ClearOutput`.
@external(javascript, "roblox:method", "ClearOutput")
pub fn clear_output(self: Instance(LogService)) -> Nil

/// Calls `LogService:Error`.
@external(javascript, "roblox:method", "Error")
pub fn error(
  self: Instance(LogService),
  message message: String,
  context context: Variant,
) -> Nil

/// Calls `LogService:GetLogHistory`.
@external(javascript, "roblox:method_array", "GetLogHistory")
pub fn get_log_history(self: Instance(LogService)) -> Array(Variant)

/// Calls `LogService:GetLogger`.
@external(javascript, "roblox:method_option", "GetLogger")
pub fn get_logger(
  self: Instance(LogService),
  name name: String,
) -> Option(Logger)

/// Calls `LogService:Info`.
@external(javascript, "roblox:method", "Info")
pub fn info(
  self: Instance(LogService),
  message message: String,
  context context: Variant,
) -> Nil

/// Calls `LogService:Log`.
@external(javascript, "roblox:method", "Log")
pub fn log(
  self: Instance(LogService),
  message_type message_type: message_type.MessageType,
  message message: String,
  context context: Variant,
) -> Nil

/// Calls `LogService:Output`.
@external(javascript, "roblox:method", "Output")
pub fn output(
  self: Instance(LogService),
  message message: String,
  context context: Variant,
) -> Nil

/// Calls `LogService:Warn`.
@external(javascript, "roblox:method", "Warn")
pub fn warn(
  self: Instance(LogService),
  message message: String,
  context context: Variant,
) -> Nil

/// Calls `LogService:GetLogHistoryAsync`.
@external(javascript, "roblox:yield_method_array", "GetLogHistoryAsync")
pub fn get_log_history_async(
  self: Instance(LogService),
  user user: User,
  yield yield: Yield,
) -> Array(Variant)

/// Connects to the `LogService.MessageOut` event.
@external(javascript, "roblox:event_connect", "MessageOut")
pub fn on_message_out(
  self: Instance(LogService),
  notify: fn(String, message_type.MessageType, Variant) -> Nil,
) -> Connection

/// Connects once to the `LogService.MessageOut` event.
@external(javascript, "roblox:event_once", "MessageOut")
pub fn once_message_out(
  self: Instance(LogService),
  notify: fn(String, message_type.MessageType, Variant) -> Nil,
) -> Connection

/// Yields until `LogService.MessageOut` fires.
@external(javascript, "roblox:event_wait_tuple", "MessageOut")
pub fn wait_message_out(
  self: Instance(LogService),
  yield: Yield,
) -> #(String, message_type.MessageType, Variant)

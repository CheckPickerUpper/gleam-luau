import roblox/types.{type ClassToken, type CustomLog, type Instance}

/// Class token for narrowing values to `CustomLog`.
pub fn class() -> ClassToken(Instance(CustomLog)) {
  types.class_token("CustomLog")
}

/// Creates a new `CustomLog` instance.
@external(javascript, "roblox:new", "CustomLog")
pub fn new() -> Instance(CustomLog)

/// Calls `CustomLog:Close`.
@external(javascript, "roblox:method", "Close")
pub fn close(self: Instance(CustomLog)) -> Nil

/// Calls `CustomLog:GetLogPath`.
@external(javascript, "roblox:method", "GetLogPath")
pub fn get_log_path(self: Instance(CustomLog)) -> String

/// Calls `CustomLog:Open`.
@external(javascript, "roblox:method", "Open")
pub fn open(self: Instance(CustomLog)) -> Nil

/// Calls `CustomLog:WriteAppend`.
@external(javascript, "roblox:method", "WriteAppend")
pub fn write_append(self: Instance(CustomLog), append append: String) -> Nil

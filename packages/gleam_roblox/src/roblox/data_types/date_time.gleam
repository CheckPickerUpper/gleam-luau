import roblox/types.{type DateTime}

/// Returns a `DateTime` representing the current UTC time.
@external(javascript, "roblox:call:DateTime", "now")
pub fn now() -> DateTime

/// Constructs a `DateTime` from Unix timestamp `seconds`.
@external(javascript, "roblox:call:DateTime", "fromUnixTimestamp")
pub fn from_unix_timestamp(seconds: Int) -> DateTime

/// Constructs a `DateTime` from Unix timestamp milliseconds.
@external(javascript, "roblox:call:DateTime", "fromUnixTimestampMillis")
pub fn from_unix_timestamp_millis(millis: Int) -> DateTime

/// Constructs a `DateTime` from UTC calendar and clock components.
@external(javascript, "roblox:call:DateTime", "fromUniversalTime")
pub fn from_universal_time(
  year year: Int,
  month month: Int,
  day day: Int,
  hour hour: Int,
  minute minute: Int,
  second second: Int,
  millisecond millisecond: Int,
) -> DateTime

/// Returns the whole-second Unix timestamp of a `DateTime`.
@external(javascript, "roblox:get", "UnixTimestamp")
pub fn unix_timestamp(self: DateTime) -> Int

/// Returns the millisecond Unix timestamp of a `DateTime`.
@external(javascript, "roblox:get", "UnixTimestampMillis")
pub fn unix_timestamp_millis(self: DateTime) -> Int

/// Formats a `DateTime` as an ISO-8601 UTC string.
@external(javascript, "roblox:method", "ToIsoDate")
pub fn to_iso_date(self: DateTime) -> String

/// Formats a `DateTime` in UTC using a Roblox format string and locale.
@external(javascript, "roblox:method", "FormatUniversalTime")
pub fn format_universal_time(
  self: DateTime,
  format format: String,
  locale locale: String,
) -> String

/// Formats a `DateTime` in local time using a Roblox format string and locale.
@external(javascript, "roblox:method", "FormatLocalTime")
pub fn format_local_time(
  self: DateTime,
  format format: String,
  locale locale: String,
) -> String

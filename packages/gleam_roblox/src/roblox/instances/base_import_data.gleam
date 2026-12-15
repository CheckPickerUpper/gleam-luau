import roblox/types.{
  type BaseImportData, type ClassToken, type Connection, type Instance,
  type Unknown, type Variant, type Yield,
}

/// Class token for narrowing values to `BaseImportData`.
pub fn class() -> ClassToken(Instance(BaseImportData(Unknown))) {
  types.class_token("BaseImportData")
}

/// Reads the `Id` property of `BaseImportData`.
@external(javascript, "roblox:get", "Id")
pub fn id(self: Instance(BaseImportData(sub))) -> String

/// Reads the `ImportName` property of `BaseImportData`.
@external(javascript, "roblox:get", "ImportName")
pub fn import_name(self: Instance(BaseImportData(sub))) -> String

/// Sets the `ImportName` property of `BaseImportData`.
@external(javascript, "roblox:set", "ImportName")
pub fn set_import_name(
  self: Instance(BaseImportData(sub)),
  value value: String,
) -> Nil

/// Reads the `ShouldImport` property of `BaseImportData`.
@external(javascript, "roblox:get", "ShouldImport")
pub fn should_import(self: Instance(BaseImportData(sub))) -> Bool

/// Sets the `ShouldImport` property of `BaseImportData`.
@external(javascript, "roblox:set", "ShouldImport")
pub fn set_should_import(
  self: Instance(BaseImportData(sub)),
  value value: Bool,
) -> Nil

/// Connects to the `BaseImportData.StatusRemoved` event.
@external(javascript, "roblox:event_connect", "StatusRemoved")
pub fn on_status_removed(
  self: Instance(BaseImportData(sub)),
  notify: fn(Variant) -> Nil,
) -> Connection

/// Connects once to the `BaseImportData.StatusRemoved` event.
@external(javascript, "roblox:event_once", "StatusRemoved")
pub fn once_status_removed(
  self: Instance(BaseImportData(sub)),
  notify: fn(Variant) -> Nil,
) -> Connection

/// Yields until `BaseImportData.StatusRemoved` fires.
@external(javascript, "roblox:event_wait", "StatusRemoved")
pub fn wait_status_removed(
  self: Instance(BaseImportData(sub)),
  yield: Yield,
) -> Variant

/// Connects to the `BaseImportData.StatusReported` event.
@external(javascript, "roblox:event_connect", "StatusReported")
pub fn on_status_reported(
  self: Instance(BaseImportData(sub)),
  notify: fn(Variant) -> Nil,
) -> Connection

/// Connects once to the `BaseImportData.StatusReported` event.
@external(javascript, "roblox:event_once", "StatusReported")
pub fn once_status_reported(
  self: Instance(BaseImportData(sub)),
  notify: fn(Variant) -> Nil,
) -> Connection

/// Yields until `BaseImportData.StatusReported` fires.
@external(javascript, "roblox:event_wait", "StatusReported")
pub fn wait_status_reported(
  self: Instance(BaseImportData(sub)),
  yield: Yield,
) -> Variant

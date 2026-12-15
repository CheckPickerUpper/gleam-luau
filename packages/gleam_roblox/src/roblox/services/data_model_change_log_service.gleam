import roblox/types.{
  type ClassToken, type DataModelChangeLogService, type Instance,
}

/// Class token for narrowing values to `DataModelChangeLogService`.
pub fn class() -> ClassToken(Instance(DataModelChangeLogService)) {
  types.class_token("DataModelChangeLogService")
}

/// Returns the `DataModelChangeLogService` singleton service.
@external(javascript, "roblox:service", "DataModelChangeLogService")
pub fn service() -> Instance(DataModelChangeLogService)

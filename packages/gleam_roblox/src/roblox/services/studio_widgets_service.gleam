import roblox/types.{type ClassToken, type Instance, type StudioWidgetsService}

/// Class token for narrowing values to `StudioWidgetsService`.
pub fn class() -> ClassToken(Instance(StudioWidgetsService)) {
  types.class_token("StudioWidgetsService")
}

/// Returns the `StudioWidgetsService` singleton service.
@external(javascript, "roblox:service", "StudioWidgetsService")
pub fn service() -> Instance(StudioWidgetsService)

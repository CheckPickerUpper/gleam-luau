import gleam/option.{type Option}
import roblox/types.{
  type ClassToken, type Instance, type StudioService, type Unknown,
}

/// Class token for narrowing values to `StudioService`.
pub fn class() -> ClassToken(Instance(StudioService)) {
  types.class_token("StudioService")
}

/// Returns the `StudioService` singleton service.
@external(javascript, "roblox:service", "StudioService")
pub fn service() -> Instance(StudioService)

/// Reads the `ActiveScript` property of `StudioService`.
@external(javascript, "roblox:get_option", "ActiveScript")
pub fn active_script(self: Instance(StudioService)) -> Option(Instance(Unknown))

/// Reads the `DraggerSolveConstraints` property of `StudioService`.
@external(javascript, "roblox:get", "DraggerSolveConstraints")
pub fn dragger_solve_constraints(self: Instance(StudioService)) -> Bool

/// Reads the `GridSize` property of `StudioService`.
@external(javascript, "roblox:get", "GridSize")
pub fn grid_size(self: Instance(StudioService)) -> Float

/// Reads the `RotateIncrement` property of `StudioService`.
@external(javascript, "roblox:get", "RotateIncrement")
pub fn rotate_increment(self: Instance(StudioService)) -> Float

/// Reads the `ShowConstraintDetails` property of `StudioService`.
@external(javascript, "roblox:get", "ShowConstraintDetails")
pub fn show_constraint_details(self: Instance(StudioService)) -> Bool

/// Reads the `StudioLocaleId` property of `StudioService`.
@external(javascript, "roblox:get", "StudioLocaleId")
pub fn studio_locale_id(self: Instance(StudioService)) -> String

/// Reads the `UseLocalSpace` property of `StudioService`.
@external(javascript, "roblox:get", "UseLocalSpace")
pub fn use_local_space(self: Instance(StudioService)) -> Bool

/// Sets the `UseLocalSpace` property of `StudioService`.
@external(javascript, "roblox:set", "UseLocalSpace")
pub fn set_use_local_space(
  self: Instance(StudioService),
  value value: Bool,
) -> Nil

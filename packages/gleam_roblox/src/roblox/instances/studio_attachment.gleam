import roblox/types.{
  type ClassToken, type Instance, type StudioAttachment, type Vector2,
}

/// Class token for narrowing values to `StudioAttachment`.
pub fn class() -> ClassToken(Instance(StudioAttachment)) {
  types.class_token("StudioAttachment")
}

/// Creates a new `StudioAttachment` instance.
@external(javascript, "roblox:new", "StudioAttachment")
pub fn new() -> Instance(StudioAttachment)

/// Reads the `AutoHideParent` property of `StudioAttachment`.
@external(javascript, "roblox:get", "AutoHideParent")
pub fn auto_hide_parent(self: Instance(StudioAttachment)) -> Bool

/// Sets the `AutoHideParent` property of `StudioAttachment`.
@external(javascript, "roblox:set", "AutoHideParent")
pub fn set_auto_hide_parent(
  self: Instance(StudioAttachment),
  value value: Bool,
) -> Nil

/// Reads the `IsArrowVisible` property of `StudioAttachment`.
@external(javascript, "roblox:get", "IsArrowVisible")
pub fn is_arrow_visible(self: Instance(StudioAttachment)) -> Bool

/// Sets the `IsArrowVisible` property of `StudioAttachment`.
@external(javascript, "roblox:set", "IsArrowVisible")
pub fn set_is_arrow_visible(
  self: Instance(StudioAttachment),
  value value: Bool,
) -> Nil

/// Reads the `Offset` property of `StudioAttachment`.
@external(javascript, "roblox:get", "Offset")
pub fn offset(self: Instance(StudioAttachment)) -> Vector2

/// Sets the `Offset` property of `StudioAttachment`.
@external(javascript, "roblox:set", "Offset")
pub fn set_offset(self: Instance(StudioAttachment), value value: Vector2) -> Nil

/// Reads the `SourceAnchorPoint` property of `StudioAttachment`.
@external(javascript, "roblox:get", "SourceAnchorPoint")
pub fn source_anchor_point(self: Instance(StudioAttachment)) -> Vector2

/// Sets the `SourceAnchorPoint` property of `StudioAttachment`.
@external(javascript, "roblox:set", "SourceAnchorPoint")
pub fn set_source_anchor_point(
  self: Instance(StudioAttachment),
  value value: Vector2,
) -> Nil

/// Reads the `TargetAnchorPoint` property of `StudioAttachment`.
@external(javascript, "roblox:get", "TargetAnchorPoint")
pub fn target_anchor_point(self: Instance(StudioAttachment)) -> Vector2

/// Sets the `TargetAnchorPoint` property of `StudioAttachment`.
@external(javascript, "roblox:set", "TargetAnchorPoint")
pub fn set_target_anchor_point(
  self: Instance(StudioAttachment),
  value value: Vector2,
) -> Nil

import gleam/option.{type Option}
import roblox/types.{
  type Attachment, type ClassToken, type Instance, type PathfindingLink,
  type Unknown,
}

/// Class token for narrowing values to `PathfindingLink`.
pub fn class() -> ClassToken(Instance(PathfindingLink)) {
  types.class_token("PathfindingLink")
}

/// Creates a new `PathfindingLink` instance.
@external(javascript, "roblox:new", "PathfindingLink")
pub fn new() -> Instance(PathfindingLink)

/// Reads the `Attachment0` property of `PathfindingLink`.
@external(javascript, "roblox:get_option", "Attachment0")
pub fn attachment0(
  self: Instance(PathfindingLink),
) -> Option(Instance(Attachment(Unknown)))

/// Sets the `Attachment0` property of `PathfindingLink`.
@external(javascript, "roblox:set_option", "Attachment0")
pub fn set_attachment0(
  self: Instance(PathfindingLink),
  value value: Option(Instance(Attachment(sub_1))),
) -> Nil

/// Reads the `Attachment1` property of `PathfindingLink`.
@external(javascript, "roblox:get_option", "Attachment1")
pub fn attachment1(
  self: Instance(PathfindingLink),
) -> Option(Instance(Attachment(Unknown)))

/// Sets the `Attachment1` property of `PathfindingLink`.
@external(javascript, "roblox:set_option", "Attachment1")
pub fn set_attachment1(
  self: Instance(PathfindingLink),
  value value: Option(Instance(Attachment(sub_1))),
) -> Nil

/// Reads the `IsBidirectional` property of `PathfindingLink`.
@external(javascript, "roblox:get", "IsBidirectional")
pub fn is_bidirectional(self: Instance(PathfindingLink)) -> Bool

/// Sets the `IsBidirectional` property of `PathfindingLink`.
@external(javascript, "roblox:set", "IsBidirectional")
pub fn set_is_bidirectional(
  self: Instance(PathfindingLink),
  value value: Bool,
) -> Nil

/// Reads the `Label` property of `PathfindingLink`.
@external(javascript, "roblox:get", "Label")
pub fn label(self: Instance(PathfindingLink)) -> String

/// Sets the `Label` property of `PathfindingLink`.
@external(javascript, "roblox:set", "Label")
pub fn set_label(self: Instance(PathfindingLink), value value: String) -> Nil

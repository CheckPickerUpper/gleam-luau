import roblox/enums/table_major_axis
import roblox/types.{
  type ClassToken, type Instance, type UDim2, type UIGridStyleLayout,
  type UITableLayout,
}

/// Class token for narrowing values to `UITableLayout`.
pub fn class() -> ClassToken(Instance(UIGridStyleLayout(UITableLayout))) {
  types.class_token("UITableLayout")
}

/// Creates a new `UITableLayout` instance.
@external(javascript, "roblox:new", "UITableLayout")
pub fn new() -> Instance(UIGridStyleLayout(UITableLayout))

/// Reads the `FillEmptySpaceColumns` property of `UITableLayout`.
@external(javascript, "roblox:get", "FillEmptySpaceColumns")
pub fn fill_empty_space_columns(
  self: Instance(UIGridStyleLayout(UITableLayout)),
) -> Bool

/// Sets the `FillEmptySpaceColumns` property of `UITableLayout`.
@external(javascript, "roblox:set", "FillEmptySpaceColumns")
pub fn set_fill_empty_space_columns(
  self: Instance(UIGridStyleLayout(UITableLayout)),
  value value: Bool,
) -> Nil

/// Reads the `FillEmptySpaceRows` property of `UITableLayout`.
@external(javascript, "roblox:get", "FillEmptySpaceRows")
pub fn fill_empty_space_rows(
  self: Instance(UIGridStyleLayout(UITableLayout)),
) -> Bool

/// Sets the `FillEmptySpaceRows` property of `UITableLayout`.
@external(javascript, "roblox:set", "FillEmptySpaceRows")
pub fn set_fill_empty_space_rows(
  self: Instance(UIGridStyleLayout(UITableLayout)),
  value value: Bool,
) -> Nil

/// Reads the `MajorAxis` property of `UITableLayout`.
@external(javascript, "roblox:get", "MajorAxis")
pub fn major_axis(
  self: Instance(UIGridStyleLayout(UITableLayout)),
) -> table_major_axis.TableMajorAxis

/// Sets the `MajorAxis` property of `UITableLayout`.
@external(javascript, "roblox:set", "MajorAxis")
pub fn set_major_axis(
  self: Instance(UIGridStyleLayout(UITableLayout)),
  value value: table_major_axis.TableMajorAxis,
) -> Nil

/// Reads the `Padding` property of `UITableLayout`.
@external(javascript, "roblox:get", "Padding")
pub fn padding(self: Instance(UIGridStyleLayout(UITableLayout))) -> UDim2

/// Sets the `Padding` property of `UITableLayout`.
@external(javascript, "roblox:set", "Padding")
pub fn set_padding(
  self: Instance(UIGridStyleLayout(UITableLayout)),
  value value: UDim2,
) -> Nil

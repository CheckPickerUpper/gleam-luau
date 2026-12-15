import roblox/enums/start_corner
import roblox/types.{
  type ClassToken, type Instance, type UDim2, type UIGridLayout,
  type UIGridStyleLayout, type Vector2,
}

/// Class token for narrowing values to `UIGridLayout`.
pub fn class() -> ClassToken(Instance(UIGridStyleLayout(UIGridLayout))) {
  types.class_token("UIGridLayout")
}

/// Creates a new `UIGridLayout` instance.
@external(javascript, "roblox:new", "UIGridLayout")
pub fn new() -> Instance(UIGridStyleLayout(UIGridLayout))

/// Reads the `AbsoluteCellCount` property of `UIGridLayout`.
@external(javascript, "roblox:get", "AbsoluteCellCount")
pub fn absolute_cell_count(
  self: Instance(UIGridStyleLayout(UIGridLayout)),
) -> Vector2

/// Reads the `AbsoluteCellSize` property of `UIGridLayout`.
@external(javascript, "roblox:get", "AbsoluteCellSize")
pub fn absolute_cell_size(
  self: Instance(UIGridStyleLayout(UIGridLayout)),
) -> Vector2

/// Reads the `CellPadding` property of `UIGridLayout`.
@external(javascript, "roblox:get", "CellPadding")
pub fn cell_padding(self: Instance(UIGridStyleLayout(UIGridLayout))) -> UDim2

/// Sets the `CellPadding` property of `UIGridLayout`.
@external(javascript, "roblox:set", "CellPadding")
pub fn set_cell_padding(
  self: Instance(UIGridStyleLayout(UIGridLayout)),
  value value: UDim2,
) -> Nil

/// Reads the `CellSize` property of `UIGridLayout`.
@external(javascript, "roblox:get", "CellSize")
pub fn cell_size(self: Instance(UIGridStyleLayout(UIGridLayout))) -> UDim2

/// Sets the `CellSize` property of `UIGridLayout`.
@external(javascript, "roblox:set", "CellSize")
pub fn set_cell_size(
  self: Instance(UIGridStyleLayout(UIGridLayout)),
  value value: UDim2,
) -> Nil

/// Reads the `FillDirectionMaxCells` property of `UIGridLayout`.
@external(javascript, "roblox:get", "FillDirectionMaxCells")
pub fn fill_direction_max_cells(
  self: Instance(UIGridStyleLayout(UIGridLayout)),
) -> Int

/// Sets the `FillDirectionMaxCells` property of `UIGridLayout`.
@external(javascript, "roblox:set", "FillDirectionMaxCells")
pub fn set_fill_direction_max_cells(
  self: Instance(UIGridStyleLayout(UIGridLayout)),
  value value: Int,
) -> Nil

/// Reads the `StartCorner` property of `UIGridLayout`.
@external(javascript, "roblox:get", "StartCorner")
pub fn start_corner(
  self: Instance(UIGridStyleLayout(UIGridLayout)),
) -> start_corner.StartCorner

/// Sets the `StartCorner` property of `UIGridLayout`.
@external(javascript, "roblox:set", "StartCorner")
pub fn set_start_corner(
  self: Instance(UIGridStyleLayout(UIGridLayout)),
  value value: start_corner.StartCorner,
) -> Nil

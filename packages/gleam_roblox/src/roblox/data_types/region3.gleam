import roblox/types.{type CFrame, type Region3, type Vector3}

/// Constructs a `Region3` spanning from `min` to `max`.
@external(javascript, "roblox:call:Region3", "new")
pub fn new(min min: Vector3, max max: Vector3) -> Region3

/// Returns the center `CFrame` of a `Region3`.
@external(javascript, "roblox:get", "CFrame")
pub fn cframe(self: Region3) -> CFrame

/// Returns the 3D dimensions of a `Region3`.
@external(javascript, "roblox:get", "Size")
pub fn size(self: Region3) -> Vector3

/// Expands a `Region3` outward to align with a voxel grid of `resolution`.
@external(javascript, "roblox:method", "ExpandToGrid")
pub fn expand_to_grid(self: Region3, resolution resolution: Float) -> Region3

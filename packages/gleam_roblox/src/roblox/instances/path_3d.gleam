import roblox/types.{type ClassToken, type Instance, type Path3D}

/// Class token for narrowing values to `Path3D`.
pub fn class() -> ClassToken(Instance(Path3D)) {
  types.class_token("Path3D")
}

/// Creates a new `Path3D` instance.
@external(javascript, "roblox:new", "Path3D")
pub fn new() -> Instance(Path3D)

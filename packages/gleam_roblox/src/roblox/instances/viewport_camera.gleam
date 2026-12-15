import roblox/types.{
  type Camera, type ClassToken, type Instance, type PVInstance,
  type ViewportCamera,
}

/// Class token for narrowing values to `ViewportCamera`.
pub fn class() -> ClassToken(Instance(PVInstance(Camera(ViewportCamera)))) {
  types.class_token("ViewportCamera")
}

/// Creates a new `ViewportCamera` instance.
@external(javascript, "roblox:new", "ViewportCamera")
pub fn new() -> Instance(PVInstance(Camera(ViewportCamera)))

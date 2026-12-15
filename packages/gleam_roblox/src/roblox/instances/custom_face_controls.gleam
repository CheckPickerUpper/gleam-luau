import roblox/types.{
  type ClassToken, type CustomFaceControls, type FaceControls, type Instance,
}

/// Class token for narrowing values to `CustomFaceControls`.
pub fn class() -> ClassToken(Instance(FaceControls(CustomFaceControls))) {
  types.class_token("CustomFaceControls")
}

/// Creates a new `CustomFaceControls` instance.
@external(javascript, "roblox:new", "CustomFaceControls")
pub fn new() -> Instance(FaceControls(CustomFaceControls))

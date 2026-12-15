import roblox/types.{
  type ClassToken, type HiddenSurfaceRemovalAsset, type Instance,
}

/// Class token for narrowing values to `HiddenSurfaceRemovalAsset`.
pub fn class() -> ClassToken(Instance(HiddenSurfaceRemovalAsset)) {
  types.class_token("HiddenSurfaceRemovalAsset")
}

/// Creates a new `HiddenSurfaceRemovalAsset` instance.
@external(javascript, "roblox:new", "HiddenSurfaceRemovalAsset")
pub fn new() -> Instance(HiddenSurfaceRemovalAsset)

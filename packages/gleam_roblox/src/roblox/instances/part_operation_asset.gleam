import roblox/types.{type ClassToken, type Instance, type PartOperationAsset}

/// Class token for narrowing values to `PartOperationAsset`.
pub fn class() -> ClassToken(Instance(PartOperationAsset)) {
  types.class_token("PartOperationAsset")
}

/// Creates a new `PartOperationAsset` instance.
@external(javascript, "roblox:new", "PartOperationAsset")
pub fn new() -> Instance(PartOperationAsset)

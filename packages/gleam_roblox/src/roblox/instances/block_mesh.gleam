import roblox/types.{
  type BlockMesh, type ClassToken, type DataModelMesh, type Instance,
}

/// Class token for narrowing values to `BlockMesh`.
pub fn class() -> ClassToken(Instance(DataModelMesh(BlockMesh))) {
  types.class_token("BlockMesh")
}

/// Creates a new `BlockMesh` instance.
@external(javascript, "roblox:new", "BlockMesh")
pub fn new() -> Instance(DataModelMesh(BlockMesh))

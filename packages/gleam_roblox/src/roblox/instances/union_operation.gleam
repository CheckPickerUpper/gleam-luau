import roblox/types.{
  type BasePart, type ClassToken, type Instance, type PVInstance,
  type PartOperation, type TriangleMeshPart, type UnionOperation,
}

/// Class token for narrowing values to `UnionOperation`.
pub fn class() -> ClassToken(
  Instance(
    PVInstance(BasePart(TriangleMeshPart(PartOperation(UnionOperation)))),
  ),
) {
  types.class_token("UnionOperation")
}

/// Creates a new `UnionOperation` instance.
@external(javascript, "roblox:new", "UnionOperation")
pub fn new() -> Instance(
  PVInstance(BasePart(TriangleMeshPart(PartOperation(UnionOperation)))),
)

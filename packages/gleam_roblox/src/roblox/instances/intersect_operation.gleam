import roblox/types.{
  type BasePart, type ClassToken, type Instance, type IntersectOperation,
  type PVInstance, type PartOperation, type TriangleMeshPart,
}

/// Class token for narrowing values to `IntersectOperation`.
pub fn class() -> ClassToken(
  Instance(
    PVInstance(BasePart(TriangleMeshPart(PartOperation(IntersectOperation)))),
  ),
) {
  types.class_token("IntersectOperation")
}

/// Creates a new `IntersectOperation` instance.
@external(javascript, "roblox:new", "IntersectOperation")
pub fn new() -> Instance(
  PVInstance(BasePart(TriangleMeshPart(PartOperation(IntersectOperation)))),
)

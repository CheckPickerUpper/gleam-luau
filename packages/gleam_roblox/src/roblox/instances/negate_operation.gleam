import roblox/types.{
  type BasePart, type ClassToken, type Instance, type NegateOperation,
  type PVInstance, type PartOperation, type TriangleMeshPart,
}

/// Class token for narrowing values to `NegateOperation`.
pub fn class() -> ClassToken(
  Instance(
    PVInstance(BasePart(TriangleMeshPart(PartOperation(NegateOperation)))),
  ),
) {
  types.class_token("NegateOperation")
}

/// Creates a new `NegateOperation` instance.
@external(javascript, "roblox:new", "NegateOperation")
pub fn new() -> Instance(
  PVInstance(BasePart(TriangleMeshPart(PartOperation(NegateOperation)))),
)

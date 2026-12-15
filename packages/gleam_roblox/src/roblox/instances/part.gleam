import roblox/enums/part_type
import roblox/types.{
  type BasePart, type ClassToken, type Exact, type Instance, type PVInstance,
  type Part, type Unknown,
}

/// Class token for narrowing values to `Part`.
pub fn class() -> ClassToken(Instance(PVInstance(BasePart(Part(Unknown))))) {
  types.class_token("Part")
}

/// Creates a new `Part` instance.
@external(javascript, "roblox:new", "Part")
pub fn new() -> Instance(PVInstance(BasePart(Part(Exact))))

/// Reads the `Shape` property of `Part`.
@external(javascript, "roblox:get", "Shape")
pub fn shape(
  self: Instance(PVInstance(BasePart(Part(sub)))),
) -> part_type.PartType

/// Sets the `Shape` property of `Part`.
@external(javascript, "roblox:set", "Shape")
pub fn set_shape(
  self: Instance(PVInstance(BasePart(Part(sub)))),
  value value: part_type.PartType,
) -> Nil

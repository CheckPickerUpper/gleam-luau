import gleam/option.{type Option}
import roblox/enums/basic_mesh_part_shape
import roblox/types.{
  type Array, type BasePart, type ClassToken, type GeometryService,
  type Instance, type MeshPart, type PVInstance, type TriangleMeshPart,
  type Variant, type Yield,
}

/// Class token for narrowing values to `GeometryService`.
pub fn class() -> ClassToken(Instance(GeometryService)) {
  types.class_token("GeometryService")
}

/// Returns the `GeometryService` singleton service.
@external(javascript, "roblox:service", "GeometryService")
pub fn service() -> Instance(GeometryService)

/// Calls `GeometryService:CalculateConstraintsToPreserve`.
@external(javascript, "roblox:method_array", "CalculateConstraintsToPreserve")
pub fn calculate_constraints_to_preserve(
  self: Instance(GeometryService),
  source source: Instance(sub_1),
  destination destination: Array(Variant),
  options options: Variant,
) -> Array(Variant)

/// Calls `GeometryService:CreateBasicMeshPart`.
@external(javascript, "roblox:method_option", "CreateBasicMeshPart")
pub fn create_basic_mesh_part(
  self: Instance(GeometryService),
  shape shape: basic_mesh_part_shape.BasicMeshPartShape,
  options options: Variant,
) -> Option(Instance(PVInstance(BasePart(TriangleMeshPart(MeshPart)))))

/// Calls `GeometryService:GenerateFragmentSites`.
@external(javascript, "roblox:method_array", "GenerateFragmentSites")
pub fn generate_fragment_sites(
  self: Instance(GeometryService),
  part part: Instance(PVInstance(BasePart(sub_1))),
  options options: Variant,
) -> Array(Variant)

/// Calls `GeometryService:BakeToMeshAsync`.
@external(javascript, "roblox:yield_method_option", "BakeToMeshAsync")
pub fn bake_to_mesh_async(
  self: Instance(GeometryService),
  input input: Instance(sub_1),
  options options: Variant,
  yield yield: Yield,
) -> Option(Instance(PVInstance(BasePart(TriangleMeshPart(MeshPart)))))

/// Calls `GeometryService:FragmentAsync`.
@external(javascript, "roblox:yield_method_array", "FragmentAsync")
pub fn fragment_async(
  self: Instance(GeometryService),
  part part: Instance(PVInstance(BasePart(sub_1))),
  sites sites: Array(Variant),
  options options: Variant,
  yield yield: Yield,
) -> Array(Variant)

/// Calls `GeometryService:IntersectAsync`.
@external(javascript, "roblox:yield_method_array", "IntersectAsync")
pub fn intersect_async(
  self: Instance(GeometryService),
  part part: Instance(sub_1),
  parts parts: Array(Variant),
  options options: Variant,
  yield yield: Yield,
) -> Array(Variant)

/// Calls `GeometryService:NegateAsync`.
@external(javascript, "roblox:yield_method_array", "NegateAsync")
pub fn negate_async(
  self: Instance(GeometryService),
  parts parts: Array(Instance(sub_1)),
  yield yield: Yield,
) -> Array(Variant)

/// Calls `GeometryService:SeparateAsync`.
@external(javascript, "roblox:yield_method_array", "SeparateAsync")
pub fn separate_async(
  self: Instance(GeometryService),
  parts parts: Array(Instance(sub_1)),
  yield yield: Yield,
) -> Array(Variant)

/// Calls `GeometryService:SplitApartAsync`.
@external(javascript, "roblox:yield_method_array", "SplitApartAsync")
pub fn split_apart_async(
  self: Instance(GeometryService),
  parts parts: Array(Variant),
  options options: Variant,
  yield yield: Yield,
) -> Array(Variant)

/// Calls `GeometryService:SubtractAsync`.
@external(javascript, "roblox:yield_method_array", "SubtractAsync")
pub fn subtract_async(
  self: Instance(GeometryService),
  part part: Instance(sub_1),
  parts parts: Array(Variant),
  options options: Variant,
  yield yield: Yield,
) -> Array(Variant)

/// Calls `GeometryService:SweepPartAsync`.
@external(javascript, "roblox:yield_method_option", "SweepPartAsync")
pub fn sweep_part_async(
  self: Instance(GeometryService),
  part part: Instance(PVInstance(BasePart(sub_1))),
  cframes cframes: Array(Variant),
  options options: Variant,
  yield yield: Yield,
) -> Option(Instance(PVInstance(BasePart(TriangleMeshPart(MeshPart)))))

/// Calls `GeometryService:UnionAsync`.
@external(javascript, "roblox:yield_method_array", "UnionAsync")
pub fn union_async(
  self: Instance(GeometryService),
  part part: Instance(sub_1),
  parts parts: Array(Variant),
  options options: Variant,
  yield yield: Yield,
) -> Array(Variant)

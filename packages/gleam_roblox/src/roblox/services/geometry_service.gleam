import gleam/option.{type Option}
import roblox/enums/basic_mesh_part_shape
import roblox/types.{
  type BasePart, type ClassToken, type GeometryService, type Instance,
  type MeshPart, type PVInstance, type TriangleMeshPart, type Variant,
  type Yield,
}

/// Class token for narrowing values to `GeometryService`.
pub fn class() -> ClassToken(Instance(GeometryService)) {
  types.class_token("GeometryService")
}

/// Returns the `GeometryService` singleton service.
@external(javascript, "roblox:service", "GeometryService")
pub fn service() -> Instance(GeometryService)

/// Calls `GeometryService:CalculateConstraintsToPreserve`.
@external(javascript, "roblox:method_list", "CalculateConstraintsToPreserve")
pub fn calculate_constraints_to_preserve(
  self: Instance(GeometryService),
  source source: Instance(sub_1),
  destination destination: List(Variant),
  options options: Variant,
) -> List(Variant)

/// Calls `GeometryService:CreateBasicMeshPart`.
@external(javascript, "roblox:method_option", "CreateBasicMeshPart")
pub fn create_basic_mesh_part(
  self: Instance(GeometryService),
  shape shape: basic_mesh_part_shape.BasicMeshPartShape,
  options options: Variant,
) -> Option(Instance(PVInstance(BasePart(TriangleMeshPart(MeshPart)))))

/// Calls `GeometryService:GenerateFragmentSites`.
@external(javascript, "roblox:method_list", "GenerateFragmentSites")
pub fn generate_fragment_sites(
  self: Instance(GeometryService),
  part part: Instance(PVInstance(BasePart(sub_1))),
  options options: Variant,
) -> List(Variant)

/// Calls `GeometryService:BakeToMeshAsync`.
@external(javascript, "roblox:yield_method_option", "BakeToMeshAsync")
pub fn bake_to_mesh_async(
  self: Instance(GeometryService),
  input input: Instance(sub_1),
  options options: Variant,
  yield yield: Yield,
) -> Option(Instance(PVInstance(BasePart(TriangleMeshPart(MeshPart)))))

/// Calls `GeometryService:FragmentAsync`.
@external(javascript, "roblox:yield_method_list", "FragmentAsync")
pub fn fragment_async(
  self: Instance(GeometryService),
  part part: Instance(PVInstance(BasePart(sub_1))),
  sites sites: List(Variant),
  options options: Variant,
  yield yield: Yield,
) -> List(Variant)

/// Calls `GeometryService:IntersectAsync`.
@external(javascript, "roblox:yield_method_list", "IntersectAsync")
pub fn intersect_async(
  self: Instance(GeometryService),
  part part: Instance(sub_1),
  parts parts: List(Variant),
  options options: Variant,
  yield yield: Yield,
) -> List(Variant)

/// Calls `GeometryService:NegateAsync`.
@external(javascript, "roblox:yield_method_list", "NegateAsync")
pub fn negate_async(
  self: Instance(GeometryService),
  parts parts: List(Instance(sub_1)),
  yield yield: Yield,
) -> List(Variant)

/// Calls `GeometryService:SeparateAsync`.
@external(javascript, "roblox:yield_method_list", "SeparateAsync")
pub fn separate_async(
  self: Instance(GeometryService),
  parts parts: List(Instance(sub_1)),
  yield yield: Yield,
) -> List(Variant)

/// Calls `GeometryService:SplitApartAsync`.
@external(javascript, "roblox:yield_method_list", "SplitApartAsync")
pub fn split_apart_async(
  self: Instance(GeometryService),
  parts parts: List(Variant),
  options options: Variant,
  yield yield: Yield,
) -> List(Variant)

/// Calls `GeometryService:SubtractAsync`.
@external(javascript, "roblox:yield_method_list", "SubtractAsync")
pub fn subtract_async(
  self: Instance(GeometryService),
  part part: Instance(sub_1),
  parts parts: List(Variant),
  options options: Variant,
  yield yield: Yield,
) -> List(Variant)

/// Calls `GeometryService:SweepPartAsync`.
@external(javascript, "roblox:yield_method_option", "SweepPartAsync")
pub fn sweep_part_async(
  self: Instance(GeometryService),
  part part: Instance(PVInstance(BasePart(sub_1))),
  cframes cframes: List(Variant),
  options options: Variant,
  yield yield: Yield,
) -> Option(Instance(PVInstance(BasePart(TriangleMeshPart(MeshPart)))))

/// Calls `GeometryService:UnionAsync`.
@external(javascript, "roblox:yield_method_list", "UnionAsync")
pub fn union_async(
  self: Instance(GeometryService),
  part part: Instance(sub_1),
  parts parts: List(Variant),
  options options: Variant,
  yield yield: Yield,
) -> List(Variant)

import roblox/data_types/cframe
import roblox/data_types/vector3
import roblox/instances/base_part
import roblox/instances/instance
import roblox/instances/part
import roblox/types.{
  type BasePart, type Exact, type Instance, type PVInstance, type Part,
}

/// Creates a Part for each name and passes each Part to the caller in order.
pub fn create_named_parts(
  names: List(String),
  accept: fn(Instance(PVInstance(BasePart(Part(Exact))))) -> Nil,
) -> Nil {
  create_named_parts_at(names, 0.25, accept)
}

fn create_named_parts_at(
  names: List(String),
  x: Float,
  accept: fn(Instance(PVInstance(BasePart(Part(Exact))))) -> Nil,
) -> Nil {
  case names {
    [] -> Nil
    [name, ..rest] -> {
      let width = 2.5
      let height = 1.5
      let spacing = width +. 0.75
      let size = vector3.new(x: width, y: height, z: 3.25)
      let position = vector3.new(x:, y: height *. 0.5, z: -0.5)
      let pose = cframe.at(position)
      let object = part.new()
      instance.set_name(object, value: name)
      base_part.set_size(object, value: size)
      base_part.set_cframe(object, value: pose)
      base_part.set_anchored(object, value: True)
      accept(object)
      create_named_parts_at(rest, x +. spacing, accept)
    }
  }
}

/// Creates the sample Parts used by the Studio proof.
pub fn create_sample_parts(
  accept: fn(Instance(PVInstance(BasePart(Part(Exact))))) -> Nil,
) -> Nil {
  let names = [
    "GleamFloor", "GleamWestWall", "GleamEastWall", "GleamNorthWall",
    "GleamSouthWall", "GleamDoor", "GleamWindow", "GleamPillarA", "GleamPillarB",
    "GleamLanding", "GleamCeiling", "GleamRoof",
  ]
  create_named_parts(names, accept)
}

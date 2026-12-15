import gleam/option.{type Option}
import roblox/types.{
  type BasePart, type ClassToken, type Humanoid, type Instance, type PVInstance,
  type Part, type Seat,
}

/// Class token for narrowing values to `Seat`.
pub fn class() -> ClassToken(Instance(PVInstance(BasePart(Part(Seat))))) {
  types.class_token("Seat")
}

/// Creates a new `Seat` instance.
@external(javascript, "roblox:new", "Seat")
pub fn new() -> Instance(PVInstance(BasePart(Part(Seat))))

/// Reads the `Disabled` property of `Seat`.
@external(javascript, "roblox:get", "Disabled")
pub fn disabled(self: Instance(PVInstance(BasePart(Part(Seat))))) -> Bool

/// Sets the `Disabled` property of `Seat`.
@external(javascript, "roblox:set", "Disabled")
pub fn set_disabled(
  self: Instance(PVInstance(BasePart(Part(Seat)))),
  value value: Bool,
) -> Nil

/// Reads the `Occupant` property of `Seat`.
@external(javascript, "roblox:get_option", "Occupant")
pub fn occupant(
  self: Instance(PVInstance(BasePart(Part(Seat)))),
) -> Option(Instance(Humanoid))

/// Calls `Seat:Sit`.
@external(javascript, "roblox:method", "Sit")
pub fn sit(
  self: Instance(PVInstance(BasePart(Part(Seat)))),
  humanoid humanoid: Instance(sub_1),
) -> Nil

import roblox/types.{
  type ClassToken, type Constraint, type Instance, type RigidConstraint,
}

/// Class token for narrowing values to `RigidConstraint`.
pub fn class() -> ClassToken(Instance(Constraint(RigidConstraint))) {
  types.class_token("RigidConstraint")
}

/// Creates a new `RigidConstraint` instance.
@external(javascript, "roblox:new", "RigidConstraint")
pub fn new() -> Instance(Constraint(RigidConstraint))

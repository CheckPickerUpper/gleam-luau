import roblox/types.{
  type ClassToken, type Constraint, type Instance, type PlaneConstraint,
}

/// Class token for narrowing values to `PlaneConstraint`.
pub fn class() -> ClassToken(Instance(Constraint(PlaneConstraint))) {
  types.class_token("PlaneConstraint")
}

/// Creates a new `PlaneConstraint` instance.
@external(javascript, "roblox:new", "PlaneConstraint")
pub fn new() -> Instance(Constraint(PlaneConstraint))

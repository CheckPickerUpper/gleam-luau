import roblox/types.{
  type ClassToken, type Constraint, type Instance, type PrismaticConstraint,
  type SlidingBallConstraint,
}

/// Class token for narrowing values to `PrismaticConstraint`.
pub fn class() -> ClassToken(
  Instance(Constraint(SlidingBallConstraint(PrismaticConstraint))),
) {
  types.class_token("PrismaticConstraint")
}

/// Creates a new `PrismaticConstraint` instance.
@external(javascript, "roblox:new", "PrismaticConstraint")
pub fn new() -> Instance(Constraint(SlidingBallConstraint(PrismaticConstraint)))

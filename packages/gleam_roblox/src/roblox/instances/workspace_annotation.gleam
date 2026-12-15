import roblox/types.{
  type Annotation, type ClassToken, type Instance, type WorkspaceAnnotation,
}

/// Class token for narrowing values to `WorkspaceAnnotation`.
pub fn class() -> ClassToken(Instance(Annotation(WorkspaceAnnotation))) {
  types.class_token("WorkspaceAnnotation")
}

/// Creates a new `WorkspaceAnnotation` instance.
@external(javascript, "roblox:new", "WorkspaceAnnotation")
pub fn new() -> Instance(Annotation(WorkspaceAnnotation))

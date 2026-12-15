import roblox/types.{type ClassToken, type Instance, type OperationGraph}

/// Class token for narrowing values to `OperationGraph`.
pub fn class() -> ClassToken(Instance(OperationGraph)) {
  types.class_token("OperationGraph")
}

/// Creates a new `OperationGraph` instance.
@external(javascript, "roblox:new", "OperationGraph")
pub fn new() -> Instance(OperationGraph)

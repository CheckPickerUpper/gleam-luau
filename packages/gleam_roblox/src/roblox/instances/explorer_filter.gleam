import roblox/types.{type ClassToken, type ExplorerFilter, type Instance}

/// Class token for narrowing values to `ExplorerFilter`.
pub fn class() -> ClassToken(Instance(ExplorerFilter)) {
  types.class_token("ExplorerFilter")
}

/// Creates a new `ExplorerFilter` instance.
@external(javascript, "roblox:new", "ExplorerFilter")
pub fn new() -> Instance(ExplorerFilter)

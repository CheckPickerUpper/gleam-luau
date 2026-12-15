import roblox/types.{type BranchService, type ClassToken, type Instance}

/// Class token for narrowing values to `BranchService`.
pub fn class() -> ClassToken(Instance(BranchService)) {
  types.class_token("BranchService")
}

/// Returns the `BranchService` singleton service.
@external(javascript, "roblox:service", "BranchService")
pub fn service() -> Instance(BranchService)

import roblox/types.{
  type CFrame, type ClassToken, type Instance, type PVInstance, type Unknown,
}

/// Class token for narrowing values to `PVInstance`.
pub fn class() -> ClassToken(Instance(PVInstance(Unknown))) {
  types.class_token("PVInstance")
}

/// Calls `PVInstance:GetPivot`.
@external(javascript, "roblox:method", "GetPivot")
pub fn get_pivot(self: Instance(PVInstance(sub))) -> CFrame

/// Calls `PVInstance:PivotTo`.
@external(javascript, "roblox:method", "PivotTo")
pub fn pivot_to(
  self: Instance(PVInstance(sub)),
  target_cframe target_cframe: CFrame,
) -> Nil

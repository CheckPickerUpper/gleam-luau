import roblox/types.{
  type Array, type ClassToken, type Instance, type Pages, type Unknown,
  type Variant, type Yield,
}

/// Class token for narrowing values to `Pages`.
pub fn class() -> ClassToken(Instance(Pages(Unknown))) {
  types.class_token("Pages")
}

/// Reads the `IsFinished` property of `Pages`.
@external(javascript, "roblox:get", "IsFinished")
pub fn is_finished(self: Instance(Pages(sub))) -> Bool

/// Calls `Pages:GetCurrentPage`.
@external(javascript, "roblox:method_array", "GetCurrentPage")
pub fn get_current_page(self: Instance(Pages(sub))) -> Array(Variant)

/// Calls `Pages:AdvanceToNextPageAsync`.
@external(javascript, "roblox:yield_method", "AdvanceToNextPageAsync")
pub fn advance_to_next_page_async(
  self: Instance(Pages(sub)),
  yield yield: Yield,
) -> Nil

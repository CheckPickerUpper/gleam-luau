import roblox/types.{
  type BasePlayerGui, type ClassToken, type Instance, type Unknown,
}

/// Class token for narrowing values to `BasePlayerGui`.
pub fn class() -> ClassToken(Instance(BasePlayerGui(Unknown))) {
  types.class_token("BasePlayerGui")
}

/// Calls `BasePlayerGui:GetGuiObjectsAtPosition`.
@external(javascript, "roblox:method_list", "GetGuiObjectsAtPosition")
pub fn get_gui_objects_at_position(
  self: Instance(BasePlayerGui(sub)),
  x x: Int,
  y y: Int,
) -> List(Instance(Unknown))

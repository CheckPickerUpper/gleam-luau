import roblox/types.{type ClassToken, type Debris, type Instance}

/// Class token for narrowing values to `Debris`.
pub fn class() -> ClassToken(Instance(Debris)) {
  types.class_token("Debris")
}

/// Returns the `Debris` singleton service.
@external(javascript, "roblox:service", "Debris")
pub fn service() -> Instance(Debris)

/// Calls `Debris:AddItem`.
@external(javascript, "roblox:method", "AddItem")
pub fn add_item(
  self: Instance(Debris),
  item item: Instance(sub_1),
  lifetime lifetime: Float,
) -> Nil

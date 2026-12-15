import roblox/types.{
  type ClassToken, type Instance, type ReflectionMetadataClass,
  type ReflectionMetadataItem,
}

/// Class token for narrowing values to `ReflectionMetadataClass`.
pub fn class() -> ClassToken(
  Instance(ReflectionMetadataItem(ReflectionMetadataClass)),
) {
  types.class_token("ReflectionMetadataClass")
}

/// Creates a new `ReflectionMetadataClass` instance.
@external(javascript, "roblox:new", "ReflectionMetadataClass")
pub fn new() -> Instance(ReflectionMetadataItem(ReflectionMetadataClass))

/// Reads the `ExplorerImageIndex` property of `ReflectionMetadataClass`.
@external(javascript, "roblox:get", "ExplorerImageIndex")
pub fn explorer_image_index(
  self: Instance(ReflectionMetadataItem(ReflectionMetadataClass)),
) -> Int

/// Sets the `ExplorerImageIndex` property of `ReflectionMetadataClass`.
@external(javascript, "roblox:set", "ExplorerImageIndex")
pub fn set_explorer_image_index(
  self: Instance(ReflectionMetadataItem(ReflectionMetadataClass)),
  value value: Int,
) -> Nil

/// Reads the `ExplorerOrder` property of `ReflectionMetadataClass`.
@external(javascript, "roblox:get", "ExplorerOrder")
pub fn explorer_order(
  self: Instance(ReflectionMetadataItem(ReflectionMetadataClass)),
) -> Int

/// Sets the `ExplorerOrder` property of `ReflectionMetadataClass`.
@external(javascript, "roblox:set", "ExplorerOrder")
pub fn set_explorer_order(
  self: Instance(ReflectionMetadataItem(ReflectionMetadataClass)),
  value value: Int,
) -> Nil

/// Reads the `Insertable` property of `ReflectionMetadataClass`.
@external(javascript, "roblox:get", "Insertable")
pub fn insertable(
  self: Instance(ReflectionMetadataItem(ReflectionMetadataClass)),
) -> Bool

/// Sets the `Insertable` property of `ReflectionMetadataClass`.
@external(javascript, "roblox:set", "Insertable")
pub fn set_insertable(
  self: Instance(ReflectionMetadataItem(ReflectionMetadataClass)),
  value value: Bool,
) -> Nil

/// Reads the `PreferredParent` property of `ReflectionMetadataClass`.
@external(javascript, "roblox:get", "PreferredParent")
pub fn preferred_parent(
  self: Instance(ReflectionMetadataItem(ReflectionMetadataClass)),
) -> String

/// Sets the `PreferredParent` property of `ReflectionMetadataClass`.
@external(javascript, "roblox:set", "PreferredParent")
pub fn set_preferred_parent(
  self: Instance(ReflectionMetadataItem(ReflectionMetadataClass)),
  value value: String,
) -> Nil

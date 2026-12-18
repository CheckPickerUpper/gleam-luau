import roblox/types.{
  type Array, type ClassToken, type CollectionHandle, type CollectionService,
  type Connection, type Instance, type Signal, type Unknown, type Variant,
  type Yield,
}

/// Class token for narrowing values to `CollectionService`.
pub fn class() -> ClassToken(Instance(CollectionService)) {
  types.class_token("CollectionService")
}

/// Returns the `CollectionService` singleton service.
@external(javascript, "roblox:service", "CollectionService")
pub fn service() -> Instance(CollectionService)

/// Calls `CollectionService:AddTag`.
@external(javascript, "roblox:method", "AddTag")
pub fn add_tag(
  self: Instance(CollectionService),
  instance instance: Instance(sub_1),
  tag tag: String,
) -> Nil

/// Calls `CollectionService:CreateCollection`.
@external(javascript, "roblox:method", "CreateCollection")
pub fn create_collection(
  self: Instance(CollectionService),
  query query: String,
  root root: Instance(sub_1),
) -> CollectionHandle

/// Calls `CollectionService:GetAllTags`.
@external(javascript, "roblox:method_array", "GetAllTags")
pub fn get_all_tags(self: Instance(CollectionService)) -> Array(Variant)

/// Calls `CollectionService:GetCollections`.
@external(javascript, "roblox:method_array", "GetCollections")
pub fn get_collections(
  self: Instance(CollectionService),
  instance instance: Instance(sub_1),
) -> Array(Variant)

/// Calls `CollectionService:GetInstanceAddedSignal`.
@external(javascript, "roblox:method", "GetInstanceAddedSignal")
pub fn get_instance_added_signal(
  self: Instance(CollectionService),
  tag tag: String,
) -> Signal(Variant)

/// Calls `CollectionService:GetInstanceRemovedSignal`.
@external(javascript, "roblox:method", "GetInstanceRemovedSignal")
pub fn get_instance_removed_signal(
  self: Instance(CollectionService),
  tag tag: String,
) -> Signal(Variant)

/// Calls `CollectionService:GetTagged`.
@external(javascript, "roblox:method_array", "GetTagged")
pub fn get_tagged(
  self: Instance(CollectionService),
  tag tag: String,
) -> Array(Instance(Unknown))

/// Calls `CollectionService:GetTags`.
@external(javascript, "roblox:method_array", "GetTags")
pub fn get_tags(
  self: Instance(CollectionService),
  instance instance: Instance(sub_1),
) -> Array(Variant)

/// Calls `CollectionService:HasTag`.
@external(javascript, "roblox:method", "HasTag")
pub fn has_tag(
  self: Instance(CollectionService),
  instance instance: Instance(sub_1),
  tag tag: String,
) -> Bool

/// Calls `CollectionService:RemoveTag`.
@external(javascript, "roblox:method", "RemoveTag")
pub fn remove_tag(
  self: Instance(CollectionService),
  instance instance: Instance(sub_1),
  tag tag: String,
) -> Nil

/// Connects to the `CollectionService.TagAdded` event.
@external(javascript, "roblox:event_connect", "TagAdded")
pub fn on_tag_added(
  self: Instance(CollectionService),
  notify: fn(String) -> Nil,
) -> Connection

/// Connects once to the `CollectionService.TagAdded` event.
@external(javascript, "roblox:event_once", "TagAdded")
pub fn once_tag_added(
  self: Instance(CollectionService),
  notify: fn(String) -> Nil,
) -> Connection

/// Yields until `CollectionService.TagAdded` fires.
@external(javascript, "roblox:event_wait", "TagAdded")
pub fn wait_tag_added(self: Instance(CollectionService), yield: Yield) -> String

/// Connects to the `CollectionService.TagRemoved` event.
@external(javascript, "roblox:event_connect", "TagRemoved")
pub fn on_tag_removed(
  self: Instance(CollectionService),
  notify: fn(String) -> Nil,
) -> Connection

/// Connects once to the `CollectionService.TagRemoved` event.
@external(javascript, "roblox:event_once", "TagRemoved")
pub fn once_tag_removed(
  self: Instance(CollectionService),
  notify: fn(String) -> Nil,
) -> Connection

/// Yields until `CollectionService.TagRemoved` fires.
@external(javascript, "roblox:event_wait", "TagRemoved")
pub fn wait_tag_removed(
  self: Instance(CollectionService),
  yield: Yield,
) -> String

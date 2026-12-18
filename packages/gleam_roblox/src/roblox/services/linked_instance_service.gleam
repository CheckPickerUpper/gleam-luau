import gleam/option.{type Option}
import roblox/enums/data_model_change_type
import roblox/types.{
  type Array, type ClassToken, type Connection, type Content, type DataModelDiff,
  type Instance, type LinkedInstanceService, type ScopedInstanceIdentity,
  type Unknown, type Variant, type Yield,
}

/// Class token for narrowing values to `LinkedInstanceService`.
pub fn class() -> ClassToken(Instance(LinkedInstanceService)) {
  types.class_token("LinkedInstanceService")
}

/// Returns the `LinkedInstanceService` singleton service.
@external(javascript, "roblox:service", "LinkedInstanceService")
pub fn service() -> Instance(LinkedInstanceService)

/// Calls `LinkedInstanceService:GetLinkedInstances`.
@external(javascript, "roblox:method_array", "GetLinkedInstances")
pub fn get_linked_instances(
  self: Instance(LinkedInstanceService),
  source source: Content,
  options options: Variant,
) -> Array(Variant)

/// Calls `LinkedInstanceService:GetOverrides`.
@external(javascript, "roblox:method_option", "GetOverrides")
pub fn get_overrides(
  self: Instance(LinkedInstanceService),
  scope_root scope_root: Instance(sub_1),
) -> Option(DataModelDiff)

/// Calls `LinkedInstanceService:IsLinked`.
@external(javascript, "roblox:method", "IsLinked")
pub fn is_linked(
  self: Instance(LinkedInstanceService),
  instance instance: Instance(sub_1),
) -> Bool

/// Calls `LinkedInstanceService:Unlink`.
@external(javascript, "roblox:method", "Unlink")
pub fn unlink(
  self: Instance(LinkedInstanceService),
  root root: Instance(sub_1),
) -> Nil

/// Calls `LinkedInstanceService:RevertAttributeOverridesAsync`.
@external(javascript, "roblox:yield_method", "RevertAttributeOverridesAsync")
pub fn revert_attribute_overrides_async(
  self: Instance(LinkedInstanceService),
  scope_root scope_root: Instance(sub_1),
  identities identities: Array(Variant),
  attribute_names attribute_names: Array(Variant),
  yield yield: Yield,
) -> Nil

/// Calls `LinkedInstanceService:RevertInstanceOverridesAsync`.
@external(javascript, "roblox:yield_method", "RevertInstanceOverridesAsync")
pub fn revert_instance_overrides_async(
  self: Instance(LinkedInstanceService),
  scope_root scope_root: Instance(sub_1),
  identities identities: Array(Variant),
  yield yield: Yield,
) -> Nil

/// Calls `LinkedInstanceService:RevertPackageOverridesAsync`.
@external(javascript, "roblox:yield_method", "RevertPackageOverridesAsync")
pub fn revert_package_overrides_async(
  self: Instance(LinkedInstanceService),
  package_roots package_roots: Array(Variant),
  yield yield: Yield,
) -> Nil

/// Calls `LinkedInstanceService:RevertPropertyOverridesAsync`.
@external(javascript, "roblox:yield_method", "RevertPropertyOverridesAsync")
pub fn revert_property_overrides_async(
  self: Instance(LinkedInstanceService),
  scope_root scope_root: Instance(sub_1),
  identities identities: Array(Variant),
  property_names property_names: Array(Variant),
  yield yield: Yield,
) -> Nil

/// Connects to the `LinkedInstanceService.OverrideStateChanged` event.
@external(javascript, "roblox:event_connect", "OverrideStateChanged")
pub fn on_override_state_changed(
  self: Instance(LinkedInstanceService),
  notify: fn(
    Instance(Unknown),
    ScopedInstanceIdentity,
    data_model_change_type.DataModelChangeType,
    Array(Variant),
  ) -> Nil,
) -> Connection

/// Connects once to the `LinkedInstanceService.OverrideStateChanged` event.
@external(javascript, "roblox:event_once", "OverrideStateChanged")
pub fn once_override_state_changed(
  self: Instance(LinkedInstanceService),
  notify: fn(
    Instance(Unknown),
    ScopedInstanceIdentity,
    data_model_change_type.DataModelChangeType,
    Array(Variant),
  ) -> Nil,
) -> Connection

/// Yields until `LinkedInstanceService.OverrideStateChanged` fires.
@external(javascript, "roblox:event_wait_tuple", "OverrideStateChanged")
pub fn wait_override_state_changed(
  self: Instance(LinkedInstanceService),
  yield: Yield,
) -> #(
  Instance(Unknown),
  ScopedInstanceIdentity,
  data_model_change_type.DataModelChangeType,
  Array(Variant),
)

/// Connects to the `LinkedInstanceService.OverridesCleared` event.
@external(javascript, "roblox:event_connect", "OverridesCleared")
pub fn on_overrides_cleared(
  self: Instance(LinkedInstanceService),
  notify: fn(Instance(Unknown), ScopedInstanceIdentity) -> Nil,
) -> Connection

/// Connects once to the `LinkedInstanceService.OverridesCleared` event.
@external(javascript, "roblox:event_once", "OverridesCleared")
pub fn once_overrides_cleared(
  self: Instance(LinkedInstanceService),
  notify: fn(Instance(Unknown), ScopedInstanceIdentity) -> Nil,
) -> Connection

/// Yields until `LinkedInstanceService.OverridesCleared` fires.
@external(javascript, "roblox:event_wait_tuple", "OverridesCleared")
pub fn wait_overrides_cleared(
  self: Instance(LinkedInstanceService),
  yield: Yield,
) -> #(Instance(Unknown), ScopedInstanceIdentity)

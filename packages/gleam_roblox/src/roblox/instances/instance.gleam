import gleam/option.{type Option}
import roblox/types.{
  type Actor, type Array, type ClassToken, type Connection, type Instance,
  type Model, type PVInstance, type SecurityCapabilities, type Signal,
  type Unknown, type Variant, type Yield,
}

/// Class token for narrowing values to `Instance`.
pub fn class() -> ClassToken(Instance(Unknown)) {
  types.class_token("Instance")
}

/// Narrows an instance to a target Roblox class when `IsA` succeeds.
@external(javascript, "roblox:narrow", "IsA")
pub fn narrow(
  instance: Instance(sub),
  to class: ClassToken(target),
) -> Option(target)

/// Finds a direct child by name and narrows it to a target Roblox class.
@external(javascript, "roblox:find_child_as", "FindFirstChild")
pub fn find_first_child_as(
  parent: Instance(sub),
  named name: String,
  class class: ClassToken(target),
) -> Option(target)

/// Waits for a direct child by name and narrows it to a target Roblox class.
@external(javascript, "roblox:wait_child_as", "WaitForChild")
pub fn wait_for_child_as(
  parent: Instance(sub),
  named name: String,
  class class: ClassToken(target),
  yield yield: Yield,
) -> Option(target)

/// Finds the first child matching a target Roblox class token.
@external(javascript, "roblox:find_child_which_is_a", "FindFirstChildWhichIsA")
pub fn find_first_child_which_is_a(
  parent: Instance(sub),
  class class: ClassToken(target),
  recursive recursive: Bool,
) -> Option(target)

/// Finds the first ancestor matching a target Roblox class token.
@external(javascript, "roblox:find_ancestor_which_is_a", "FindFirstAncestorWhichIsA")
pub fn find_first_ancestor_which_is_a(
  child: Instance(sub),
  class class: ClassToken(target),
) -> Option(target)

/// Subscribes to changes to the instance's `Name` property.
@external(javascript, "roblox:property_changed_connect", "Name")
pub fn on_name_changed(
  instance: Instance(sub),
  notify: fn(String) -> Nil,
) -> Connection

/// Clones an instance while preserving its static Roblox class type.
/// Returns `None` when `Archivable` is `false`.
@external(javascript, "roblox:method_option", "Clone")
pub fn clone(instance: Instance(sub)) -> Option(Instance(sub))

/// Reads the `ClassName` property of `Instance`.
@external(javascript, "roblox:get", "ClassName")
pub fn class_name(self: Instance(sub)) -> String

/// Calls `Instance:GetPropertyChangedSignal`.
@external(javascript, "roblox:method", "GetPropertyChangedSignal")
pub fn get_property_changed_signal(
  self: Instance(sub),
  property property: String,
) -> Signal(Variant)

/// Connects to the `Instance.Changed` event.
@external(javascript, "roblox:event_connect", "Changed")
pub fn on_changed(self: Instance(sub), notify: fn(String) -> Nil) -> Connection

/// Connects once to the `Instance.Changed` event.
@external(javascript, "roblox:event_once", "Changed")
pub fn once_changed(
  self: Instance(sub),
  notify: fn(String) -> Nil,
) -> Connection

/// Yields until `Instance.Changed` fires.
@external(javascript, "roblox:event_wait", "Changed")
pub fn wait_changed(self: Instance(sub), yield: Yield) -> String

/// Reads the `Archivable` property of `Instance`.
@external(javascript, "roblox:get", "Archivable")
pub fn archivable(self: Instance(sub)) -> Bool

/// Sets the `Archivable` property of `Instance`.
@external(javascript, "roblox:set", "Archivable")
pub fn set_archivable(self: Instance(sub), value value: Bool) -> Nil

/// Reads the `Capabilities` property of `Instance`.
@external(javascript, "roblox:get", "Capabilities")
pub fn capabilities(self: Instance(sub)) -> SecurityCapabilities

/// Sets the `Capabilities` property of `Instance`.
@external(javascript, "roblox:set", "Capabilities")
pub fn set_capabilities(
  self: Instance(sub),
  value value: SecurityCapabilities,
) -> Nil

/// Reads the `Name` property of `Instance`.
@external(javascript, "roblox:get", "Name")
pub fn name(self: Instance(sub)) -> String

/// Sets the `Name` property of `Instance`.
@external(javascript, "roblox:set", "Name")
pub fn set_name(self: Instance(sub), value value: String) -> Nil

/// Reads the `Parent` property of `Instance`.
@external(javascript, "roblox:get_option", "Parent")
pub fn parent(self: Instance(sub)) -> Option(Instance(Unknown))

/// Sets the `Parent` property of `Instance`.
@external(javascript, "roblox:set_option", "Parent")
pub fn set_parent(
  self: Instance(sub),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `Sandboxed` property of `Instance`.
@external(javascript, "roblox:get", "Sandboxed")
pub fn sandboxed(self: Instance(sub)) -> Bool

/// Sets the `Sandboxed` property of `Instance`.
@external(javascript, "roblox:set", "Sandboxed")
pub fn set_sandboxed(self: Instance(sub), value value: Bool) -> Nil

/// Calls `Instance:AddTag`.
@external(javascript, "roblox:method", "AddTag")
pub fn add_tag(self: Instance(sub), tag tag: String) -> Nil

/// Calls `Instance:ClearAllChildren`.
@external(javascript, "roblox:method", "ClearAllChildren")
pub fn clear_all_children(self: Instance(sub)) -> Nil

/// Calls `Instance:Destroy`.
@external(javascript, "roblox:method", "Destroy")
pub fn destroy(self: Instance(sub)) -> Nil

/// Calls `Instance:FindFirstAncestor`.
@external(javascript, "roblox:method_option", "FindFirstAncestor")
pub fn find_first_ancestor(
  self: Instance(sub),
  name name: String,
) -> Option(Instance(Unknown))

/// Calls `Instance:FindFirstAncestorOfClass`.
@external(javascript, "roblox:method_option", "FindFirstAncestorOfClass")
pub fn find_first_ancestor_of_class(
  self: Instance(sub),
  class_name class_name: String,
) -> Option(Instance(Unknown))

/// Calls `Instance:FindFirstChild`.
@external(javascript, "roblox:method_option", "FindFirstChild")
pub fn find_first_child(
  self: Instance(sub),
  name name: String,
  recursive recursive: Bool,
) -> Option(Instance(Unknown))

/// Calls `Instance:FindFirstChildOfClass`.
@external(javascript, "roblox:method_option", "FindFirstChildOfClass")
pub fn find_first_child_of_class(
  self: Instance(sub),
  class_name class_name: String,
) -> Option(Instance(Unknown))

/// Calls `Instance:FindFirstDescendant`.
@external(javascript, "roblox:method_option", "FindFirstDescendant")
pub fn find_first_descendant(
  self: Instance(sub),
  name name: String,
) -> Option(Instance(Unknown))

/// Calls `Instance:GetActor`.
@external(javascript, "roblox:method_option", "GetActor")
pub fn get_actor(
  self: Instance(sub),
) -> Option(Instance(PVInstance(Model(Actor))))

/// Calls `Instance:GetAttribute`.
@external(javascript, "roblox:method", "GetAttribute")
pub fn get_attribute(
  self: Instance(sub),
  attribute attribute: String,
) -> Variant

/// Calls `Instance:GetAttributeChangedSignal`.
@external(javascript, "roblox:method", "GetAttributeChangedSignal")
pub fn get_attribute_changed_signal(
  self: Instance(sub),
  attribute attribute: String,
) -> Signal(Variant)

/// Calls `Instance:GetAttributes`.
@external(javascript, "roblox:method", "GetAttributes")
pub fn get_attributes(self: Instance(sub)) -> Variant

/// Calls `Instance:GetChildren`.
@external(javascript, "roblox:method_array", "GetChildren")
pub fn get_children(self: Instance(sub)) -> Array(Instance(Unknown))

/// Calls `Instance:GetDescendants`.
@external(javascript, "roblox:method_array", "GetDescendants")
pub fn get_descendants(self: Instance(sub)) -> Array(Instance(Unknown))

/// Calls `Instance:GetFullName`.
@external(javascript, "roblox:method", "GetFullName")
pub fn get_full_name(self: Instance(sub)) -> String

/// Calls `Instance:GetStyled`.
@external(javascript, "roblox:method", "GetStyled")
pub fn get_styled(
  self: Instance(sub),
  name name: String,
  selector selector: Option(String),
) -> Variant

/// Calls `Instance:GetStyledPropertyChangedSignal`.
@external(javascript, "roblox:method", "GetStyledPropertyChangedSignal")
pub fn get_styled_property_changed_signal(
  self: Instance(sub),
  property property: String,
) -> Signal(Variant)

/// Calls `Instance:GetTags`.
@external(javascript, "roblox:method_array", "GetTags")
pub fn get_tags(self: Instance(sub)) -> Array(Variant)

/// Calls `Instance:HasTag`.
@external(javascript, "roblox:method", "HasTag")
pub fn has_tag(self: Instance(sub), tag tag: String) -> Bool

/// Calls `Instance:IsAncestorOf`.
@external(javascript, "roblox:method", "IsAncestorOf")
pub fn is_ancestor_of(
  self: Instance(sub),
  descendant descendant: Instance(sub_1),
) -> Bool

/// Calls `Instance:IsDescendantOf`.
@external(javascript, "roblox:method", "IsDescendantOf")
pub fn is_descendant_of(
  self: Instance(sub),
  ancestor ancestor: Instance(sub_1),
) -> Bool

/// Calls `Instance:IsPropertyModified`.
@external(javascript, "roblox:method", "IsPropertyModified")
pub fn is_property_modified(
  self: Instance(sub),
  property property: String,
) -> Bool

/// Calls `Instance:QueryDescendants`.
@external(javascript, "roblox:method_array", "QueryDescendants")
pub fn query_descendants(
  self: Instance(sub),
  selector selector: String,
) -> Array(Instance(Unknown))

/// Calls `Instance:RemoveTag`.
@external(javascript, "roblox:method", "RemoveTag")
pub fn remove_tag(self: Instance(sub), tag tag: String) -> Nil

/// Calls `Instance:ResetPropertyToDefault`.
@external(javascript, "roblox:method", "ResetPropertyToDefault")
pub fn reset_property_to_default(
  self: Instance(sub),
  property property: String,
) -> Nil

/// Calls `Instance:SetAttribute`.
@external(javascript, "roblox:method", "SetAttribute")
pub fn set_attribute(
  self: Instance(sub),
  attribute attribute: String,
  value value: Variant,
) -> Nil

/// Calls `Instance:WaitForChild`.
@external(javascript, "roblox:yield_method_option", "WaitForChild")
pub fn wait_for_child(
  self: Instance(sub),
  child_name child_name: String,
  time_out time_out: Float,
  yield yield: Yield,
) -> Option(Instance(Unknown))

/// Connects to the `Instance.AncestryChanged` event.
@external(javascript, "roblox:event_connect", "AncestryChanged")
pub fn on_ancestry_changed(
  self: Instance(sub),
  notify: fn(Instance(Unknown), Option(Instance(Unknown))) -> Nil,
) -> Connection

/// Connects once to the `Instance.AncestryChanged` event.
@external(javascript, "roblox:event_once", "AncestryChanged")
pub fn once_ancestry_changed(
  self: Instance(sub),
  notify: fn(Instance(Unknown), Option(Instance(Unknown))) -> Nil,
) -> Connection

/// Yields until `Instance.AncestryChanged` fires.
@external(javascript, "roblox:event_wait_tuple", "AncestryChanged")
pub fn wait_ancestry_changed(
  self: Instance(sub),
  yield: Yield,
) -> #(Instance(Unknown), Option(Instance(Unknown)))

/// Connects to the `Instance.AttributeChanged` event.
@external(javascript, "roblox:event_connect", "AttributeChanged")
pub fn on_attribute_changed(
  self: Instance(sub),
  notify: fn(String) -> Nil,
) -> Connection

/// Connects once to the `Instance.AttributeChanged` event.
@external(javascript, "roblox:event_once", "AttributeChanged")
pub fn once_attribute_changed(
  self: Instance(sub),
  notify: fn(String) -> Nil,
) -> Connection

/// Yields until `Instance.AttributeChanged` fires.
@external(javascript, "roblox:event_wait", "AttributeChanged")
pub fn wait_attribute_changed(self: Instance(sub), yield: Yield) -> String

/// Connects to the `Instance.ChildAdded` event.
@external(javascript, "roblox:event_connect", "ChildAdded")
pub fn on_child_added(
  self: Instance(sub),
  notify: fn(Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `Instance.ChildAdded` event.
@external(javascript, "roblox:event_once", "ChildAdded")
pub fn once_child_added(
  self: Instance(sub),
  notify: fn(Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `Instance.ChildAdded` fires.
@external(javascript, "roblox:event_wait", "ChildAdded")
pub fn wait_child_added(self: Instance(sub), yield: Yield) -> Instance(Unknown)

/// Connects to the `Instance.ChildRemoved` event.
@external(javascript, "roblox:event_connect", "ChildRemoved")
pub fn on_child_removed(
  self: Instance(sub),
  notify: fn(Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `Instance.ChildRemoved` event.
@external(javascript, "roblox:event_once", "ChildRemoved")
pub fn once_child_removed(
  self: Instance(sub),
  notify: fn(Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `Instance.ChildRemoved` fires.
@external(javascript, "roblox:event_wait", "ChildRemoved")
pub fn wait_child_removed(
  self: Instance(sub),
  yield: Yield,
) -> Instance(Unknown)

/// Connects to the `Instance.DescendantAdded` event.
@external(javascript, "roblox:event_connect", "DescendantAdded")
pub fn on_descendant_added(
  self: Instance(sub),
  notify: fn(Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `Instance.DescendantAdded` event.
@external(javascript, "roblox:event_once", "DescendantAdded")
pub fn once_descendant_added(
  self: Instance(sub),
  notify: fn(Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `Instance.DescendantAdded` fires.
@external(javascript, "roblox:event_wait", "DescendantAdded")
pub fn wait_descendant_added(
  self: Instance(sub),
  yield: Yield,
) -> Instance(Unknown)

/// Connects to the `Instance.DescendantRemoving` event.
@external(javascript, "roblox:event_connect", "DescendantRemoving")
pub fn on_descendant_removing(
  self: Instance(sub),
  notify: fn(Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `Instance.DescendantRemoving` event.
@external(javascript, "roblox:event_once", "DescendantRemoving")
pub fn once_descendant_removing(
  self: Instance(sub),
  notify: fn(Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `Instance.DescendantRemoving` fires.
@external(javascript, "roblox:event_wait", "DescendantRemoving")
pub fn wait_descendant_removing(
  self: Instance(sub),
  yield: Yield,
) -> Instance(Unknown)

/// Connects to the `Instance.Destroying` event.
@external(javascript, "roblox:event_connect", "Destroying")
pub fn on_destroying(self: Instance(sub), notify: fn() -> Nil) -> Connection

/// Connects once to the `Instance.Destroying` event.
@external(javascript, "roblox:event_once", "Destroying")
pub fn once_destroying(self: Instance(sub), notify: fn() -> Nil) -> Connection

/// Yields until `Instance.Destroying` fires.
@external(javascript, "roblox:event_wait", "Destroying")
pub fn wait_destroying(self: Instance(sub), yield: Yield) -> Nil

/// Connects to the `Instance.StyledPropertiesChanged` event.
@external(javascript, "roblox:event_connect", "StyledPropertiesChanged")
pub fn on_styled_properties_changed(
  self: Instance(sub),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `Instance.StyledPropertiesChanged` event.
@external(javascript, "roblox:event_once", "StyledPropertiesChanged")
pub fn once_styled_properties_changed(
  self: Instance(sub),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `Instance.StyledPropertiesChanged` fires.
@external(javascript, "roblox:event_wait", "StyledPropertiesChanged")
pub fn wait_styled_properties_changed(self: Instance(sub), yield: Yield) -> Nil

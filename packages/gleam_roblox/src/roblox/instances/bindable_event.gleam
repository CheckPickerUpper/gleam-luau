import roblox/types.{
  type BindableEvent, type ClassToken, type Connection, type Instance,
  type Variant, type Yield,
}

/// Class token for narrowing values to `BindableEvent`.
pub fn class() -> ClassToken(Instance(BindableEvent)) {
  types.class_token("BindableEvent")
}

/// Creates a new `BindableEvent` instance.
@external(javascript, "roblox:new", "BindableEvent")
pub fn new() -> Instance(BindableEvent)

/// Calls `BindableEvent:Fire`.
@external(javascript, "roblox:method", "Fire")
pub fn fire(self: Instance(BindableEvent), arguments arguments: Variant) -> Nil

/// Connects to the `BindableEvent.Event` event.
@external(javascript, "roblox:event_connect", "Event")
pub fn on_event(
  self: Instance(BindableEvent),
  notify: fn(Variant) -> Nil,
) -> Connection

/// Connects once to the `BindableEvent.Event` event.
@external(javascript, "roblox:event_once", "Event")
pub fn once_event(
  self: Instance(BindableEvent),
  notify: fn(Variant) -> Nil,
) -> Connection

/// Yields until `BindableEvent.Event` fires.
@external(javascript, "roblox:event_wait", "Event")
pub fn wait_event(self: Instance(BindableEvent), yield: Yield) -> Variant

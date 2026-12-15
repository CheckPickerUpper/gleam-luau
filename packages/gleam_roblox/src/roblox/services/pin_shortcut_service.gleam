import roblox/types.{type ClassToken, type Instance, type PinShortcutService}

/// Class token for narrowing values to `PinShortcutService`.
pub fn class() -> ClassToken(Instance(PinShortcutService)) {
  types.class_token("PinShortcutService")
}

/// Returns the `PinShortcutService` singleton service.
@external(javascript, "roblox:service", "PinShortcutService")
pub fn service() -> Instance(PinShortcutService)

import roblox/types.{type ClassToken, type Instance, type Visit}

/// Class token for narrowing values to `Visit`.
pub fn class() -> ClassToken(Instance(Visit)) {
  types.class_token("Visit")
}

/// Returns the `Visit` singleton service.
@external(javascript, "roblox:service", "Visit")
pub fn service() -> Instance(Visit)

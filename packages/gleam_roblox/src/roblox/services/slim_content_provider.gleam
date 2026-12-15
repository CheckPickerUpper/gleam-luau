import roblox/types.{
  type CacheableContentProvider, type ClassToken, type Instance,
  type SlimContentProvider,
}

/// Class token for narrowing values to `SlimContentProvider`.
pub fn class() -> ClassToken(
  Instance(CacheableContentProvider(SlimContentProvider)),
) {
  types.class_token("SlimContentProvider")
}

/// Returns the `SlimContentProvider` singleton service.
@external(javascript, "roblox:service", "SlimContentProvider")
pub fn service() -> Instance(CacheableContentProvider(SlimContentProvider))

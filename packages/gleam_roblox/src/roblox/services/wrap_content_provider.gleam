import roblox/types.{
  type CacheableContentProvider, type ClassToken, type Instance,
  type WrapContentProvider,
}

/// Class token for narrowing values to `WrapContentProvider`.
pub fn class() -> ClassToken(
  Instance(CacheableContentProvider(WrapContentProvider)),
) {
  types.class_token("WrapContentProvider")
}

/// Returns the `WrapContentProvider` singleton service.
@external(javascript, "roblox:service", "WrapContentProvider")
pub fn service() -> Instance(CacheableContentProvider(WrapContentProvider))

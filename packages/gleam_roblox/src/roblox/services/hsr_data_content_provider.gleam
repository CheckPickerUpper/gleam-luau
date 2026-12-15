import roblox/types.{
  type CacheableContentProvider, type ClassToken, type HSRDataContentProvider,
  type Instance,
}

/// Class token for narrowing values to `HSRDataContentProvider`.
pub fn class() -> ClassToken(
  Instance(CacheableContentProvider(HSRDataContentProvider)),
) {
  types.class_token("HSRDataContentProvider")
}

/// Returns the `HSRDataContentProvider` singleton service.
@external(javascript, "roblox:service", "HSRDataContentProvider")
pub fn service() -> Instance(CacheableContentProvider(HSRDataContentProvider))

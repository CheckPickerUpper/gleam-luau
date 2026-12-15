import roblox/types.{
  type CacheableContentProvider, type ClassToken, type Instance,
  type SolidModelContentProvider,
}

/// Class token for narrowing values to `SolidModelContentProvider`.
pub fn class() -> ClassToken(
  Instance(CacheableContentProvider(SolidModelContentProvider)),
) {
  types.class_token("SolidModelContentProvider")
}

/// Returns the `SolidModelContentProvider` singleton service.
@external(javascript, "roblox:service", "SolidModelContentProvider")
pub fn service() -> Instance(
  CacheableContentProvider(SolidModelContentProvider),
)

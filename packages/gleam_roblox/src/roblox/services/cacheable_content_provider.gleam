import roblox/types.{
  type CacheableContentProvider, type ClassToken, type Exact, type Instance,
  type Unknown,
}

/// Class token for narrowing values to `CacheableContentProvider`.
pub fn class() -> ClassToken(Instance(CacheableContentProvider(Unknown))) {
  types.class_token("CacheableContentProvider")
}

/// Returns the `CacheableContentProvider` singleton service.
@external(javascript, "roblox:service", "CacheableContentProvider")
pub fn service() -> Instance(CacheableContentProvider(Exact))

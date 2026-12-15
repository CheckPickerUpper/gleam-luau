import roblox/types.{
  type CacheableContentProvider, type ClassToken, type Instance,
  type MeshContentProvider,
}

/// Class token for narrowing values to `MeshContentProvider`.
pub fn class() -> ClassToken(
  Instance(CacheableContentProvider(MeshContentProvider)),
) {
  types.class_token("MeshContentProvider")
}

/// Returns the `MeshContentProvider` singleton service.
@external(javascript, "roblox:service", "MeshContentProvider")
pub fn service() -> Instance(CacheableContentProvider(MeshContentProvider))

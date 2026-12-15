import roblox/types.{type ClassToken, type Instance, type PatchBundlerFileWatch}

/// Class token for narrowing values to `PatchBundlerFileWatch`.
pub fn class() -> ClassToken(Instance(PatchBundlerFileWatch)) {
  types.class_token("PatchBundlerFileWatch")
}

/// Returns the `PatchBundlerFileWatch` singleton service.
@external(javascript, "roblox:service", "PatchBundlerFileWatch")
pub fn service() -> Instance(PatchBundlerFileWatch)

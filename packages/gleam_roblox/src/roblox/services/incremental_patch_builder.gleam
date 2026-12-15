import roblox/types.{
  type ClassToken, type IncrementalPatchBuilder, type Instance,
}

/// Class token for narrowing values to `IncrementalPatchBuilder`.
pub fn class() -> ClassToken(Instance(IncrementalPatchBuilder)) {
  types.class_token("IncrementalPatchBuilder")
}

/// Returns the `IncrementalPatchBuilder` singleton service.
@external(javascript, "roblox:service", "IncrementalPatchBuilder")
pub fn service() -> Instance(IncrementalPatchBuilder)

/// Reads the `AddPathsToBundle` property of `IncrementalPatchBuilder`.
@external(javascript, "roblox:get", "AddPathsToBundle")
pub fn add_paths_to_bundle(self: Instance(IncrementalPatchBuilder)) -> Bool

/// Sets the `AddPathsToBundle` property of `IncrementalPatchBuilder`.
@external(javascript, "roblox:set", "AddPathsToBundle")
pub fn set_add_paths_to_bundle(
  self: Instance(IncrementalPatchBuilder),
  value value: Bool,
) -> Nil

/// Reads the `BuildDebouncePeriod` property of `IncrementalPatchBuilder`.
@external(javascript, "roblox:get", "BuildDebouncePeriod")
pub fn build_debounce_period(self: Instance(IncrementalPatchBuilder)) -> Float

/// Sets the `BuildDebouncePeriod` property of `IncrementalPatchBuilder`.
@external(javascript, "roblox:set", "BuildDebouncePeriod")
pub fn set_build_debounce_period(
  self: Instance(IncrementalPatchBuilder),
  value value: Float,
) -> Nil

/// Reads the `HighCompression` property of `IncrementalPatchBuilder`.
@external(javascript, "roblox:get", "HighCompression")
pub fn high_compression(self: Instance(IncrementalPatchBuilder)) -> Bool

/// Sets the `HighCompression` property of `IncrementalPatchBuilder`.
@external(javascript, "roblox:set", "HighCompression")
pub fn set_high_compression(
  self: Instance(IncrementalPatchBuilder),
  value value: Bool,
) -> Nil

/// Reads the `SerializePatch` property of `IncrementalPatchBuilder`.
@external(javascript, "roblox:get", "SerializePatch")
pub fn serialize_patch(self: Instance(IncrementalPatchBuilder)) -> Bool

/// Sets the `SerializePatch` property of `IncrementalPatchBuilder`.
@external(javascript, "roblox:set", "SerializePatch")
pub fn set_serialize_patch(
  self: Instance(IncrementalPatchBuilder),
  value value: Bool,
) -> Nil

/// Reads the `UseFileLevelCompressionInsteadOfChunk` property of `IncrementalPatchBuilder`.
@external(javascript, "roblox:get", "UseFileLevelCompressionInsteadOfChunk")
pub fn use_file_level_compression_instead_of_chunk(
  self: Instance(IncrementalPatchBuilder),
) -> Bool

/// Sets the `UseFileLevelCompressionInsteadOfChunk` property of `IncrementalPatchBuilder`.
@external(javascript, "roblox:set", "UseFileLevelCompressionInsteadOfChunk")
pub fn set_use_file_level_compression_instead_of_chunk(
  self: Instance(IncrementalPatchBuilder),
  value value: Bool,
) -> Nil

/// Reads the `ZstdCompression` property of `IncrementalPatchBuilder`.
@external(javascript, "roblox:get", "ZstdCompression")
pub fn zstd_compression(self: Instance(IncrementalPatchBuilder)) -> Bool

/// Sets the `ZstdCompression` property of `IncrementalPatchBuilder`.
@external(javascript, "roblox:set", "ZstdCompression")
pub fn set_zstd_compression(
  self: Instance(IncrementalPatchBuilder),
  value value: Bool,
) -> Nil

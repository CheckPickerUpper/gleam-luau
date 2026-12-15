import gleam/option.{type Option}
import roblox/enums/compression_algorithm
import roblox/enums/hash_algorithm
import roblox/types.{
  type ClassToken, type EncodingService, type Instance, type LuauBuffer,
}

/// Class token for narrowing values to `EncodingService`.
pub fn class() -> ClassToken(Instance(EncodingService)) {
  types.class_token("EncodingService")
}

/// Returns the `EncodingService` singleton service.
@external(javascript, "roblox:service", "EncodingService")
pub fn service() -> Instance(EncodingService)

/// Calls `EncodingService:Base64Decode`.
@external(javascript, "roblox:method", "Base64Decode")
pub fn base64_decode(
  self: Instance(EncodingService),
  input input: LuauBuffer,
) -> LuauBuffer

/// Calls `EncodingService:Base64Encode`.
@external(javascript, "roblox:method", "Base64Encode")
pub fn base64_encode(
  self: Instance(EncodingService),
  input input: LuauBuffer,
) -> LuauBuffer

/// Calls `EncodingService:CompressBuffer`.
@external(javascript, "roblox:method", "CompressBuffer")
pub fn compress_buffer(
  self: Instance(EncodingService),
  input input: LuauBuffer,
  algorithm algorithm: compression_algorithm.CompressionAlgorithm,
  compression_level compression_level: Int,
) -> LuauBuffer

/// Calls `EncodingService:ComputeBufferHash`.
@external(javascript, "roblox:method", "ComputeBufferHash")
pub fn compute_buffer_hash(
  self: Instance(EncodingService),
  input input: LuauBuffer,
  algorithm algorithm: hash_algorithm.HashAlgorithm,
) -> LuauBuffer

/// Calls `EncodingService:ComputeStringHash`.
@external(javascript, "roblox:method", "ComputeStringHash")
pub fn compute_string_hash(
  self: Instance(EncodingService),
  input input: String,
  algorithm algorithm: hash_algorithm.HashAlgorithm,
) -> String

/// Calls `EncodingService:DecompressBuffer`.
@external(javascript, "roblox:method", "DecompressBuffer")
pub fn decompress_buffer(
  self: Instance(EncodingService),
  input input: LuauBuffer,
  algorithm algorithm: compression_algorithm.CompressionAlgorithm,
) -> LuauBuffer

/// Calls `EncodingService:GetDecompressedBufferSize`.
@external(javascript, "roblox:method_option", "GetDecompressedBufferSize")
pub fn get_decompressed_buffer_size(
  self: Instance(EncodingService),
  input input: LuauBuffer,
  algorithm algorithm: compression_algorithm.CompressionAlgorithm,
) -> Option(Int)

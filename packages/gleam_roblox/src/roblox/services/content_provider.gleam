import roblox/enums/asset_fetch_status
import roblox/types.{
  type Array, type ClassToken, type Connection, type ContentId,
  type ContentProvider, type Instance, type LuauFunction, type Signal,
  type Variant, type Yield,
}

/// Class token for narrowing values to `ContentProvider`.
pub fn class() -> ClassToken(Instance(ContentProvider)) {
  types.class_token("ContentProvider")
}

/// Returns the `ContentProvider` singleton service.
@external(javascript, "roblox:service", "ContentProvider")
pub fn service() -> Instance(ContentProvider)

/// Reads the `BaseUrl` property of `ContentProvider`.
@external(javascript, "roblox:get", "BaseUrl")
pub fn base_url(self: Instance(ContentProvider)) -> String

/// Reads the `RequestQueueSize` property of `ContentProvider`.
@external(javascript, "roblox:get", "RequestQueueSize")
pub fn request_queue_size(self: Instance(ContentProvider)) -> Int

/// Calls `ContentProvider:GetAssetFetchStatus`.
@external(javascript, "roblox:method", "GetAssetFetchStatus")
pub fn get_asset_fetch_status(
  self: Instance(ContentProvider),
  content_id content_id: ContentId,
) -> asset_fetch_status.AssetFetchStatus

/// Calls `ContentProvider:GetAssetFetchStatusChangedSignal`.
@external(javascript, "roblox:method", "GetAssetFetchStatusChangedSignal")
pub fn get_asset_fetch_status_changed_signal(
  self: Instance(ContentProvider),
  content_id content_id: ContentId,
) -> Signal(Variant)

/// Calls `ContentProvider:ListEncryptedAssets`.
@external(javascript, "roblox:method_array", "ListEncryptedAssets")
pub fn list_encrypted_assets(self: Instance(ContentProvider)) -> Array(Variant)

/// Calls `ContentProvider:RegisterDefaultEncryptionKey`.
@external(javascript, "roblox:method", "RegisterDefaultEncryptionKey")
pub fn register_default_encryption_key(
  self: Instance(ContentProvider),
  encryption_key encryption_key: String,
) -> Nil

/// Calls `ContentProvider:RegisterDefaultSessionKey`.
@external(javascript, "roblox:method", "RegisterDefaultSessionKey")
pub fn register_default_session_key(
  self: Instance(ContentProvider),
  session_key session_key: String,
) -> Nil

/// Calls `ContentProvider:RegisterEncryptedAsset`.
@external(javascript, "roblox:method", "RegisterEncryptedAsset")
pub fn register_encrypted_asset(
  self: Instance(ContentProvider),
  asset_id asset_id: ContentId,
  encryption_key encryption_key: String,
) -> Nil

/// Calls `ContentProvider:RegisterSessionEncryptedAsset`.
@external(javascript, "roblox:method", "RegisterSessionEncryptedAsset")
pub fn register_session_encrypted_asset(
  self: Instance(ContentProvider),
  content_id content_id: ContentId,
  session_key session_key: String,
) -> Nil

/// Calls `ContentProvider:UnregisterDefaultEncryptionKey`.
@external(javascript, "roblox:method", "UnregisterDefaultEncryptionKey")
pub fn unregister_default_encryption_key(self: Instance(ContentProvider)) -> Nil

/// Calls `ContentProvider:UnregisterEncryptedAsset`.
@external(javascript, "roblox:method", "UnregisterEncryptedAsset")
pub fn unregister_encrypted_asset(
  self: Instance(ContentProvider),
  asset_id asset_id: ContentId,
) -> Nil

/// Calls `ContentProvider:PreloadAsync`.
@external(javascript, "roblox:yield_method", "PreloadAsync")
pub fn preload_async(
  self: Instance(ContentProvider),
  content_id_list content_id_list: Array(Variant),
  callback_function callback_function: LuauFunction,
  yield yield: Yield,
) -> Nil

/// Connects to the `ContentProvider.AssetFetchFailed` event.
@external(javascript, "roblox:event_connect", "AssetFetchFailed")
pub fn on_asset_fetch_failed(
  self: Instance(ContentProvider),
  notify: fn(ContentId) -> Nil,
) -> Connection

/// Connects once to the `ContentProvider.AssetFetchFailed` event.
@external(javascript, "roblox:event_once", "AssetFetchFailed")
pub fn once_asset_fetch_failed(
  self: Instance(ContentProvider),
  notify: fn(ContentId) -> Nil,
) -> Connection

/// Yields until `ContentProvider.AssetFetchFailed` fires.
@external(javascript, "roblox:event_wait", "AssetFetchFailed")
pub fn wait_asset_fetch_failed(
  self: Instance(ContentProvider),
  yield: Yield,
) -> ContentId

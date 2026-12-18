import gleam/option.{type Option}
import roblox/enums/http_content_type
import roblox/enums/web_stream_client_type
import roblox/types.{
  type Array, type ClassToken, type HttpService, type Instance, type Secret,
  type Variant, type WebStreamClient, type Yield,
}

/// Class token for narrowing values to `HttpService`.
pub fn class() -> ClassToken(Instance(HttpService)) {
  types.class_token("HttpService")
}

/// Returns the `HttpService` singleton service.
@external(javascript, "roblox:service", "HttpService")
pub fn service() -> Instance(HttpService)

/// Reads the `HttpEnabled` property of `HttpService`.
@external(javascript, "roblox:get", "HttpEnabled")
pub fn http_enabled(self: Instance(HttpService)) -> Bool

/// Calls `HttpService:CreateWebStreamClient`.
@external(javascript, "roblox:method_option", "CreateWebStreamClient")
pub fn create_web_stream_client(
  self: Instance(HttpService),
  stream_client_type stream_client_type: web_stream_client_type.WebStreamClientType,
  request_options request_options: Variant,
) -> Option(WebStreamClient)

/// Calls `HttpService:GenerateGUID`.
@external(javascript, "roblox:method", "GenerateGUID")
pub fn generate_guid(
  self: Instance(HttpService),
  wrap_in_curly_braces wrap_in_curly_braces: Bool,
) -> String

/// Calls `HttpService:GetSecret`.
@external(javascript, "roblox:method", "GetSecret")
pub fn get_secret(self: Instance(HttpService), key key: String) -> Secret

/// Calls `HttpService:JSONDecode`.
@external(javascript, "roblox:method", "JSONDecode")
pub fn json_decode(self: Instance(HttpService), input input: String) -> Variant

/// Calls `HttpService:JSONEncode`.
@external(javascript, "roblox:method", "JSONEncode")
pub fn json_encode(self: Instance(HttpService), input input: Variant) -> String

/// Calls `HttpService:UrlEncode`.
@external(javascript, "roblox:method", "UrlEncode")
pub fn url_encode(self: Instance(HttpService), input input: String) -> String

/// Calls `HttpService:GetAsync`.
@external(javascript, "roblox:yield_method", "GetAsync")
pub fn get_async(
  self: Instance(HttpService),
  url url: Variant,
  nocache nocache: Bool,
  headers headers: Variant,
  yield yield: Yield,
) -> String

/// Calls `HttpService:PostAsync`.
@external(javascript, "roblox:yield_method", "PostAsync")
pub fn post_async(
  self: Instance(HttpService),
  url url: Variant,
  data data: String,
  content_type content_type: http_content_type.HttpContentType,
  compress compress: Bool,
  headers headers: Variant,
  yield yield: Yield,
) -> String

/// Calls `HttpService:RequestAccessTokenScopesAsync`.
@external(javascript, "roblox:yield_method", "RequestAccessTokenScopesAsync")
pub fn request_access_token_scopes_async(
  self: Instance(HttpService),
  required_scopes required_scopes: Array(Variant),
  yield yield: Yield,
) -> Secret

/// Calls `HttpService:RequestAsync`.
@external(javascript, "roblox:yield_method", "RequestAsync")
pub fn request_async(
  self: Instance(HttpService),
  request_options request_options: Variant,
  yield yield: Yield,
) -> Variant

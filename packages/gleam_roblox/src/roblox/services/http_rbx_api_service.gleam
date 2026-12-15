import roblox/enums/http_content_type
import roblox/enums/http_request_type
import roblox/enums/throttling_priority
import roblox/types.{
  type ClassToken, type HttpRbxApiService, type Instance, type Variant,
  type Yield,
}

/// Class token for narrowing values to `HttpRbxApiService`.
pub fn class() -> ClassToken(Instance(HttpRbxApiService)) {
  types.class_token("HttpRbxApiService")
}

/// Returns the `HttpRbxApiService` singleton service.
@external(javascript, "roblox:service", "HttpRbxApiService")
pub fn service() -> Instance(HttpRbxApiService)

/// Calls `HttpRbxApiService:RequestLimitedAsync`.
@external(javascript, "roblox:yield_method", "RequestLimitedAsync")
pub fn request_limited_async(
  self: Instance(HttpRbxApiService),
  request_options request_options: Variant,
  priority priority: throttling_priority.ThrottlingPriority,
  content_type content_type: http_content_type.HttpContentType,
  http_request_type http_request_type: http_request_type.HttpRequestType,
  yield yield: Yield,
) -> String

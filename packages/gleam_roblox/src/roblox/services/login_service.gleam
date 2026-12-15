import roblox/types.{type ClassToken, type Instance, type LoginService}

/// Class token for narrowing values to `LoginService`.
pub fn class() -> ClassToken(Instance(LoginService)) {
  types.class_token("LoginService")
}

/// Returns the `LoginService` singleton service.
@external(javascript, "roblox:service", "LoginService")
pub fn service() -> Instance(LoginService)

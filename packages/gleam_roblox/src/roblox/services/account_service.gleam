import roblox/types.{type AccountService, type ClassToken, type Instance}

/// Class token for narrowing values to `AccountService`.
pub fn class() -> ClassToken(Instance(AccountService)) {
  types.class_token("AccountService")
}

/// Returns the `AccountService` singleton service.
@external(javascript, "roblox:service", "AccountService")
pub fn service() -> Instance(AccountService)

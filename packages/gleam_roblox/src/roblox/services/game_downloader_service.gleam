import roblox/types.{type ClassToken, type GameDownloaderService, type Instance}

/// Class token for narrowing values to `GameDownloaderService`.
pub fn class() -> ClassToken(Instance(GameDownloaderService)) {
  types.class_token("GameDownloaderService")
}

/// Returns the `GameDownloaderService` singleton service.
@external(javascript, "roblox:service", "GameDownloaderService")
pub fn service() -> Instance(GameDownloaderService)

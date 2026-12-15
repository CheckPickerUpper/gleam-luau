import roblox/enums/audio_sort_type
import roblox/enums/audio_sub_type
import roblox/types.{type AudioSearchParams, type ClassToken, type Instance}

/// Class token for narrowing values to `AudioSearchParams`.
pub fn class() -> ClassToken(Instance(AudioSearchParams)) {
  types.class_token("AudioSearchParams")
}

/// Creates a new `AudioSearchParams` instance.
@external(javascript, "roblox:new", "AudioSearchParams")
pub fn new() -> Instance(AudioSearchParams)

/// Reads the `Album` property of `AudioSearchParams`.
@external(javascript, "roblox:get", "Album")
pub fn album(self: Instance(AudioSearchParams)) -> String

/// Sets the `Album` property of `AudioSearchParams`.
@external(javascript, "roblox:set", "Album")
pub fn set_album(self: Instance(AudioSearchParams), value value: String) -> Nil

/// Reads the `Artist` property of `AudioSearchParams`.
@external(javascript, "roblox:get", "Artist")
pub fn artist(self: Instance(AudioSearchParams)) -> String

/// Sets the `Artist` property of `AudioSearchParams`.
@external(javascript, "roblox:set", "Artist")
pub fn set_artist(self: Instance(AudioSearchParams), value value: String) -> Nil

/// Reads the `AudioSubType` property of `AudioSearchParams`.
@external(javascript, "roblox:get", "AudioSubType")
pub fn audio_sub_type(
  self: Instance(AudioSearchParams),
) -> audio_sub_type.AudioSubType

/// Sets the `AudioSubType` property of `AudioSearchParams`.
@external(javascript, "roblox:set", "AudioSubType")
pub fn set_audio_sub_type(
  self: Instance(AudioSearchParams),
  value value: audio_sub_type.AudioSubType,
) -> Nil

/// Reads the `MaxDuration` property of `AudioSearchParams`.
@external(javascript, "roblox:get", "MaxDuration")
pub fn max_duration(self: Instance(AudioSearchParams)) -> Int

/// Sets the `MaxDuration` property of `AudioSearchParams`.
@external(javascript, "roblox:set", "MaxDuration")
pub fn set_max_duration(
  self: Instance(AudioSearchParams),
  value value: Int,
) -> Nil

/// Reads the `MaxPageSize` property of `AudioSearchParams`.
@external(javascript, "roblox:get", "MaxPageSize")
pub fn max_page_size(self: Instance(AudioSearchParams)) -> Int

/// Sets the `MaxPageSize` property of `AudioSearchParams`.
@external(javascript, "roblox:set", "MaxPageSize")
pub fn set_max_page_size(
  self: Instance(AudioSearchParams),
  value value: Int,
) -> Nil

/// Reads the `MinDuration` property of `AudioSearchParams`.
@external(javascript, "roblox:get", "MinDuration")
pub fn min_duration(self: Instance(AudioSearchParams)) -> Int

/// Sets the `MinDuration` property of `AudioSearchParams`.
@external(javascript, "roblox:set", "MinDuration")
pub fn set_min_duration(
  self: Instance(AudioSearchParams),
  value value: Int,
) -> Nil

/// Reads the `SearchKeyword` property of `AudioSearchParams`.
@external(javascript, "roblox:get", "SearchKeyword")
pub fn search_keyword(self: Instance(AudioSearchParams)) -> String

/// Sets the `SearchKeyword` property of `AudioSearchParams`.
@external(javascript, "roblox:set", "SearchKeyword")
pub fn set_search_keyword(
  self: Instance(AudioSearchParams),
  value value: String,
) -> Nil

/// Reads the `SortType` property of `AudioSearchParams`.
@external(javascript, "roblox:get", "SortType")
pub fn sort_type(
  self: Instance(AudioSearchParams),
) -> audio_sort_type.AudioSortType

/// Sets the `SortType` property of `AudioSearchParams`.
@external(javascript, "roblox:set", "SortType")
pub fn set_sort_type(
  self: Instance(AudioSearchParams),
  value value: audio_sort_type.AudioSortType,
) -> Nil

/// Reads the `Tag` property of `AudioSearchParams`.
@external(javascript, "roblox:get", "Tag")
pub fn tag(self: Instance(AudioSearchParams)) -> String

/// Sets the `Tag` property of `AudioSearchParams`.
@external(javascript, "roblox:set", "Tag")
pub fn set_tag(self: Instance(AudioSearchParams), value value: String) -> Nil

/// Reads the `Title` property of `AudioSearchParams`.
@external(javascript, "roblox:get", "Title")
pub fn title(self: Instance(AudioSearchParams)) -> String

/// Sets the `Title` property of `AudioSearchParams`.
@external(javascript, "roblox:set", "Title")
pub fn set_title(self: Instance(AudioSearchParams), value value: String) -> Nil

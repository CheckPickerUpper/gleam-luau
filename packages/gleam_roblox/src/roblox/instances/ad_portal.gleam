import roblox/enums/ad_unit_status
import roblox/types.{type AdPortal, type ClassToken, type Instance}

/// Class token for narrowing values to `AdPortal`.
pub fn class() -> ClassToken(Instance(AdPortal)) {
  types.class_token("AdPortal")
}

/// Creates a new `AdPortal` instance.
@external(javascript, "roblox:new", "AdPortal")
pub fn new() -> Instance(AdPortal)

/// Reads the `Status` property of `AdPortal`.
@external(javascript, "roblox:get", "Status")
pub fn status(self: Instance(AdPortal)) -> ad_unit_status.AdUnitStatus

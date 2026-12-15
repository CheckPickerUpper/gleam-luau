import gleam/option.{None, Some}
import rbxts_interop.{Cooldown, Offline, Ready}

/// Verifies the exported banner constant.
pub fn default_banner_test() -> Nil {
  assert rbxts_interop.default_banner == "Gleam+TS"
}

/// Verifies `make_status` selects Ready, Cooldown, and Offline by score sign.
pub fn make_status_test() -> Nil {
  let expected_cooldown = Cooldown(seconds: 2.5, label: "recovering")
  assert rbxts_interop.make_status(42) == Ready(score: 42)
  assert rbxts_interop.make_status(0) == expected_cooldown
  assert rbxts_interop.make_status(-5) == Offline
}

/// Verifies `describe_status` formats each `PlayerStatus` variant.
pub fn describe_status_test() -> Nil {
  let cooldown = Cooldown(seconds: 2.5, label: "recovering")
  assert rbxts_interop.describe_status(Ready(score: 42)) == "ready:42"
  assert rbxts_interop.describe_status(cooldown) == "cooldown:recovering:2.5"
  assert rbxts_interop.describe_status(Offline) == "offline"
}

/// Verifies `maybe_bonus` doubles qualifying scores and returns `None` below 100.
pub fn maybe_bonus_test() -> Nil {
  assert rbxts_interop.maybe_bonus(150) == Some(300)
  assert rbxts_interop.maybe_bonus(100) == Some(200)
  assert rbxts_interop.maybe_bonus(10) == None
}

/// Verifies `validate_name` accepts non-empty names and rejects empty strings.
pub fn validate_name_test() -> Nil {
  assert rbxts_interop.validate_name("Builder") == Ok("Builder")
  assert rbxts_interop.validate_name("") == Error("empty")
}

/// Verifies `make_scores` and `sum_scores`.
pub fn sum_scores_test() -> Nil {
  let scores = rbxts_interop.make_scores()
  assert scores == [10, 20, 30]
  assert rbxts_interop.sum_scores(scores) == 60
  assert rbxts_interop.sum_scores([]) == 0
}

/// Verifies `stats_pair` returns the expected name/score tuple.
pub fn stats_pair_test() -> Nil {
  assert rbxts_interop.stats_pair("Builder", 99) == #("Builder", 99)
}

/// Verifies `encode_packet` and `decode_packet` round-trip 24-bit packets and reject malformed ones.
pub fn encode_and_decode_packet_test() -> Nil {
  let packet = rbxts_interop.encode_packet(id: 513, level: 7)
  assert packet == <<513:16-big, 7:8>>
  assert rbxts_interop.decode_packet(packet) == Ok(#(513, 7))
  assert rbxts_interop.decode_packet(<<1:8>>) == Error(Nil)
}

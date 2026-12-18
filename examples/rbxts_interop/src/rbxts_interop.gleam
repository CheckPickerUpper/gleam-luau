import gleam/dict
import gleam/float
import gleam/int
import gleam/list
import gleam/option.{type Option, None, Some}
import gleam/order
import roblox/data_types/cframe
import roblox/data_types/color3
import roblox/data_types/udim
import roblox/data_types/udim2
import roblox/data_types/vector2
import roblox/data_types/vector3
import roblox/instances/base_part
import roblox/types.{
  type BasePart, type Color3, type Instance, type PVInstance, type Part,
  type UDim, type UDim2, type Vector2, type Vector3,
}

/// Default banner displayed by the interop proof.
pub const default_banner: String = "Gleam+TS"

/// Readiness status for a player across interop boundaries.
pub type PlayerStatus {
  Ready(score: Int)
  Cooldown(seconds: Float, label: String)
  Offline
}

/// Builds a `PlayerStatus` from a numeric score.
pub fn make_status(score: Int) -> PlayerStatus {
  case int.compare(score, with: 0) {
    order.Gt -> Ready(score:)
    order.Eq -> Cooldown(seconds: 2.5, label: "recovering")
    order.Lt -> Offline
  }
}

/// Renders a human-readable summary of a `PlayerStatus`.
pub fn describe_status(status: PlayerStatus) -> String {
  case status {
    Ready(score:) -> "ready:" <> int.to_string(score)
    Cooldown(seconds:, label:) ->
      "cooldown:" <> label <> ":" <> float.to_string(seconds)
    Offline -> "offline"
  }
}

/// Returns a doubled bonus when `score` is at least 100.
pub fn maybe_bonus(score: Int) -> Option(Int) {
  case score >= 100 {
    True -> Some(score * 2)
    False -> None
  }
}

/// Validates that a player name is non-empty.
pub fn validate_name(name: String) -> Result(String, String) {
  case name {
    "" -> Error("empty")
    valid -> Ok(valid)
  }
}

/// Renders a human-readable summary of an `Option(Int)`.
pub fn describe_option(value: Option(Int)) -> String {
  case value {
    Some(amount) -> "some:" <> int.to_string(amount)
    None -> "none"
  }
}

/// Renders a human-readable summary of a `Result(String, String)`.
pub fn describe_result(value: Result(String, String)) -> String {
  case value {
    Ok(name) -> "ok:" <> name
    Error(reason) -> "error:" <> reason
  }
}

/// Checks structural equality between two `PlayerStatus` values.
pub fn status_equals(
  left left: PlayerStatus,
  right right: PlayerStatus,
) -> Bool {
  left == right
}

/// Checks structural equality between two `Option(Int)` values.
pub fn option_equals(left left: Option(Int), right right: Option(Int)) -> Bool {
  left == right
}

/// Checks structural equality between two `Result(String, String)` values.
pub fn result_equals(
  left left: Result(String, String),
  right right: Result(String, String),
) -> Bool {
  left == right
}

/// Looks up a rank for `status` in a `Dict` keyed by Gleam-constructed `PlayerStatus` values.
pub fn lookup_status_rank(status: PlayerStatus) -> Result(Int, Nil) {
  [
    #(Ready(score: 42), 1),
    #(Cooldown(seconds: 2.5, label: "recovering"), 2),
    #(Offline, 3),
  ]
  |> dict.from_list
  |> dict.get(status)
}

/// Looks up a label for `value` in a `Dict` keyed by Gleam-constructed `Option(Int)` values.
pub fn lookup_option_label(value: Option(Int)) -> Result(String, Nil) {
  [#(Some(300), "bonus"), #(None, "empty")]
  |> dict.from_list
  |> dict.get(value)
}

/// Looks up a code for `value` in a `Dict` keyed by Gleam-constructed `Result(String, String)` values.
pub fn lookup_result_code(value: Result(String, String)) -> Result(Int, Nil) {
  [#(Ok("Builder"), 200), #(Error("empty"), 400)]
  |> dict.from_list
  |> dict.get(value)
}

/// Returns a sample list of scores for list-interop verification.
pub fn make_scores() -> List(Int) {
  [10, 20, 30]
}

/// Sums all integers in `scores` using `list.fold`.
pub fn sum_scores(scores: List(Int)) -> Int {
  list.fold(over: scores, from: 0, with: fn(total, score) { total + score })
}

/// Pairs a player's name with their numeric score.
pub fn stats_pair(name: String, score: Int) -> #(String, Int) {
  #(name, score)
}

/// Encodes a 16-bit big-endian id and 8-bit level into a 3-byte `BitArray`.
pub fn encode_packet(id id: Int, level level: Int) -> BitArray {
  <<id:16-big, level:8>>
}

/// Decodes a 3-byte big-endian packet into `#(id, level)`.
pub fn decode_packet(packet: BitArray) -> Result(#(Int, Int), Nil) {
  case packet {
    <<id:16-big, level:8>> -> Ok(#(id, level))
    _ -> Error(Nil)
  }
}

/// Exercises Roblox `Vector3`, `Vector2`, and `UDim` math operators and constructors.
pub fn compute_math_proof(
  origin origin: Vector3,
  offset offset: Vector3,
) -> #(Vector3, Vector3, Float, Vector2, UDim) {
  let summed = vector3.add(left: origin, right: offset)
  let scaled = vector3.scale(summed, by: 2.0)
  let negated = vector3.negate(offset)
  let dot_value = vector3.dot(left: origin, right: offset)
  let vec2_a = vector2.new(x: 3.0, y: 4.0)
  let vec2_b = vector2.new(x: 1.0, y: 2.0)
  let vec2_sum = vector2.add(left: vec2_a, right: vec2_b)
  let vec2_scaled = vector2.scale(vec2_sum, by: 0.5)
  let udim_a = udim.new(scale: 0.25, offset: 12)
  let udim_b = udim.new(scale: 0.5, offset: 8)
  let udim_sum = udim.add(left: udim_a, right: udim_b)
  #(scaled, negated, dot_value, vec2_scaled, udim_sum)
}

/// Repositions and tints a Roblox `Part`, returning its world position, color, hex string, and HUD size.
pub fn move_and_tint_part(
  target: Instance(PVInstance(BasePart(Part(sub)))),
  offset: Vector3,
  yaw_radians: Float,
) -> #(Vector3, Color3, String, UDim2) {
  let translated = cframe.at(offset)
  let rotated = cframe.from_euler_angles_xyz(rx: 0.0, ry: yaw_radians, rz: 0.0)
  let composed = cframe.mul(left: translated, right: rotated)
  let #(rx, ry, rz) = cframe.to_euler_angles_xyz(composed)
  let roundtrip_rot = cframe.from_euler_angles_xyz(rx:, ry:, rz:)
  let final_cf = cframe.mul(left: translated, right: roundtrip_rot)
  base_part.set_cframe(target, value: final_cf)

  let forward = cframe.look_vector(final_cf)
  let local_ahead = vector3.new(x: 0.0, y: 0.0, z: -1.0)
  let world_ahead = cframe.transform_point(final_cf, local_ahead)
  let world_position = vector3.sub(left: world_ahead, right: forward)

  let start_color = color3.from_rgb(red: 0, green: 100, blue: 200)
  let end_color = color3.from_rgb(red: 200, green: 200, blue: 100)
  let blended = color3.lerp(from: start_color, to: end_color, alpha: 0.5)
  base_part.set_color(target, value: blended)
  let hex = color3.to_hex(blended)

  let base_hud = udim2.from_offset(x: 120, y: 40)
  let pad_hud = udim2.from_offset(x: 24, y: 12)
  let total_hud = udim2.add(left: base_hud, right: pad_hud)

  #(world_position, blended, hex, total_hud)
}

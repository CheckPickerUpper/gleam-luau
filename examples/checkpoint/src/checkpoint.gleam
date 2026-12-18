import gleam/list
import gleam/option.{type Option, None, Some}
import roblox/array
import roblox/connection
import roblox/data_types/cframe
import roblox/data_types/vector3
import roblox/instances/base_part
import roblox/instances/humanoid
import roblox/instances/instance
import roblox/instances/model
import roblox/instances/part
import roblox/instances/player
import roblox/instances/spawn_location
import roblox/services/players
import roblox/services/workspace
import roblox/types.{
  type BasePart, type CFrame, type Connection, type Exact, type Instance,
  type Model, type PVInstance, type Part, type Player, type Players,
  type SpawnLocation, type Unknown, type Vector3, type Workspace, type WorldRoot,
}

const sample_name = "Checkpoint"

const sample_position = #(5.25, 0.75, -2.5)

const sample_size = #(4.5, 1.5, 4.5)

/// The name, position, and dimensions of a checkpoint platform.
pub type Checkpoint {
  Checkpoint(name: String, position: Vector3, size: Vector3)
}

/// A placed checkpoint Part and its active touch connection.
pub type InstalledCheckpoint {
  InstalledCheckpoint(
    platform: Instance(PVInstance(BasePart(Part(Exact)))),
    listener: Connection,
  )
}

/// Places a checkpoint in Workspace and reports which BasePart touched it.
pub fn install(
  checkpoint: Checkpoint,
  reached: fn(Instance(PVInstance(BasePart(Unknown))), String) -> Nil,
) -> InstalledCheckpoint {
  let Checkpoint(name:, position:, size:) = checkpoint
  let platform = part.new()
  configure_platform(platform, name, size)
  base_part.set_cframe(platform, value: cframe.at(position))
  let listener = base_part.on_touched(platform, reached(_, name))
  instance.set_parent(platform, value: Some(workspace.current()))
  InstalledCheckpoint(platform:, listener:)
}

/// Places the sample checkpoint in Workspace and reports touches.
pub fn install_sample(
  reached: fn(Instance(PVInstance(BasePart(Unknown))), String) -> Nil,
) -> InstalledCheckpoint {
  let #(x, y, z) = sample_position
  let #(width, height, depth) = sample_size
  let checkpoint =
    Checkpoint(
      name: sample_name,
      position: vector3.new(x:, y:, z:),
      size: vector3.new(x: width, y: height, z: depth),
    )
  install(checkpoint, reached)
}

/// Returns the placed checkpoint Part.
pub fn platform(
  checkpoint: InstalledCheckpoint,
) -> Instance(PVInstance(BasePart(Part(Exact)))) {
  checkpoint.platform
}

/// Stops listening for touches on the installed checkpoint.
pub fn stop_listening(checkpoint: InstalledCheckpoint) -> Nil {
  connection.disconnect(checkpoint.listener)
}

/// The name, position and orientation, and dimensions of a spawn pad.
pub type CheckpointPad {
  CheckpointPad(name: String, pose: CFrame, size: Vector3)
}

/// The subscriptions owned by a running checkpoint course.
pub opaque type CheckpointRun {
  CheckpointRun(player_added: Connection, touches: List(Connection))
}

/// Places the home and progress pads on the server and starts tracking touches.
pub fn start(
  home home: CheckpointPad,
  progress progress: List(CheckpointPad),
) -> CheckpointRun {
  let world = workspace.current()
  let players_service = players.service()
  let home_spawn = make_spawn_pad(home)
  instance.set_parent(home_spawn, value: Some(world))
  let player_added =
    on_current_and_joining_players(
      players_service,
      set_default_respawn_location(_, home_spawn),
    )
  let touches =
    list.fold(progress, from: [], with: fn(touches, pad) {
      let touch = place_progress_pad(world, players_service, pad)
      [touch, ..touches]
    })
  CheckpointRun(player_added:, touches:)
}

/// Starts a course with a home pad and two reachable checkpoints.
pub fn start_sample() -> CheckpointRun {
  let size = vector3.new(x: 8.0, y: 1.0, z: 8.0)
  let home = sample_pad("CheckpointHome", 0.0, size)
  let progress = [
    sample_pad("CheckpointOne", 10.0, size),
    sample_pad("CheckpointTwo", 20.0, size),
  ]
  start(home:, progress:)
}

/// Disconnects player and touch subscriptions while keeping the pads in Workspace.
pub fn stop(run: CheckpointRun) -> Nil {
  connection.disconnect(run.player_added)
  list.each(run.touches, connection.disconnect)
}

fn on_current_and_joining_players(
  players_service: Instance(Players),
  visit: fn(Instance(Player)) -> Nil,
) -> Connection {
  players_service
  |> players.get_players
  |> array.fold(from: Nil, with: fn(_, entry) {
    case instance.narrow(entry, to: player.class()) {
      Some(existing_player) -> visit(existing_player)
      None -> Nil
    }
  })
  players.on_player_added(players_service, visit)
}

fn set_default_respawn_location(
  target_player: Instance(Player),
  home_spawn: Instance(PVInstance(BasePart(Part(SpawnLocation)))),
) -> Nil {
  case player.respawn_location(target_player) {
    Some(_) -> Nil
    None -> player.set_respawn_location(target_player, value: Some(home_spawn))
  }
}

fn find_touching_live_character(
  players_service: Instance(Players),
  touching_part: Instance(PVInstance(BasePart(Unknown))),
) -> Option(#(Instance(Player), Instance(PVInstance(Model(Unknown))))) {
  use character <- option.then(instance.find_first_ancestor_which_is_a(
    touching_part,
    class: model.class(),
  ))
  use touching_player <- option.then(players.get_player_from_character(
    players_service,
    character:,
  ))
  use character_humanoid <- option.then(instance.find_first_child_which_is_a(
    character,
    class: humanoid.class(),
    recursive: False,
  ))
  case humanoid.health(character_humanoid) >. 0.0 {
    True -> Some(#(touching_player, character))
    False -> None
  }
}

fn with_touching_live_character(
  players_service: Instance(Players),
  touching_part: Instance(PVInstance(BasePart(Unknown))),
  visit: fn(Instance(Player), Instance(PVInstance(Model(Unknown)))) -> Nil,
) -> Nil {
  case find_touching_live_character(players_service, touching_part) {
    Some(#(touching_player, character)) -> visit(touching_player, character)
    None -> Nil
  }
}

fn place_progress_pad(
  world: Instance(PVInstance(Model(WorldRoot(Workspace)))),
  players_service: Instance(Players),
  pad: CheckpointPad,
) -> Connection {
  let spawn = make_spawn_pad(pad)
  let select_spawn = fn(touching_player, _character) {
    player.set_respawn_location(touching_player, value: Some(spawn))
  }
  let visit_touching_player = with_touching_live_character(
    players_service,
    _,
    select_spawn,
  )
  let touch = base_part.on_touched(spawn, visit_touching_player)
  instance.set_parent(spawn, value: Some(world))
  touch
}

fn make_spawn_pad(
  pad: CheckpointPad,
) -> Instance(PVInstance(BasePart(Part(SpawnLocation)))) {
  let CheckpointPad(name:, pose:, size:) = pad
  let spawn = spawn_location.new()
  configure_platform(spawn, name, size)
  base_part.set_cframe(spawn, value: pose)
  spawn_location.set_enabled(spawn, value: True)
  spawn_location.set_neutral(spawn, value: True)
  spawn_location.set_allow_team_change_on_touch(spawn, value: False)
  spawn
}

fn configure_platform(
  platform: Instance(PVInstance(BasePart(sub))),
  name: String,
  size: Vector3,
) -> Nil {
  instance.set_name(platform, value: name)
  base_part.set_size(platform, value: size)
  base_part.set_anchored(platform, value: True)
}

fn sample_pad(name: String, x: Float, size: Vector3) -> CheckpointPad {
  CheckpointPad(name:, pose: cframe.new(x:, y: 0.5, z: 0.0), size:)
}

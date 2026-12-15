import gleam/dict.{type Dict}
import gleam/option.{type Option, None, Some}
import roblox/connection
import roblox/data_types/color3
import roblox/data_types/vector3
import roblox/enums/material
import roblox/enums/part_type
import roblox/instances/base_part
import roblox/instances/folder
import roblox/instances/instance
import roblox/instances/mesh_part
import roblox/instances/part
import roblox/instances/spawn_location
import roblox/store
import roblox/task
import roblox/types.{
  type BasePart, type Folder, type Instance, type PVInstance, type Part,
  type Unknown, type Yield,
}

/// Proves Part, SpawnLocation, and MeshPart share BasePart operations and Part/SpawnLocation share Part operations.
pub fn run_phantom_inheritance_proof(
  container: Instance(Folder(sub)),
) -> #(String, String, String) {
  let block = part.new()
  let spawn = spawn_location.new()
  let mesh = mesh_part.new()

  let part_name = configure_surface(block, "ProofPart", container)
  let spawn_name = configure_surface(spawn, "ProofSpawn", container)
  let mesh_name = configure_surface(mesh, "ProofMesh", container)

  set_block_shape(block)
  set_block_shape(spawn)

  #(part_name, spawn_name, mesh_name)
}

/// Proves runtime IsA narrowing accepts Part and SpawnLocation as Part and rejects Folder.
pub fn run_narrowing_proof(
  container: Instance(Folder(sub)),
) -> #(String, String, String) {
  let found_part =
    describe_child_part(
      container,
      named: "FoundPart",
      found_prefix: "part:",
      missing_label: "missing_part",
    )
  let found_spawn =
    describe_child_part(
      container,
      named: "FoundSpawn",
      found_prefix: "spawn_as_part:",
      missing_label: "missing_spawn",
    )
  let rejected_folder =
    describe_child_part(
      container,
      named: "SubFolder",
      found_prefix: "unexpected_part:",
      missing_label: "rejected_folder",
    )
  #(found_part, found_spawn, rejected_folder)
}

/// Proves Store(Dict(String, Int)), ChildAdded event reduction, and Connection disconnect lifecycle.
pub fn run_store_and_events_proof(
  container: Instance(Folder(sub)),
  yield: Yield,
) -> #(Int, Int, Bool) {
  let counts = store.new(dict.new())
  let listener =
    store.connect(
      counts,
      to: instance.on_child_added(container, _),
      with: count_child_class,
    )

  let first_part = part.new()
  instance.set_parent(first_part, value: Some(container))

  let second_part = part.new()
  instance.set_parent(second_part, value: Some(container))

  let sub_folder = folder.new()
  instance.set_parent(sub_folder, value: Some(container))

  let _ = task.wait_frame(yield)
  connection.disconnect(listener)
  let still_connected = connection.is_connected(listener)

  let ignored_part = part.new()
  instance.set_parent(ignored_part, value: Some(container))

  let _ = task.wait_frame(yield)
  let final_counts = store.get(counts)
  let part_count = read_class_count(final_counts, "Part")
  let folder_count = read_class_count(final_counts, "Folder")
  #(part_count, folder_count, still_connected)
}

/// Proves Yield capability gating with task.spawn, task.delay, task.wait, and instance.wait_for_child_as.
pub fn run_yielding_proof(
  container: Instance(Folder(sub)),
  on_complete: fn(String) -> Nil,
) -> Nil {
  let _waiter =
    task.spawn(fn(yield) {
      let awaited =
        instance.wait_for_child_as(
          container,
          named: "DelayedPad",
          class: part.class(),
          yield:,
        )
      let elapsed = task.wait(yield, seconds: 0.05)
      case awaited, elapsed >=. 0.0 {
        Some(pad), True -> on_complete("waited:" <> instance.name(pad))
        Some(pad), False ->
          on_complete("unexpected_negative_elapsed:" <> instance.name(pad))
        None, True -> on_complete("missing_delayed_pad")
        None, False -> on_complete("missing_delayed_pad_and_negative_elapsed")
      }
    })
  let _creator =
    task.delay(0.05, fn(_yield) {
      let pad = part.new()
      instance.set_name(pad, value: "DelayedPad")
      instance.set_parent(pad, value: Some(container))
    })
  Nil
}

fn configure_surface(
  surface: Instance(PVInstance(BasePart(sub))),
  name: String,
  container: Instance(Folder(folder_sub)),
) -> String {
  instance.set_name(surface, value: name)
  base_part.set_anchored(surface, value: True)
  base_part.set_size(surface, value: vector3.new(x: 4.0, y: 1.0, z: 4.0))
  base_part.set_material(surface, value: material.neon())
  base_part.set_color(
    surface,
    value: color3.from_rgb(red: 255, green: 120, blue: 40),
  )
  instance.set_parent(surface, value: Some(container))
  instance.name(surface)
}

fn set_block_shape(target: Instance(PVInstance(BasePart(Part(sub))))) -> Nil {
  part.set_shape(target, value: part_type.block())
}

fn describe_child_part(
  container: Instance(Folder(sub)),
  named child_name: String,
  found_prefix found_prefix: String,
  missing_label missing_label: String,
) -> String {
  case
    instance.find_first_child_as(
      container,
      named: child_name,
      class: part.class(),
    )
  {
    Some(matched) -> found_prefix <> instance.name(matched)
    None -> missing_label
  }
}

fn count_child_class(
  counts: Dict(String, Int),
  child: Instance(Unknown),
) -> Dict(String, Int) {
  let class_name = instance.class_name(child)
  dict.upsert(in: counts, update: class_name, with: increment_count)
}

fn increment_count(existing: Option(Int)) -> Int {
  case existing {
    Some(count) -> count + 1
    None -> 1
  }
}

fn read_class_count(counts: Dict(String, Int), class_name: String) -> Int {
  case dict.get(counts, class_name) {
    Ok(count) -> count
    Error(Nil) -> 0
  }
}

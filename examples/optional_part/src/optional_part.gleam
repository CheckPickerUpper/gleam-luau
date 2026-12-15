import gleam/option.{None, Some}
import roblox/instances/instance
import roblox/instances/part
import roblox/types.{type Instance}

/// Renames the named child Part and reports whether it was found.
pub fn rename_child(
  parent: Instance(sub),
  named current_name: String,
  to replacement: String,
) -> String {
  case
    instance.find_first_child_as(
      parent,
      named: current_name,
      class: part.class(),
    )
  {
    Some(found) -> {
      instance.set_name(found, value: replacement)
      "Renamed " <> replacement
    }
    None -> "No Part named " <> current_name
  }
}

import roblox/connection
import roblox/instances/instance
import roblox/instances/part
import roblox/types.{
  type BasePart, type Connection, type Exact, type Instance, type PVInstance,
  type Part,
}

/// Creates the Part that the name listener will watch.
pub fn create_part() -> Instance(PVInstance(BasePart(Part(Exact)))) {
  part.new()
}

/// Reports each name change and returns the connection for the caller to own.
pub fn watch_and_rename(
  target: Instance(sub),
  name: String,
  report: fn(String) -> Nil,
) -> Connection {
  let listener =
    instance.on_name_changed(target, fn(current_name) {
      report("Part renamed to " <> current_name)
    })
  instance.set_name(target, value: name)
  listener
}

/// Stops reporting name changes.
pub fn stop_watching(listener: Connection) -> Nil {
  connection.disconnect(listener)
}

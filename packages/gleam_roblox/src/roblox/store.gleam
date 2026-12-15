import roblox/types.{type Connection}

type Cell(state)

@external(javascript, "roblox:cell_new", "new")
fn cell_new(initial: state) -> Cell(state)

@external(javascript, "roblox:cell_get", "get")
fn cell_get(cell: Cell(state)) -> state

@external(javascript, "roblox:cell_set", "set")
fn cell_set(cell: Cell(state), value: state) -> Nil

/// Mutable single-owner state container for wiring pure Gleam reducers to Roblox events.
pub opaque type Store(state) {
  Store(cell: Cell(state))
}

/// Creates a store initialized with `initial`.
pub fn new(initial: state) -> Store(state) {
  let cell = cell_new(initial)
  Store(cell:)
}

/// Reads the current state snapshot from the store.
pub fn get(store: Store(state)) -> state {
  cell_get(store.cell)
}

/// Applies `transition` to the current state, commits it synchronously, and returns it.
pub fn update(
  store: Store(state),
  with transition: fn(state) -> state,
) -> state {
  let current = cell_get(store.cell)
  let next = transition(current)
  cell_set(store.cell, next)
  next
}

/// Applies `step`, commits the next state before returning the produced effect.
pub fn transition(
  store: Store(state),
  with step: fn(state) -> #(state, effect),
) -> effect {
  let current = cell_get(store.cell)
  let #(next, effect) = step(current)
  cell_set(store.cell, next)
  effect
}

/// Subscribes a pure Gleam reducer to a single-argument Roblox event.
pub fn connect(
  store: Store(state),
  to subscribe: fn(fn(event) -> Nil) -> Connection,
  with reducer: fn(state, event) -> state,
) -> Connection {
  subscribe(fn(event) {
    let current = cell_get(store.cell)
    let next = reducer(current, event)
    cell_set(store.cell, next)
  })
}

/// Subscribes a reducer that commits the next state before running its effect.
pub fn connect_with_effect(
  store: Store(state),
  to subscribe: fn(fn(event) -> Nil) -> Connection,
  with reducer: fn(state, event) -> #(state, effect),
  then perform: fn(effect) -> Nil,
) -> Connection {
  subscribe(fn(event) {
    let current = cell_get(store.cell)
    let #(next, effect) = reducer(current, event)
    cell_set(store.cell, next)
    perform(effect)
  })
}

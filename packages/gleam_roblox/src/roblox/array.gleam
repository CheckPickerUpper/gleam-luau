//// Frozen Luau arrays. Roblox returns and accepts an `Array` in place, so a
//// binding such as `instance.get_children` hands back Roblox's own table
//// without copying it into a list.
////
//// Reading an element or the length takes constant time. Every `copy_`
//// function copies the whole array, as in the `glearray` package whose
//// function names this module follows.
////
//// Gleam's `Nil` is Luau `nil`, which a Luau array cannot hold, so this module
//// stores `Nil` as a marker value and reads the marker back as `Nil`.

import gleam/int
import gleam/result
import roblox/types.{type Array}

/// Why an index does not name an element of an array.
pub type IndexOutOfBounds {
  IndexOutOfBounds(index: Int, length: Int)
}

/// An unfrozen copy of an array, changed only inside this module before it is
/// frozen into a new `Array`.
type Draft(element)

/// Returns an empty array.
pub fn new() -> Array(element) {
  from_list([])
}

/// Converts a list to a frozen array.
@external(javascript, "roblox:array_from_list", "from_list")
pub fn from_list(list: List(element)) -> Array(element)

/// Converts an array to a list.
pub fn to_list(array: Array(element)) -> List(element) {
  int.range(from: length(array), to: 0, with: [], run: fn(list, position) {
    [read_position(array, position), ..list]
  })
}

/// Returns the number of elements in the array, in constant time.
@external(javascript, "roblox:call", "rawlen")
pub fn length(of array: Array(element)) -> Int

/// Returns the element at `index`, counting from 0.
pub fn get(
  in array: Array(element),
  at index: Int,
) -> Result(element, IndexOutOfBounds) {
  use position <- result.map(find_element_position(array, index))
  read_position(array, position)
}

/// Returns the element at `index`, counting from 0, or `default` when no
/// element sits there.
pub fn get_or_default(
  in array: Array(element),
  at index: Int,
  or default: element,
) -> element {
  case find_element_position(array, index) {
    Ok(position) -> read_position(array, position)
    Error(IndexOutOfBounds(..)) -> default
  }
}

/// Combines every element, first to last, into one value.
pub fn fold(
  over array: Array(element),
  from initial: accumulator,
  with combine: fn(accumulator, element) -> accumulator,
) -> accumulator {
  int.range(
    from: 1,
    to: length(array) + 1,
    with: initial,
    run: fn(accumulator, position) {
      combine(accumulator, read_position(array, position))
    },
  )
}

/// Returns a copy of the array with the element at `index` replaced by
/// `value`. It never grows the array.
pub fn copy_set(
  in array: Array(element),
  at index: Int,
  value value: element,
) -> Result(Array(element), IndexOutOfBounds) {
  use position <- result.map(find_element_position(array, index))
  array
  |> copy_draft
  |> write_position(position, value)
  |> freeze_draft
}

/// Returns a copy of the array with `value` added after its last element.
pub fn copy_push(
  onto array: Array(element),
  value value: element,
) -> Array(element) {
  let draft = copy_draft(array)
  insert_into_draft(draft, length(array) + 1, value)
  freeze_draft(draft)
}

/// Returns a copy of the array with `value` inserted at `index`, moving the
/// elements from `index` onward one place later. An `index` equal to the
/// length adds `value` at the end.
pub fn copy_insert(
  into array: Array(element),
  at index: Int,
  value value: element,
) -> Result(Array(element), IndexOutOfBounds) {
  use position <- result.map(find_insert_position(array, index))
  let draft = copy_draft(array)
  insert_into_draft(draft, position, value)
  freeze_draft(draft)
}

/// The one-based table position of the element at `index`.
fn find_element_position(
  array: Array(element),
  index: Int,
) -> Result(Int, IndexOutOfBounds) {
  let count = length(array)
  case index >= 0 && index < count {
    True -> Ok(index + 1)
    False -> Error(IndexOutOfBounds(index:, length: count))
  }
}

/// The one-based table position a value inserted at `index` takes.
fn find_insert_position(
  array: Array(element),
  index: Int,
) -> Result(Int, IndexOutOfBounds) {
  let count = length(array)
  case index >= 0 && index <= count {
    True -> Ok(index + 1)
    False -> Error(IndexOutOfBounds(index:, length: count))
  }
}

@external(javascript, "roblox:array_read", "read")
fn read_position(array: Array(element), position: Int) -> element

@external(javascript, "roblox:call:table", "clone")
fn copy_draft(array: Array(element)) -> Draft(element)

@external(javascript, "roblox:array_write", "write")
fn write_position(
  draft: Draft(element),
  position: Int,
  value: element,
) -> Draft(element)

@external(javascript, "roblox:array_insert", "insert")
fn insert_into_draft(
  draft: Draft(element),
  position: Int,
  value: element,
) -> Nil

@external(javascript, "roblox:call:table", "freeze")
fn freeze_draft(draft: Draft(element)) -> Array(element)

pub type Seat(a) {
  Reserved(value: a)
  Held(value: a)
  Available
}

pub fn compare(left: a, with right: a) -> #(Bool, Bool) {
  #(left == right, left != right)
}

pub fn compare_in_guards(left: a, with right: a) -> #(Bool, Bool) {
  let equal = case left {
    value if value == right -> True
    _ -> False
  }
  let unequal = case left {
    value if value != right -> True
    _ -> False
  }
  #(equal, unequal)
}

pub fn tuple(number: Int) -> #(String, Nil, Int) {
  #("seat", Nil, number)
}

pub fn reserved(number: Int) -> Seat(#(String, Nil, Int)) {
  Reserved(value: tuple(number))
}

pub fn held(number: Int) -> Seat(#(String, Nil, Int)) {
  Held(value: tuple(number))
}

pub fn available() -> Seat(#(String, Nil, Int)) {
  Available
}

pub fn list(first first: Int, second second: Int) -> List(Int) {
  [first, second]
}

pub fn list_with_nil() -> List(Nil) {
  [Nil]
}

pub fn empty_list() -> List(a) {
  []
}

pub fn matches_literals(
  tuple: #(String, Nil, Int),
  list: List(Int),
  seat: Seat(#(String, Nil, Int)),
) -> Bool {
  case tuple {
    candidate
      if candidate == #("seat", Nil, 4)
      && list != []
      && list == [1, 2]
      && seat == Reserved(value: #("seat", Nil, 4))
    -> True
    _ -> False
  }
}

pub fn compare_calls(read: fn(Int) -> #(String, Nil, Int)) -> Bool {
  read(1) == read(2)
}

pub fn prepend(count count: Int, with value: a, onto tail: List(a)) -> List(a) {
  case count {
    remaining if remaining <= 0 -> tail
    remaining ->
      prepend(count: remaining - 1, with: value, onto: [value, ..tail])
  }
}

pub fn panic_default() -> Nil {
  panic
}

pub fn todo_default() -> Nil {
  todo
}

pub fn panic_with(message: fn() -> String) -> Nil {
  panic as message()
}

pub fn todo_with(message: fn() -> String) -> Nil {
  todo as message()
}

pub fn echo_value(
  value: fn() -> List(#(String, Nil)),
  message: fn() -> String,
) {
  echo value() as message()
}

pub fn echo_pipeline(value: fn() -> List(Int), message: fn() -> String) {
  value()
  |> echo as message()
  |> echo
}

pub type Wrap {
  Wrap(List(Int), Nil)
  Sparse(Nil, Int)
}

pub fn echo_known() {
  echo Wrap([], Nil)
}

pub fn echo_unknown(value) {
  echo value
}

pub fn sparse() {
  Sparse(Nil, 8)
}

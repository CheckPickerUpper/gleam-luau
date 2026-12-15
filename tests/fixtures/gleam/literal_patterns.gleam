pub fn integer(value: Int) -> String {
  case value {
    -0x2a -> "negative"
    2 | 3 -> "two or three"
    _ -> "other"
  }
}

pub fn fraction(value: Float) -> String {
  case value {
    -1.25 -> "negative"
    1.25 -> "positive"
    _ -> "other"
  }
}

pub fn string(value: String, blocked: Bool) -> String {
  case value {
    "a.*\u{E9}\nexact" if blocked -> "literal"
    "a.*\u{E9}\n" as prefix <> suffix if suffix == "skip" -> prefix
    "a.*\u{E9}\n" as prefix <> suffix | "b:" as prefix <> suffix ->
      prefix <> "|" <> suffix
    _ -> "other"
  }
}

pub fn overlapping(value: String, blocked: Bool) -> String {
  case value {
    "item:deep:" <> _ if blocked -> "deep"
    "item:" <> suffix -> suffix
    _ -> "other"
  }
}

pub fn matching_prefix_only(value: String, enabled: Bool) -> Bool {
  case value {
    "item:" <> _ if enabled -> True
    "item:" <> suffix -> suffix == "label"
    _ -> False
  }
}

pub fn assert_prefix_only(value: String) -> String {
  let assert "item:" <> _ = value
}

pub fn unused_suffix(value: String) -> Bool {
  case value {
    "item:" <> suffix -> True
    _ -> False
  }
}

pub fn assert_unused_suffix(value: String) -> String {
  let assert "item:" <> suffix = value
  value
}

pub fn exact_suffix(value: String, blocked: Bool) -> Bool {
  case value {
    "item:" <> _ if blocked -> False
    "item:label" -> True
    _ -> False
  }
}

type Boxed {
  Boxed(String)
  Empty
}

pub fn escaped_prefix(value: String, blocked: Bool) -> String {
  case Boxed(value) {
    Boxed("é" <> _) if blocked -> "first"
    Boxed("\u{E9}" as prefix <> suffix) -> prefix <> "|" <> suffix
    Boxed(_) | Empty -> "other"
  }
}

pub fn escaped_literal(value: String, blocked: Bool) -> String {
  case #(value) {
    #("é") if blocked -> "first"
    #("\u{E9}") -> "second"
    _ -> "other"
  }
}

pub fn signed_zero(value: Float, blocked: Bool) -> String {
  case [value] {
    [-0.0] if blocked -> "first"
    [0.0] -> "second"
    _ -> "other"
  }
}

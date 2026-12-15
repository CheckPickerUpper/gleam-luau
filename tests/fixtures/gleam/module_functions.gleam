pub fn end(local: String) -> String {
  decorate(prefix: local, suffix: ": \"star\" \\ \u{2605}\nnext")
}

fn decorate(suffix suffix: String, prefix prefix: String) -> String {
  prefix <> suffix
}

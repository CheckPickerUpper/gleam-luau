import gleam/function

pub fn item_title(item: String) -> String {
  "Item " <> function.identity(item)
}

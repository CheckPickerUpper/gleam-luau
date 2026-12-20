@external(javascript, "roblox:identity", "identity")
fn from_bool(a: Bool) -> Value

@external(javascript, "roblox:identity", "identity")
fn from_float(a: Float) -> Value

@external(javascript, "roblox:identity", "identity")
fn from_string(a: String) -> Value

@external(javascript, "roblox:identity", "identity")
fn from_nil(value: Nil) -> Value

@external(javascript, "roblox:identity", "identity")
fn returned(a: Pack) -> Flow

@external(javascript, "roblox:op", "add")
fn plus(a: Value, b: Value) -> Value

@external(javascript, "roblox:op", "sub")
fn minus(a: Value, b: Value) -> Value

@external(javascript, "roblox:op", "mul")
fn times(a: Value, b: Value) -> Value

@external(javascript, "roblox:op", "div")
fn divide(a: Value, b: Value) -> Value

@external(javascript, "roblox:op", "index")
fn field(table: Value, key: Value) -> Value

@external(javascript, "roblox:op", "neg")
fn negate(a: Value) -> Value

@external(javascript, "roblox:op", "truthy")
fn truth(a: Value) -> Bool

@external(javascript, "roblox:op", "invert")
fn invert(a: Value) -> Value

@external(javascript, "roblox:op", "invert")
fn is_falsy(value: Value) -> Bool

@external(javascript, "roblox:op", "empty_table")
fn new_table() -> Value

@external(javascript, "roblox:global", "error")
fn builtin_error() -> Value

@external(javascript, "roblox:global", "math")
fn builtin_math() -> Value

@external(javascript, "roblox:global", "string")
fn builtin_string() -> Value

@external(javascript, "roblox:global", "table")
fn builtin_table() -> Value

@external(javascript, "roblox:global", "pairs")
fn builtin_pairs() -> Value

@external(javascript, "roblox:global", "ipairs")
fn builtin_ipairs() -> Value

@external(javascript, "roblox:global", "next")
fn builtin_next() -> Value

@external(javascript, "roblox:global", "select")
fn builtin_select() -> Value

@external(javascript, "roblox:global", "unpack")
fn builtin_unpack() -> Value

@external(javascript, "roblox:global", "tonumber")
fn builtin_tonumber() -> Value

@external(javascript, "roblox:global", "tostring")
fn builtin_tostring() -> Value

@external(javascript, "roblox:global", "type")
fn builtin_type() -> Value

@external(javascript, "roblox:global", "typeof")
fn builtin_typeof() -> Value

@external(javascript, "roblox:global", "setmetatable")
fn builtin_setmetatable() -> Value

@external(javascript, "roblox:global", "getmetatable")
fn builtin_getmetatable() -> Value

@external(javascript, "roblox:global", "rawget")
fn builtin_rawget() -> Value

@external(javascript, "roblox:global", "rawset")
fn builtin_rawset() -> Value

@external(javascript, "roblox:global", "rawequal")
fn builtin_rawequal() -> Value

@external(javascript, "roblox:global", "assert")
fn builtin_assert() -> Value

@external(javascript, "roblox:global", "pcall")
fn builtin_pcall() -> Value

@external(javascript, "roblox:global", "xpcall")
fn builtin_xpcall() -> Value

@external(javascript, "roblox:global", "os")
fn builtin_os() -> Value

@external(javascript, "roblox:global", "print")
fn builtin_print() -> Value

@external(javascript, "roblox:global", "bit32")
fn builtin_bit32() -> Value

@external(javascript, "roblox:global", "utf8")
fn builtin_utf8() -> Value

@external(javascript, "roblox:global", "buffer")
fn builtin_buffer() -> Value

@external(javascript, "roblox:global", "coroutine")
fn builtin_coroutine() -> Value

local runtime = {}
local stopped, skipped = {}, {}
local empty = table.freeze({n = 0})

-- fn missing() -> Value
function runtime.missing()
    return nil
end

-- fn slot(a: Value) -> Cell
function runtime.slot(a)
    return {a}
end

-- fn read_slot(a: Cell) -> Value
function runtime.read_slot(a)
    return a[1]
end

-- fn store(a: Cell, b: Value) -> Nil
function runtime.store(a, b)
    a[1] = b
end

-- fn assign(a: Value, b: Value, c: Value) -> Nil
function runtime.assign(a, b, c)
    a[b] = c
end

-- fn append_all(a: Value, b: Float, c: Pack) -> Nil
function runtime.append_all(a, b, c)
    table.move(c, 1, c.n, b, a)
end

-- fn empty_pack() -> Pack
function runtime.empty_pack()
    return empty
end

-- fn single(a: Value) -> Pack
function runtime.single(a)
    return {n = 1, a}
end

-- fn cons(a: Value, b: Pack) -> Pack
function runtime.cons(a, b)
    table.move(b, 1, b.n, 2, b)
    b[1] = a
    b.n += 1
    return b
end

-- fn item(a: Pack, b: Float) -> Value
function runtime.item(a, b)
    return a[b]
end

-- fn remaining(a: Pack, b: Float) -> Pack
function runtime.remaining(a, b)
    return table.pack(table.unpack(a, b, a.n))
end

-- fn invoke(a: Value, b: Pack) -> Pack
function runtime.invoke(a, b)
    return table.pack(a(table.unpack(b, 1, b.n)))
end

-- fn bind_method(a: Value, b: Value) -> Value
function runtime.bind_method(a, b)
    local method = a[b]
    return function(...) return method(a, ...) end
end

function runtime.fixed(callback)
    return function(...)
        local result = callback(...)
        if result then return table.unpack(result, 1, result.n) end
    end
end

-- fn closure(a: fn(Pack) -> Flow) -> Value
function runtime.closure(a)
    return function(...)
        local result = a(table.pack(...))
        if result then return table.unpack(result, 1, result.n) end
    end
end

-- fn normal() -> Flow
function runtime.normal()
    return nil
end

-- fn stop_loop() -> Flow
function runtime.stop_loop()
    return stopped
end

-- fn skip_loop() -> Flow
function runtime.skip_loop()
    return skipped
end

-- fn continuing(a: Flow) -> Bool
function runtime.continuing(a)
    return a == nil
end

-- fn finish(a: Flow) -> Value
function runtime.finish(a)
    assert(a and a.n == 1 and a[1] ~= nil, "expected a single module export")
    return a[1]
end

-- fn run_while(a: fn() -> Value, b: fn() -> Flow) -> Flow
function runtime.run_while(a, b)
    while a() do
        local result = b()
        if result == stopped then break end
        if result ~= skipped and result ~= nil then return result end
    end
    return nil
end

-- fn run_numeric(a: Value, b: Value, c: Value, d: fn(Value) -> Flow) -> Flow
function runtime.run_numeric(a, b, c, d)
    for i = a, b, c do
        local result = d(i)
        if result == stopped then break end
        if result ~= skipped and result ~= nil then return result end
    end
    return nil
end

-- fn run_each(a: Pack, b: fn(Pack) -> Flow) -> Flow
function runtime.run_each(a, b)
    for key, value in table.unpack(a, 1, a.n) do
        local result = b(table.pack(key, value))
        if result == stopped then break end
        if result ~= skipped and result ~= nil then return result end
    end
    return nil
end

-- fn floor_div(a: Value, b: Value) -> Value
function runtime.floor_div(a, b)
    return a // b
end

-- fn modulo(a: Value, b: Value) -> Value
function runtime.modulo(a, b)
    return a % b
end

-- fn power(a: Value, b: Value) -> Value
function runtime.power(a, b)
    return a ^ b
end

-- fn join_text(a: Value, b: Value) -> Value
function runtime.join_text(a, b)
    return a .. b
end

-- fn equal(a: Value, b: Value) -> Value
function runtime.equal(a, b)
    return a == b
end

-- fn unequal(a: Value, b: Value) -> Value
function runtime.unequal(a, b)
    return a ~= b
end

-- fn less(a: Value, b: Value) -> Value
function runtime.less(a, b)
    return a < b
end

-- fn greater(a: Value, b: Value) -> Value
function runtime.greater(a, b)
    return a > b
end

-- fn at_most(a: Value, b: Value) -> Value
function runtime.at_most(a, b)
    return a <= b
end

-- fn at_least(a: Value, b: Value) -> Value
function runtime.at_least(a, b)
    return a >= b
end

-- fn length(a: Value) -> Value
function runtime.length(a)
    return #a
end

-- fn both(a: Value, b: fn() -> Value) -> Value
function runtime.both(a, b)
    return a and b()
end

-- fn either(a: Value, b: fn() -> Value) -> Value
function runtime.either(a, b)
    return a or b()
end

return runtime

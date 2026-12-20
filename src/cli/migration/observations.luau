local modules, driver, seed = ...
math.randomseed(seed)
local trace, identities = {}, {}
local nextIdentity = 0
local time = 0
local function advance(seconds)
    assert(seconds >= 0 and seconds < math.huge, "invalid simulated duration")
    time += seconds
end
local function scalar(value)
    local kind = type(value)
    if kind == "number" then
        return "n" .. string.pack(">d", value)
    elseif kind == "string" then
        return "s" .. #value .. ":" .. value
    elseif kind == "boolean" or kind == "nil" then
        return tostring(value)
    end
    error("unsupported observation or table key: " .. kind)
end
local function snapshot(value, seen)
    if type(value) ~= "table" then return scalar(value) end
    assert(getmetatable(value) == nil, "observe plain data, not metatables")
    if not identities[value] then
        nextIdentity += 1
        identities[value] = nextIdentity
    end
    local id = tostring(identities[value])
    if seen[value] then return "ref" .. id end
    seen[value] = true
    local keys = {}
    for key in next, value do
        table.insert(keys, { label = scalar(key), key = key })
    end
    table.sort(keys, function(a, b) return a.label < b.label end)
    local parts = { "table" .. id .. "{" }
    for _, pair in ipairs(keys) do
        table.insert(parts, pair.label .. "=" .. snapshot(value[pair.key], seen) .. ";")
    end
    return table.concat(parts) .. "}"
end
local function observe(...)
    local values = table.pack(...)
    local seen = {}
    local parts = { scalar(time) }
    for i = 1, values.n do
        table.insert(parts, snapshot(values[i], seen))
    end
    table.insert(trace, table.concat(parts, "|"))
end
local function resolve(parent, path)
    assert(type(path) == "string" and string.sub(path, 1, 1) == ".", "expected relative require")
    local segments = {}
    for part in string.gmatch(parent .. "/" .. path, "[^/]+") do
        if part == ".." then
            assert(#segments > 0, "require outside source tree")
            table.remove(segments)
        elseif part ~= "." then
            table.insert(segments, part)
        end
    end
    return table.concat(segments, "/")
end
local loaded, loading = {}, {}
local function environment(parent)
    local function loadModule(path)
        local name = resolve(parent, path)
        if loaded[name] ~= nil then return loaded[name] end
        assert(not loading[name], "cyclic require: " .. name)
        local chunk = assert(modules[name], "missing module: " .. name)
        loading[name] = true
        setfenv(chunk, environment(string.match(name, "^(.*)/") or ""))
        local exports = table.pack(chunk())
        assert(exports.n == 1 and exports[1] ~= nil, "expected one non-nil export: " .. name)
        loading[name] = nil
        loaded[name] = exports[1]
        return exports[1]
    end
    return setmetatable({
        require = loadModule, print = function(...) observe("print", ...) end,
        os = table.freeze({clock = function() return time end}),
    }, {__index = getfenv(0)})
end
local env = environment("")
env.observe = observe
env.advance = advance
setfenv(driver, env)
local workload = driver()
return trace, workload

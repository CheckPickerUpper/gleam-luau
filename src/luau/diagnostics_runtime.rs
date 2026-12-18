use super::syntax::{LIST_FIRST, LIST_REST};
use crate::variant_layout::VARIANT_NAME_KEY;

pub(super) fn render_echo(name: &str) -> String {
    let metatable = render_echo_metatable();
    let is_proper_list = render_echo_is_proper_list();
    let list = render_echo_list();
    let variant = render_echo_variant();
    let plain_table = render_echo_plain_table();
    format!(
        r##"local function gleam_is_empty_list(value)
    if type(value) ~= "table" then
        return false
    end
    local mt = getmetatable(value)
    return type(mt) == "table" and rawget(mt, "__gleam_kind") == "empty_list"
end

{is_proper_list}

local function gleam_inspect_echo(value, shape, active)
    local head
    if shape then
        head = shape[1]
    end
    if value == nil then
        if head == "nil" then
            return "Nil"
        end
        return "//luau(nil)"
    elseif value == true then
        return "True"
    elseif value == false then
        return "False"
    end

    local kind = type(value)
    if kind == "string" then
        return string.format("%q", value)
    elseif kind == "function" then
        return "//fn(...) {{ ... }}"
    elseif kind ~= "table" then
        return tostring(value)
    end
    local mt = getmetatable(value)
    local is_variant = false
{metatable}
    if active[value] then
        return "//luau(circular reference)"
    end

    active[value] = true
    local parts = {{}}
    local tag = rawget(value, "{VARIANT_NAME_KEY}")
    local variant
    if head == "variants" and type(tag) == "string" then
        for index = 2, #shape do
            local candidate = shape[index]
            if type(candidate) == "table" and candidate[1] == tag then
                variant = candidate
                break
            end
        end
    end
    local printed
    if not is_variant and (head == "list" or gleam_is_proper_list(value)) then
{list}
    elseif type(tag) == "string" and (is_variant or variant ~= nil) then
{variant}
    elseif type(head) == "number" then
        for index = 1, head do
            parts[index] = gleam_inspect_echo(rawget(value, index), shape[index + 1], active)
        end
        printed = "#(" .. table.concat(parts, ", ") .. ")"
    else
{plain_table}
    end
    active[value] = nil
    return printed
end

local function {name}(value, message, location, shape)
    if message ~= nil then
        location = location .. " " .. message
    end
    print(location .. "\n" .. gleam_inspect_echo(value, shape, {{}}))
    return value
end

"##
    )
}

fn render_echo_plain_table() -> &'static str {
    r##"        local length = rawlen(value)
        local key_count = 0
        local is_dense = true
        for key in next, value do
            if type(key) ~= "number" or key < 1 or key > length or key % 1 ~= 0 then
                is_dense = false
                break
            end
            key_count += 1
        end
        if is_dense and key_count == length then
            for index = 1, length do
                parts[index] = gleam_inspect_echo(rawget(value, index), nil, active)
            end
            printed = "#(" .. table.concat(parts, ", ") .. ")"
        else
            local field_count = 0
            for key, entry in next, value do
                field_count += 1
                parts[field_count] = gleam_inspect_echo(key, nil, active) .. ": " .. gleam_inspect_echo(entry, nil, active)
            end
            table.sort(parts)
            printed = "//luau({ " .. table.concat(parts, ", ") .. " })"
        end"##
}

fn render_echo_metatable() -> String {
    let bit_array = render_echo_bit_array();
    format!(
        r##"    if mt ~= nil then
        local gleam_kind
        if type(mt) == "table" then
            gleam_kind = rawget(mt, "__gleam_kind")
        end
        if gleam_kind == "empty_list" then
            return "[]"
        elseif gleam_kind == "utf_codepoint" then
            return "//utfcodepoint(" .. utf8.char(rawget(value, "value")) .. ")"
        elseif gleam_kind == "bit_array" then
{bit_array}
        elseif gleam_kind == "variant" then
            is_variant = true
        else
            if active[value] then
                return "//luau(circular reference)"
            end
            active[value] = true
            local printed
            if gleam_kind == "tuple" then
                local tuple_len = rawget(mt, "__gleam_len")
                local elems = table.create(tuple_len)
                for index = 1, tuple_len do
                    local elem_shape
                    if type(head) == "number" then
                        elem_shape = shape[index + 1]
                    end
                    elems[index] = gleam_inspect_echo(rawget(value, index), elem_shape, active)
                end
                printed = "#(" .. table.concat(elems, ", ") .. ")"
            elseif gleam_kind == "array" then
                local arr_len = rawget(value, "__gleam_len")
                local arr_items = rawget(value, "__gleam_items")
                local elems = table.create(arr_len)
                for index = 1, arr_len do
                    elems[index] = gleam_inspect_echo(rawget(arr_items, index), nil, active)
                end
                printed = "#(" .. table.concat(elems, ", ") .. ")"
            elseif gleam_kind == "dict" then
                local entries = {{}}
                local entry_count = 0
                local fold_dict = rawget(mt, "__gleam_dict_fold")
                fold_dict(value, nil, function(_, k, v)
                    entry_count += 1
                    entries[entry_count] = "#(" .. gleam_inspect_echo(k, nil, active) .. ", " .. gleam_inspect_echo(v, nil, active) .. ")"
                    return nil
                end)
                printed = "dict.from_list([" .. table.concat(entries, ", ") .. "])"
            else
                printed = "//luau(" .. tostring(value) .. ")"
            end
            active[value] = nil
            return printed
        end
    end"##
    )
}

fn render_echo_is_proper_list() -> String {
    format!(
        r#"local function gleam_is_cons_cell(cell)
    if getmetatable(cell) ~= nil then
        return false
    end
    local rest = rawget(cell, "{LIST_REST}")
    if type(rest) ~= "table" then
        return false
    end
    if getmetatable(rest) ~= nil and not gleam_is_empty_list(rest) then
        return false
    end
    for key in next, cell do
        if key ~= "{LIST_FIRST}" and key ~= "{LIST_REST}" then
            return false
        end
    end
    return true
end

local function gleam_is_proper_list(tbl)
    local slow = tbl
    local fast = tbl
    while type(fast) == "table" and gleam_is_cons_cell(fast) do
        fast = rawget(fast, "{LIST_REST}")
        if gleam_is_empty_list(fast) then
            return true
        end
        if type(fast) ~= "table" or not gleam_is_cons_cell(fast) then
            return false
        end
        fast = rawget(fast, "{LIST_REST}")
        if gleam_is_empty_list(fast) then
            return true
        end
        slow = rawget(slow, "{LIST_REST}")
        if rawequal(slow, fast) then
            return false
        end
    end
    return false
end"#
    )
}

fn render_echo_list() -> String {
    format!(
        r#"        local item = value
        local element
        if head == "list" then
            element = shape[2]
        end
        local cells = {{ value }}
        while item ~= nil and not gleam_is_empty_list(item) and rawget(item, "{LIST_REST}") ~= nil do
            parts[#parts + 1] = gleam_inspect_echo(rawget(item, "{LIST_FIRST}"), element, active)
            item = rawget(item, "{LIST_REST}")
            if item == nil or gleam_is_empty_list(item) then
                break
            elseif type(item) ~= "table" then
                parts[#parts + 1] = gleam_inspect_echo(item, nil, active)
                break
            elseif active[item] then
                parts[#parts + 1] = "//luau(circular reference)"
                break
            end
            active[item] = true
            cells[#cells + 1] = item
        end
        for _, cell in cells do
            active[cell] = nil
        end
        printed = "[" .. table.concat(parts, ", ") .. "]""#
    )
}

fn render_echo_bit_array() -> &'static str {
    r#"            local bit_size = value.bit_size
            if bit_size == 0 then
                return "<<>>"
            end
            local byte_size = math.floor((bit_size + 7) / 8)
            local bit_parts = table.create(byte_size)
            local buf = value.buf
            local buf_len = buffer.len(buf)
            local base_offset = value.bit_offset
            for i = 0, byte_size - 1 do
                local abs_bit = base_offset + i * 8
                local byte_idx = math.floor(abs_bit / 8)
                local bit_off = abs_bit % 8
                local byte
                if bit_off == 0 then
                    byte = buffer.readu8(buf, byte_idx)
                else
                    local hi = bit32.band(bit32.lshift(buffer.readu8(buf, byte_idx), bit_off), 0xFF)
                    local lo = 0
                    if byte_idx + 1 < buf_len then
                        lo = bit32.rshift(buffer.readu8(buf, byte_idx + 1), 8 - bit_off)
                    end
                    byte = bit32.bor(hi, lo)
                end
                if i == byte_size - 1 and bit_size % 8 ~= 0 then
                    local trailing = bit_size % 8
                    bit_parts[i + 1] = tostring(bit32.rshift(byte, 8 - trailing)) .. ":size(" .. tostring(trailing) .. ")"
                else
                    bit_parts[i + 1] = tostring(byte)
                end
            end
            return "<<" .. table.concat(bit_parts, ", ") .. ">>""#
}

/// Prints a variant table. A variant shape is `{ name, field_count, key, shape, key, shape, ... }`
/// where each key is a field label or the position of an unlabelled field; without a shape the
/// fields print under their keys, unlabelled positions first, because a `Nil` field leaves no
/// entry and labelled fields have no known order.
fn render_echo_variant() -> String {
    format!(
        r#"        if variant then
            for index = 1, variant[2] do
                parts[index] = gleam_inspect_echo(rawget(value, variant[index * 2 + 1]), variant[index * 2 + 2], active)
            end
            printed = variant[1]
            if variant[2] > 0 then
                printed ..= "(" .. table.concat(parts, ", ") .. ")"
            end
        else
            local positions = {{}}
            local labels = {{}}
            for key in next, value do
                if type(key) == "number" then
                    positions[#positions + 1] = key
                elseif key ~= "{VARIANT_NAME_KEY}" then
                    labels[#labels + 1] = key
                end
            end
            table.sort(positions)
            table.sort(labels)
            for _, position in positions do
                parts[#parts + 1] = tostring(position) .. " = " .. gleam_inspect_echo(rawget(value, position), nil, active)
            end
            for _, label in labels do
                parts[#parts + 1] = label .. " = " .. gleam_inspect_echo(rawget(value, label), nil, active)
            end
            printed = "Variant tag " .. tag .. " {{" .. table.concat(parts, ", ") .. "}}"
        end"#
    )
}

local function gleam_bit_array_logical_byte(buf, buf_len, byte_start, bit_off, index)
    local idx = byte_start + index
    if bit_off == 0 then
        return buffer.readu8(buf, idx)
    end
    local hi = bit32.band(bit32.lshift(buffer.readu8(buf, idx), bit_off), 0xFF)
    local lo = 0
    if idx + 1 < buf_len then
        lo = bit32.rshift(buffer.readu8(buf, idx + 1), 8 - bit_off)
    end
    return bit32.bor(hi, lo)
end

local function gleam_bit_array_byte_at(bits, index)
    local abs_bit = bits.bit_offset + index * 8
    local byte_idx = math.floor(abs_bit / 8)
    local buf = bits.buf
    local buf_len = buffer.len(buf)
    if byte_idx >= buf_len then
        return 0
    end
    return gleam_bit_array_logical_byte(buf, buf_len, byte_idx, abs_bit % 8, 0)
end

local function gleam_bit_array_equals(left, right)
    if rawequal(left, right) then
        return true
    end
    if type(left) ~= "table" or type(right) ~= "table" then
        return false
    end
    local bit_size = left.bit_size
    if bit_size ~= right.bit_size then
        return false
    end
    if bit_size == 0 then
        return true
    end
    local whole_bytes = math.floor(bit_size / 8)
    local trailing = bit_size % 8
    if left.bit_offset % 8 == 0 and right.bit_offset % 8 == 0 then
        local left_off = left.bit_offset / 8
        local right_off = right.bit_offset / 8
        local left_buf = left.buf
        local right_buf = right.buf
        for i = 0, whole_bytes - 1 do
            if buffer.readu8(left_buf, left_off + i) ~= buffer.readu8(right_buf, right_off + i) then
                return false
            end
        end
        if trailing ~= 0 then
            local unused = 8 - trailing
            if bit32.rshift(buffer.readu8(left_buf, left_off + whole_bytes), unused)
                ~= bit32.rshift(buffer.readu8(right_buf, right_off + whole_bytes), unused) then
                return false
            end
        end
        return true
    end
    for i = 0, whole_bytes - 1 do
        if gleam_bit_array_byte_at(left, i) ~= gleam_bit_array_byte_at(right, i) then
            return false
        end
    end
    if trailing ~= 0 then
        local unused = 8 - trailing
        if bit32.rshift(gleam_bit_array_byte_at(left, whole_bytes), unused)
            ~= bit32.rshift(gleam_bit_array_byte_at(right, whole_bytes), unused) then
            return false
        end
    end
    return true
end

local gleam_bit_array_meta = {
    __gleam_kind = "bit_array",
    __eq = gleam_bit_array_equals,
}

local gleam_bit_array_empty = setmetatable({
    buf = buffer.create(0),
    bit_size = 0,
    bit_offset = 0,
}, gleam_bit_array_meta)

local function gleam_bit_array_from_bytes(bytes)
    local len = #bytes
    if len == 0 then
        return gleam_bit_array_empty
    end
    return setmetatable({
        buf = buffer.fromstring(bytes),
        bit_size = len * 8,
        bit_offset = 0,
    }, gleam_bit_array_meta)
end

local function gleam_bit_array_append_bits(out, cursor, src_buf, src_bit_offset, src_bit_size)
    if src_bit_size <= 0 then
        return cursor
    end
    local cursor_bit_off = cursor % 8
    local src_bit_off = src_bit_offset % 8
    if cursor_bit_off == 0 and src_bit_off == 0 then
        local whole_bytes = math.floor(src_bit_size / 8)
        local dst_byte = cursor / 8
        local src_byte = src_bit_offset / 8
        if whole_bytes > 0 then
            buffer.copy(out, dst_byte, src_buf, src_byte, whole_bytes)
        end
        local trailing = src_bit_size % 8
        if trailing ~= 0 then
            local unused = 8 - trailing
            local b = buffer.readu8(src_buf, src_byte + whole_bytes)
            b = bit32.band(bit32.lshift(bit32.rshift(b, unused), unused), 0xFF)
            buffer.writeu8(out, dst_byte + whole_bytes, b)
        end
        return cursor + src_bit_size
    end

    local remaining = src_bit_size
    local src_byte_start = math.floor(src_bit_offset / 8)
    local src_buf_len = buffer.len(src_buf)
    local byte_count = math.floor((src_bit_size + 7) / 8)
    local out_byte = math.floor(cursor / 8)
    local high_bits = cursor % 8
    local low_bits = 8 - high_bits

    for i = 0, byte_count - 1 do
        local byte = gleam_bit_array_logical_byte(src_buf, src_buf_len, src_byte_start, src_bit_off, i)

        if remaining < 8 then
            local unused = 8 - remaining
            byte = bit32.band(bit32.lshift(bit32.rshift(byte, unused), unused), 0xFF)
        end

        local cur_val = buffer.readu8(out, out_byte)
        buffer.writeu8(out, out_byte, bit32.bor(cur_val, bit32.rshift(byte, high_bits)))

        local written_hi = if remaining < low_bits then remaining else low_bits
        remaining -= written_hi
        cursor += written_hi
        if remaining == 0 then
            break
        end

        out_byte += 1
        buffer.writeu8(out, out_byte, bit32.band(bit32.lshift(byte, low_bits), 0xFF))
        local written_lo = if remaining < high_bits then remaining else high_bits
        remaining -= written_lo
        cursor += written_lo
    end
    return cursor
end

local function gleam_bit_array_concat_segments(segments)
    local count = #segments
    if count == 0 then
        return gleam_bit_array_empty
    end
    if count == 1 then
        local seg = segments[1]
        local kind = type(seg)
        if kind == "table" then
            return seg
        elseif kind == "string" then
            return gleam_bit_array_from_bytes(seg)
        end
        local buf = buffer.create(1)
        buffer.writeu8(buf, 0, seg % 256)
        return setmetatable({ buf = buf, bit_size = 8, bit_offset = 0 }, gleam_bit_array_meta)
    end

    local total_bits = 0
    for i = 1, count do
        local seg = segments[i]
        local kind = type(seg)
        if kind == "table" then
            total_bits += seg.bit_size
        elseif kind == "string" then
            total_bits += #seg * 8
        else
            total_bits += 8
        end
    end
    if total_bits == 0 then
        return gleam_bit_array_empty
    end

    local out = buffer.create(math.floor((total_bits + 7) / 8))
    local cursor = 0
    for i = 1, count do
        local seg = segments[i]
        local kind = type(seg)
        if kind == "table" then
            cursor = gleam_bit_array_append_bits(out, cursor, seg.buf, seg.bit_offset, seg.bit_size)
        elseif kind == "string" then
            local len = #seg
            if len > 0 then
                if cursor % 8 == 0 then
                    buffer.writestring(out, cursor / 8, seg)
                    cursor += len * 8
                else
                    cursor = gleam_bit_array_append_bits(out, cursor, buffer.fromstring(seg), 0, len * 8)
                end
            end
        else
            local byte = seg % 256
            local high_bits = cursor % 8
            if high_bits == 0 then
                buffer.writeu8(out, cursor / 8, byte)
            else
                local out_byte = math.floor(cursor / 8)
                local low_bits = 8 - high_bits
                buffer.writeu8(out, out_byte, bit32.bor(buffer.readu8(out, out_byte), bit32.rshift(byte, high_bits)))
                buffer.writeu8(out, out_byte + 1, bit32.band(bit32.lshift(byte, low_bits), 0xFF))
            end
            cursor += 8
        end
    end
    return setmetatable({ buf = out, bit_size = total_bits, bit_offset = 0 }, gleam_bit_array_meta)
end

local function gleam_bit_array_sized_int(value, size, is_big_endian)
    if size <= 0 then
        return gleam_bit_array_empty
    end
    local byte_count = math.floor((size + 7) / 8)
    local buf = buffer.create(byte_count)
    local trailing = size % 8
    local unused = 8 - trailing
    local v = value
    if is_big_endian then
        local i = byte_count - 1
        if trailing ~= 0 then
            local modulus = 2 ^ trailing
            buffer.writeu8(buf, i, (v % modulus) * (2 ^ unused))
            v = math.floor(v / modulus)
            i -= 1
        end
        while i >= 0 do
            buffer.writeu8(buf, i, v % 256)
            v = math.floor(v / 256)
            i -= 1
        end
    else
        local whole_bytes = math.floor(size / 8)
        for i = 0, whole_bytes - 1 do
            buffer.writeu8(buf, i, v % 256)
            v = math.floor(v / 256)
        end
        if trailing ~= 0 then
            local modulus = 2 ^ trailing
            buffer.writeu8(buf, whole_bytes, (v % modulus) * (2 ^ unused))
        end
    end
    return setmetatable({ buf = buf, bit_size = size, bit_offset = 0 }, gleam_bit_array_meta)
end

local function gleam_bit_array_round_ties_to_even(value)
    local fl = math.floor(value)
    local diff = value - fl
    if diff > 0.5 then
        return fl + 1
    elseif diff < 0.5 then
        return fl
    elseif fl % 2 == 0 then
        return fl
    end
    return fl + 1
end

local function gleam_bit_array_fp16_from_number(value, is_big_endian)
    local b0 = 0
    local b1 = 0
    if value ~= value then
        b1 = 0x7E
    elseif value == math.huge then
        b1 = 0x7C
    elseif value == -math.huge then
        b1 = 0xFC
    elseif value == 0 then
        if 1 / value == -math.huge then
            b1 = 0x80
        end
    else
        local sign = if value < 0 then 1 else 0
        local abs_val = math.abs(value)
        local m, e = math.frexp(abs_val)
        local exponent = (e - 1) + 15
        local fraction = m * 2 - 1
        if exponent <= 0 then
            exponent = 0
            fraction = abs_val / (2 ^ -14)
        elseif exponent >= 31 then
            exponent = 31
            fraction = 0
        end
        fraction = gleam_bit_array_round_ties_to_even(fraction * 1024)
        if fraction == 1024 then
            fraction = 0
            exponent += 1
        end
        if exponent >= 31 then
            exponent = 31
            fraction = 0
        end
        b1 = bit32.bor(
            bit32.lshift(sign, 7),
            bit32.lshift(bit32.band(exponent, 0x1F), 2),
            bit32.band(bit32.rshift(fraction, 8), 0x03)
        )
        b0 = bit32.band(fraction, 0xFF)
    end
    local buf = buffer.create(2)
    if is_big_endian then
        buffer.writeu8(buf, 0, b1)
        buffer.writeu8(buf, 1, b0)
    else
        buffer.writeu8(buf, 0, b0)
        buffer.writeu8(buf, 1, b1)
    end
    return setmetatable({ buf = buf, bit_size = 16, bit_offset = 0 }, gleam_bit_array_meta)
end

local function gleam_bit_array_fp16_to_number(bits_u16)
    local sign = if bits_u16 >= 0x8000 then -1 else 1
    local exponent = bit32.rshift(bit32.band(bits_u16, 0x7C00), 10)
    local fraction = bit32.band(bits_u16, 0x03FF)
    local value
    if exponent == 0 then
        value = 6.103515625e-5 * (fraction / 1024)
    elseif exponent == 0x1F then
        value = if fraction == 0 then math.huge else (0 / 0)
    else
        value = (2 ^ (exponent - 15)) * (1 + fraction / 1024)
    end
    return sign * value
end

local function gleam_bit_array_sized_float(value, size, is_big_endian)
    if size == 16 then
        return gleam_bit_array_fp16_from_number(value, is_big_endian)
    elseif size == 32 then
        local buf = buffer.create(4)
        buffer.writef32(buf, 0, value)
        if is_big_endian then
            local b0 = buffer.readu8(buf, 0)
            local b1 = buffer.readu8(buf, 1)
            buffer.writeu8(buf, 0, buffer.readu8(buf, 3))
            buffer.writeu8(buf, 1, buffer.readu8(buf, 2))
            buffer.writeu8(buf, 2, b1)
            buffer.writeu8(buf, 3, b0)
        end
        return setmetatable({ buf = buf, bit_size = 32, bit_offset = 0 }, gleam_bit_array_meta)
    elseif size == 64 then
        local buf = buffer.create(8)
        buffer.writef64(buf, 0, value)
        if is_big_endian then
            for i = 0, 3 do
                local other = 7 - i
                local tmp = buffer.readu8(buf, i)
                buffer.writeu8(buf, i, buffer.readu8(buf, other))
                buffer.writeu8(buf, other, tmp)
            end
        end
        return setmetatable({ buf = buf, bit_size = 64, bit_offset = 0 }, gleam_bit_array_meta)
    end
    error("Sized floats must be 16-bit, 32-bit or 64-bit, got size of " .. tostring(size) .. " bits", 0)
end

local function gleam_bit_array_string_utf16(str, is_big_endian)
    local units = {}
    local count = 0
    for _, cp in utf8.codes(str) do
        if cp <= 0xFFFF then
            count += 1
            units[count] = cp
        else
            local u = cp - 0x10000
            count += 1
            units[count] = 0xD800 + bit32.rshift(u, 10)
            count += 1
            units[count] = 0xDC00 + bit32.band(u, 0x3FF)
        end
    end
    if count == 0 then
        return gleam_bit_array_empty
    end
    local buf = buffer.create(count * 2)
    for i = 1, count do
        local unit = units[i]
        local pos = (i - 1) * 2
        if is_big_endian then
            buffer.writeu8(buf, pos, bit32.rshift(unit, 8))
            buffer.writeu8(buf, pos + 1, bit32.band(unit, 0xFF))
        else
            buffer.writeu16(buf, pos, unit)
        end
    end
    return setmetatable({ buf = buf, bit_size = count * 16, bit_offset = 0 }, gleam_bit_array_meta)
end

local function gleam_bit_array_string_utf32(str, is_big_endian)
    local cps = {}
    local count = 0
    for _, cp in utf8.codes(str) do
        count += 1
        cps[count] = cp
    end
    if count == 0 then
        return gleam_bit_array_empty
    end
    local buf = buffer.create(count * 4)
    for i = 1, count do
        local cp = cps[i]
        local pos = (i - 1) * 4
        if is_big_endian then
            buffer.writeu8(buf, pos, bit32.band(bit32.rshift(cp, 24), 0xFF))
            buffer.writeu8(buf, pos + 1, bit32.band(bit32.rshift(cp, 16), 0xFF))
            buffer.writeu8(buf, pos + 2, bit32.band(bit32.rshift(cp, 8), 0xFF))
            buffer.writeu8(buf, pos + 3, bit32.band(cp, 0xFF))
        else
            buffer.writeu32(buf, pos, cp)
        end
    end
    return setmetatable({ buf = buf, bit_size = count * 32, bit_offset = 0 }, gleam_bit_array_meta)
end

local function gleam_bit_array_codepoint_utf8(cp)
    local code = if type(cp) == "table" then cp.value else cp
    return utf8.char(code)
end

local function gleam_bit_array_codepoint_utf16(cp, is_big_endian)
    local code = if type(cp) == "table" then cp.value else cp
    return gleam_bit_array_string_utf16(utf8.char(code), is_big_endian)
end

local function gleam_bit_array_codepoint_utf32(cp, is_big_endian)
    local code = if type(cp) == "table" then cp.value else cp
    local buf = buffer.create(4)
    if is_big_endian then
        buffer.writeu8(buf, 0, bit32.band(bit32.rshift(code, 24), 0xFF))
        buffer.writeu8(buf, 1, bit32.band(bit32.rshift(code, 16), 0xFF))
        buffer.writeu8(buf, 2, bit32.band(bit32.rshift(code, 8), 0xFF))
        buffer.writeu8(buf, 3, bit32.band(code, 0xFF))
    else
        buffer.writeu32(buf, 0, code)
    end
    return setmetatable({ buf = buf, bit_size = 32, bit_offset = 0 }, gleam_bit_array_meta)
end

local function gleam_bit_array_slice(bits, start_bit, end_bit)
    if end_bit == nil then
        end_bit = bits.bit_size
    end
    if start_bit < 0 or start_bit > bits.bit_size or end_bit < start_bit or end_bit > bits.bit_size then
        error(
            "Invalid bit array slice: start = "
                .. tostring(start_bit)
                .. ", end = "
                .. tostring(end_bit)
                .. ", bit size = "
                .. tostring(bits.bit_size),
            0
        )
    end
    if start_bit == end_bit then
        return gleam_bit_array_empty
    end
    if start_bit == 0 and end_bit == bits.bit_size then
        return bits
    end
    return setmetatable({
        buf = bits.buf,
        bit_size = end_bit - start_bit,
        bit_offset = bits.bit_offset + start_bit,
    }, gleam_bit_array_meta)
end

local function gleam_bit_array_slice_to_int(bits, start_bit, end_bit, is_big_endian, is_signed)
    if start_bit == end_bit then
        return 0
    end
    local size = end_bit - start_bit
    local abs_start = bits.bit_offset + start_bit
    local byte_start = math.floor(abs_start / 8)
    local bit_off = abs_start % 8
    local buf = bits.buf
    local buf_len = buffer.len(buf)
    local whole_bytes = math.floor(size / 8)
    local trailing = size % 8

    if is_big_endian then
        local first_byte = gleam_bit_array_logical_byte(buf, buf_len, byte_start, bit_off, 0)
        local is_negative = is_signed and first_byte >= 128
        if is_negative then
            local inv = 0
            for i = 0, whole_bytes - 1 do
                local b = if i == 0 then first_byte else gleam_bit_array_logical_byte(buf, buf_len, byte_start, bit_off, i)
                inv = inv * 256 + (255 - b)
            end
            if trailing ~= 0 then
                local b = if whole_bytes == 0 then first_byte else gleam_bit_array_logical_byte(buf, buf_len, byte_start, bit_off, whole_bytes)
                local trail_val = bit32.rshift(b, 8 - trailing)
                inv = inv * (2 ^ trailing) + ((2 ^ trailing - 1) - trail_val)
            end
            return -1 - inv
        end
        local value = 0
        for i = 0, whole_bytes - 1 do
            local b = if i == 0 then first_byte else gleam_bit_array_logical_byte(buf, buf_len, byte_start, bit_off, i)
            value = value * 256 + b
        end
        if trailing ~= 0 then
            local b = if whole_bytes == 0 then first_byte else gleam_bit_array_logical_byte(buf, buf_len, byte_start, bit_off, whole_bytes)
            value = value * (2 ^ trailing) + bit32.rshift(b, 8 - trailing)
        end
        return value
    end

    local sign_index = if trailing ~= 0 then whole_bytes else whole_bytes - 1
    local sign_byte = gleam_bit_array_logical_byte(buf, buf_len, byte_start, bit_off, sign_index)
    local is_negative = is_signed and sign_byte >= 128
    if is_negative then
        local inv = 0
        if trailing ~= 0 then
            local trail_val = bit32.rshift(sign_byte, 8 - trailing)
            inv = (2 ^ trailing - 1) - trail_val
        end
        for i = whole_bytes - 1, 0, -1 do
            local b = if i == sign_index then sign_byte else gleam_bit_array_logical_byte(buf, buf_len, byte_start, bit_off, i)
            inv = inv * 256 + (255 - b)
        end
        return -1 - inv
    end
    local value = 0
    if trailing ~= 0 then
        value = bit32.rshift(sign_byte, 8 - trailing)
    end
    for i = whole_bytes - 1, 0, -1 do
        local b = if i == sign_index then sign_byte else gleam_bit_array_logical_byte(buf, buf_len, byte_start, bit_off, i)
        value = value * 256 + b
    end
    return value
end

local function gleam_bit_array_slice_to_float(bits, start_bit, end_bit, is_big_endian)
    local size = end_bit - start_bit
    local abs_start = bits.bit_offset + start_bit
    local byte_start = math.floor(abs_start / 8)
    local bit_off = abs_start % 8
    local buf = bits.buf
    local buf_len = buffer.len(buf)

    if size == 16 then
        local b0 = gleam_bit_array_logical_byte(buf, buf_len, byte_start, bit_off, 0)
        local b1 = gleam_bit_array_logical_byte(buf, buf_len, byte_start, bit_off, 1)
        local u16 = if is_big_endian then (b0 * 256 + b1) else (b1 * 256 + b0)
        return gleam_bit_array_fp16_to_number(u16)
    elseif size == 32 then
        if not is_big_endian and bit_off == 0 then
            return buffer.readf32(buf, byte_start)
        end
        local tmp = buffer.create(4)
        for i = 0, 3 do
            local dst = if is_big_endian then (3 - i) else i
            buffer.writeu8(tmp, dst, gleam_bit_array_logical_byte(buf, buf_len, byte_start, bit_off, i))
        end
        return buffer.readf32(tmp, 0)
    elseif size == 64 then
        if not is_big_endian and bit_off == 0 then
            return buffer.readf64(buf, byte_start)
        end
        local tmp = buffer.create(8)
        for i = 0, 7 do
            local dst = if is_big_endian then (7 - i) else i
            buffer.writeu8(tmp, dst, gleam_bit_array_logical_byte(buf, buf_len, byte_start, bit_off, i))
        end
        return buffer.readf64(tmp, 0)
    end
    error("Sized floats must be 16-bit, 32-bit or 64-bit, got size of " .. tostring(size) .. " bits", 0)
end

local function gleam_bit_array_matches_bytes(bits, start_bit, expected)
    local len = #expected
    local abs_start = bits.bit_offset + start_bit
    local byte_start = math.floor(abs_start / 8)
    local bit_off = abs_start % 8
    local buf = bits.buf
    if bit_off == 0 then
        for i = 0, len - 1 do
            if buffer.readu8(buf, byte_start + i) ~= string.byte(expected, i + 1) then
                return false
            end
        end
        return true
    end
    local buf_len = buffer.len(buf)
    for i = 0, len - 1 do
        if gleam_bit_array_logical_byte(buf, buf_len, byte_start, bit_off, i) ~= string.byte(expected, i + 1) then
            return false
        end
    end
    return true
end

local function gleam_bit_array_is_finite(value)
    return value == value and value ~= math.huge and value ~= -math.huge
end


--!strict

-- Bundled Luau runtime for gleam_stdlib BitArray, Base64, and Base16 externals.

local VARIANT_META = table.freeze({ __gleam_kind = "variant" })
local ERROR_NIL: any = table.freeze(setmetatable({ Variant = "Error" }, VARIANT_META))
local HEX_DIGITS = "0123456789ABCDEF"

local TUPLE_METAS: { [number]: any } = {}
local function makeTuple(len: number, items: { any }): any
	local mt = TUPLE_METAS[len]
	if mt == nil then
		mt = table.freeze({
			__gleam_kind = "tuple",
			__gleam_len = len,
			__len = function(): number
				return len
			end,
		})
		TUPLE_METAS[len] = mt
	end
	return setmetatable(items, mt)
end

local function okResult(value: any): any
	return setmetatable({ Variant = "Ok", value }, VARIANT_META)
end

local function hexDigitValue(byte: number): number
	if byte >= 48 and byte <= 57 then
		return byte - 48
	elseif byte >= 65 and byte <= 70 then
		return byte - 55
	elseif byte >= 97 and byte <= 102 then
		return byte - 87
	end
	return -1
end

type BitArray = {
	buf: buffer,
	bit_size: number,
	bit_offset: number,
}

local function bitArrayByteAt(bits: BitArray, index: number): number
	local absBit = bits.bit_offset + index * 8
	local byteIdx = math.floor(absBit / 8)
	local bitOff = absBit % 8
	local buf = bits.buf
	local bufLen = buffer.len(buf)
	if byteIdx >= bufLen then
		return 0
	end
	if bitOff == 0 then
		return buffer.readu8(buf, byteIdx)
	end
	local hi = bit32.band(bit32.lshift(buffer.readu8(buf, byteIdx), bitOff), 0xFF)
	local lo = 0
	if byteIdx + 1 < bufLen then
		lo = bit32.rshift(buffer.readu8(buf, byteIdx + 1), 8 - bitOff)
	end
	return bit32.bor(hi, lo)
end

local function bitArraysEqual(left: any, right: any): boolean
	if rawequal(left, right) then
		return true
	end
	if type(left) ~= "table" or type(right) ~= "table" then
		return false
	end
	local bitSize = left.bit_size
	if bitSize ~= right.bit_size then
		return false
	end
	if bitSize == 0 then
		return true
	end
	local wholeBytes = math.floor(bitSize / 8)
	local trailing = bitSize % 8
	if left.bit_offset % 8 == 0 and right.bit_offset % 8 == 0 then
		local leftOff = left.bit_offset / 8
		local rightOff = right.bit_offset / 8
		local leftBuf = left.buf
		local rightBuf = right.buf
		for i = 0, wholeBytes - 1 do
			if buffer.readu8(leftBuf, leftOff + i) ~= buffer.readu8(rightBuf, rightOff + i) then
				return false
			end
		end
		if trailing ~= 0 then
			local unused = 8 - trailing
			if
				bit32.rshift(buffer.readu8(leftBuf, leftOff + wholeBytes), unused)
				~= bit32.rshift(buffer.readu8(rightBuf, rightOff + wholeBytes), unused)
			then
				return false
			end
		end
		return true
	end
	for i = 0, wholeBytes - 1 do
		if bitArrayByteAt(left, i) ~= bitArrayByteAt(right, i) then
			return false
		end
	end
	if trailing ~= 0 then
		local unused = 8 - trailing
		if
			bit32.rshift(bitArrayByteAt(left, wholeBytes), unused)
			~= bit32.rshift(bitArrayByteAt(right, wholeBytes), unused)
		then
			return false
		end
	end
	return true
end

local BitArrayMeta = table.freeze({
	__gleam_kind = "bit_array",
	__eq = bitArraysEqual,
})

local EMPTY_BIT_ARRAY: BitArray = table.freeze(setmetatable({
	buf = buffer.create(0),
	bit_size = 0,
	bit_offset = 0,
}, BitArrayMeta)) :: any

local function bitArrayFromString(str: string): BitArray
	local len = #str
	if len == 0 then
		return EMPTY_BIT_ARRAY
	end
	return setmetatable({
		buf = buffer.fromstring(str),
		bit_size = len * 8,
		bit_offset = 0,
	}, BitArrayMeta) :: any
end

local function bitArrayBitSize(bits: BitArray): number
	return bits.bit_size
end

local function bitArrayByteSize(bits: BitArray): number
	return math.floor((bits.bit_size + 7) / 8)
end

local function bitArraySlice(bits: BitArray, position: number, length: number): any
	local startByte = math.min(position, position + length)
	local stopByte = math.max(position, position + length)
	if startByte < 0 or stopByte * 8 > bits.bit_size then
		return ERROR_NIL
	end
	if startByte == stopByte then
		return okResult(EMPTY_BIT_ARRAY)
	end
	local startBit = startByte * 8
	local endBit = stopByte * 8
	if startBit == 0 and endBit == bits.bit_size then
		return okResult(bits)
	end
	return okResult(setmetatable({
		buf = bits.buf,
		bit_size = endBit - startBit,
		bit_offset = bits.bit_offset + startBit,
	}, BitArrayMeta))
end

local function isValidUtf8Buffer(buf: buffer, byteStart: number, byteLen: number): boolean
	local i = byteStart
	local stop = byteStart + byteLen
	while i < stop do
		local b0 = buffer.readu8(buf, i)
		if b0 < 0x80 then
			i += 1
		elseif b0 >= 0xC2 and b0 <= 0xDF then
			if i + 1 >= stop then
				return false
			end
			local b1 = buffer.readu8(buf, i + 1)
			if b1 < 0x80 or b1 > 0xBF then
				return false
			end
			i += 2
		elseif b0 >= 0xE0 and b0 <= 0xEF then
			if i + 2 >= stop then
				return false
			end
			local b1 = buffer.readu8(buf, i + 1)
			local b2 = buffer.readu8(buf, i + 2)
			if b2 < 0x80 or b2 > 0xBF then
				return false
			end
			if b0 == 0xE0 then
				if b1 < 0xA0 or b1 > 0xBF then
					return false
				end
			elseif b0 == 0xED then
				if b1 < 0x80 or b1 > 0x9F then
					return false
				end
			elseif b1 < 0x80 or b1 > 0xBF then
				return false
			end
			i += 3
		elseif b0 >= 0xF0 and b0 <= 0xF4 then
			if i + 3 >= stop then
				return false
			end
			local b1 = buffer.readu8(buf, i + 1)
			local b2 = buffer.readu8(buf, i + 2)
			local b3 = buffer.readu8(buf, i + 3)
			if b2 < 0x80 or b2 > 0xBF or b3 < 0x80 or b3 > 0xBF then
				return false
			end
			if b0 == 0xF0 then
				if b1 < 0x90 or b1 > 0xBF then
					return false
				end
			elseif b0 == 0xF4 then
				if b1 < 0x80 or b1 > 0x8F then
					return false
				end
			elseif b1 < 0x80 or b1 > 0xBF then
				return false
			end
			i += 4
		else
			return false
		end
	end
	return true
end

local function bitArrayToString(bits: BitArray): any
	if bits.bit_size % 8 ~= 0 then
		return ERROR_NIL
	end
	local byteLen = bits.bit_size / 8
	if byteLen == 0 then
		return okResult("")
	end
	if bits.bit_offset % 8 == 0 then
		local byteStart = bits.bit_offset / 8
		if not isValidUtf8Buffer(bits.buf, byteStart, byteLen) then
			return ERROR_NIL
		end
		return okResult(buffer.readstring(bits.buf, byteStart, byteLen))
	end
	local aligned = buffer.create(byteLen)
	for i = 0, byteLen - 1 do
		buffer.writeu8(aligned, i, bitArrayByteAt(bits, i))
	end
	if not isValidUtf8Buffer(aligned, 0, byteLen) then
		return ERROR_NIL
	end
	return okResult(buffer.tostring(aligned))
end

local function bitArrayAppendBits(
	out: buffer,
	cursor: number,
	srcBuf: buffer,
	srcBitOffset: number,
	srcBitSize: number
): number
	if srcBitSize <= 0 then
		return cursor
	end
	local cursorBitOff = cursor % 8
	local srcBitOff = srcBitOffset % 8
	if cursorBitOff == 0 and srcBitOff == 0 then
		local wholeBytes = math.floor(srcBitSize / 8)
		local dstByte = cursor / 8
		local srcByte = srcBitOffset / 8
		if wholeBytes > 0 then
			buffer.copy(out, dstByte, srcBuf, srcByte, wholeBytes)
		end
		local trailing = srcBitSize % 8
		if trailing ~= 0 then
			local unused = 8 - trailing
			local b = buffer.readu8(srcBuf, srcByte + wholeBytes)
			b = bit32.band(bit32.lshift(bit32.rshift(b, unused), unused), 0xFF)
			buffer.writeu8(out, dstByte + wholeBytes, b)
		end
		return cursor + srcBitSize
	end

	local remaining = srcBitSize
	local srcByteStart = math.floor(srcBitOffset / 8)
	local srcBufLen = buffer.len(srcBuf)
	local byteCount = math.floor((srcBitSize + 7) / 8)
	local outByte = math.floor(cursor / 8)
	local highBits = cursor % 8
	local lowBits = 8 - highBits

	for i = 0, byteCount - 1 do
		local byte: number
		if srcBitOff == 0 then
			byte = buffer.readu8(srcBuf, srcByteStart + i)
		else
			local idx = srcByteStart + i
			local hi = bit32.band(bit32.lshift(buffer.readu8(srcBuf, idx), srcBitOff), 0xFF)
			local lo = 0
			if idx + 1 < srcBufLen then
				lo = bit32.rshift(buffer.readu8(srcBuf, idx + 1), 8 - srcBitOff)
			end
			byte = bit32.bor(hi, lo)
		end

		if remaining < 8 then
			local unused = 8 - remaining
			byte = bit32.band(bit32.lshift(bit32.rshift(byte, unused), unused), 0xFF)
		end

		local curVal = buffer.readu8(out, outByte)
		buffer.writeu8(out, outByte, bit32.bor(curVal, bit32.rshift(byte, highBits)))

		local writtenHi = remaining
		if lowBits < remaining then
			writtenHi = lowBits
		end
		remaining -= writtenHi
		cursor += writtenHi
		if remaining == 0 then
			break
		end

		outByte += 1
		buffer.writeu8(out, outByte, bit32.band(bit32.lshift(byte, lowBits), 0xFF))
		local writtenLo = remaining
		if highBits < remaining then
			writtenLo = highBits
		end
		remaining -= writtenLo
		cursor += writtenLo
	end
	return cursor
end

local function bitArrayConcat(list: any): BitArray
	local items: { BitArray } = {}
	local count = 0
	local totalBits = 0
	local current = list
	while current ~= nil and current.rest ~= nil do
		local item: BitArray = current.first
		count += 1
		items[count] = item
		totalBits += item.bit_size
		current = current.rest
	end
	if count == 0 or totalBits == 0 then
		return EMPTY_BIT_ARRAY
	end
	if count == 1 then
		return items[1]
	end
	local out = buffer.create(math.floor((totalBits + 7) / 8))
	local cursor = 0
	for i = 1, count do
		local item = items[i]
		cursor = bitArrayAppendBits(out, cursor, item.buf, item.bit_offset, item.bit_size)
	end
	return setmetatable({
		buf = out,
		bit_size = totalBits,
		bit_offset = 0,
	}, BitArrayMeta) :: any
end

local B64_ALPHABET = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local B64_ENCODE: { [number]: number } = {}
local B64_DECODE: { [number]: number } = {}
for idx = 0, 63 do
	local code = string.byte(B64_ALPHABET, idx + 1)
	B64_ENCODE[idx] = code
	B64_DECODE[code] = idx
end

local function paddedLogicalByte(bits: BitArray, index: number, byteSize: number, trailing: number): number
	if index >= byteSize then
		return 0
	end
	local b = bitArrayByteAt(bits, index)
	if index == byteSize - 1 and trailing ~= 0 then
		local unused = 8 - trailing
		b = bit32.band(bit32.lshift(bit32.rshift(b, unused), unused), 0xFF)
	end
	return b
end

local function base64Encode(bits: BitArray, padding: boolean): string
	local byteSize = math.floor((bits.bit_size + 7) / 8)
	if byteSize == 0 then
		return ""
	end
	local trailing = bits.bit_size % 8
	local rem = byteSize % 3
	local extraChars = 0
	if rem ~= 0 then
		extraChars = rem + 1
	end
	local unpaddedLen = math.floor(byteSize / 3) * 4 + extraChars
	local paddedLen = math.ceil(byteSize / 3) * 4
	local outLen = unpaddedLen
	if padding then
		outLen = paddedLen
	end
	local out = buffer.create(outLen)

	local outIdx = 0
	for j = 0, byteSize - 1, 3 do
		local b0 = paddedLogicalByte(bits, j, byteSize, trailing)
		local b1 = paddedLogicalByte(bits, j + 1, byteSize, trailing)
		local b2 = paddedLogicalByte(bits, j + 2, byteSize, trailing)
		local triple = b0 * 65536 + b1 * 256 + b2

		buffer.writeu8(out, outIdx, B64_ENCODE[bit32.rshift(triple, 18)])
		buffer.writeu8(out, outIdx + 1, B64_ENCODE[bit32.band(bit32.rshift(triple, 12), 0x3F)])
		if outIdx + 2 < unpaddedLen then
			buffer.writeu8(out, outIdx + 2, B64_ENCODE[bit32.band(bit32.rshift(triple, 6), 0x3F)])
		elseif padding then
			buffer.writeu8(out, outIdx + 2, 61)
		end
		if outIdx + 3 < unpaddedLen then
			buffer.writeu8(out, outIdx + 3, B64_ENCODE[bit32.band(triple, 0x3F)])
		elseif padding then
			buffer.writeu8(out, outIdx + 3, 61)
		end
		outIdx += 4
	end
	return buffer.tostring(out)
end

local function base64Decode(encoded: string): any
	local rawLen = #encoded
	local chars: { number } = table.create(rawLen)
	local count = 0
	for i = 1, rawLen do
		local byte = string.byte(encoded, i)
		if byte ~= 32 and byte ~= 9 and byte ~= 10 and byte ~= 12 and byte ~= 13 then
			count += 1
			chars[count] = byte
		end
	end
	if count == 0 then
		return okResult(EMPTY_BIT_ARRAY)
	end
	if count % 4 == 1 then
		return ERROR_NIL
	end

	local dataLen = count
	if count % 4 == 0 and chars[dataLen] == 61 then
		dataLen -= 1
		if dataLen > 0 and chars[dataLen] == 61 then
			dataLen -= 1
		end
	end
	if dataLen % 4 == 1 then
		return ERROR_NIL
	end

	local rem = dataLen % 4
	local fullGroups = math.floor(dataLen / 4)
	local tailBytes = 0
	if rem == 2 then
		tailBytes = 1
	elseif rem == 3 then
		tailBytes = 2
	end
	local outLen = fullGroups * 3 + tailBytes
	local out = buffer.create(outLen)
	local outIdx = 0

	for g = 0, fullGroups - 1 do
		local base = g * 4
		local a = B64_DECODE[chars[base + 1]]
		local b = B64_DECODE[chars[base + 2]]
		local c = B64_DECODE[chars[base + 3]]
		local d = B64_DECODE[chars[base + 4]]
		if a == nil or b == nil or c == nil or d == nil then
			return ERROR_NIL
		end
		local triple = a * 262144 + b * 4096 + c * 64 + d
		buffer.writeu8(out, outIdx, bit32.rshift(triple, 16))
		buffer.writeu8(out, outIdx + 1, bit32.band(bit32.rshift(triple, 8), 0xFF))
		buffer.writeu8(out, outIdx + 2, bit32.band(triple, 0xFF))
		outIdx += 3
	end

	if rem == 2 then
		local base = fullGroups * 4
		local a = B64_DECODE[chars[base + 1]]
		local b = B64_DECODE[chars[base + 2]]
		if a == nil or b == nil then
			return ERROR_NIL
		end
		buffer.writeu8(out, outIdx, bit32.bor(bit32.lshift(a, 2), bit32.rshift(b, 4)))
	elseif rem == 3 then
		local base = fullGroups * 4
		local a = B64_DECODE[chars[base + 1]]
		local b = B64_DECODE[chars[base + 2]]
		local c = B64_DECODE[chars[base + 3]]
		if a == nil or b == nil or c == nil then
			return ERROR_NIL
		end
		buffer.writeu8(out, outIdx, bit32.bor(bit32.lshift(a, 2), bit32.rshift(b, 4)))
		buffer.writeu8(out, outIdx + 1, bit32.bor(bit32.lshift(bit32.band(b, 0x0F), 4), bit32.rshift(c, 2)))
	end

	return okResult(setmetatable({
		buf = out,
		bit_size = outLen * 8,
		bit_offset = 0,
	}, BitArrayMeta))
end

local HEX_ENCODE: { [number]: number } = {}
for idx = 0, 15 do
	HEX_ENCODE[idx] = string.byte(HEX_DIGITS, idx + 1)
end

local function base16Encode(bits: BitArray): string
	local byteSize = math.floor((bits.bit_size + 7) / 8)
	if byteSize == 0 then
		return ""
	end
	local trailing = bits.bit_size % 8
	local out = buffer.create(byteSize * 2)
	for i = 0, byteSize - 1 do
		local b = paddedLogicalByte(bits, i, byteSize, trailing)
		buffer.writeu8(out, i * 2, HEX_ENCODE[bit32.rshift(b, 4)])
		buffer.writeu8(out, i * 2 + 1, HEX_ENCODE[bit32.band(b, 0x0F)])
	end
	return buffer.tostring(out)
end

local function base16Decode(encoded: string): any
	local len = #encoded
	if len % 2 ~= 0 then
		return ERROR_NIL
	end
	if len == 0 then
		return okResult(EMPTY_BIT_ARRAY)
	end
	local byteLen = len / 2
	local out = buffer.create(byteLen)
	for i = 0, byteLen - 1 do
		local hi = hexDigitValue(string.byte(encoded, i * 2 + 1))
		local lo = hexDigitValue(string.byte(encoded, i * 2 + 2))
		if hi < 0 or lo < 0 then
			return ERROR_NIL
		end
		buffer.writeu8(out, i, hi * 16 + lo)
	end
	return okResult(setmetatable({
		buf = out,
		bit_size = byteLen * 8,
		bit_offset = 0,
	}, BitArrayMeta))
end

local function bitArrayToIntAndSize(bits: BitArray): { number }
	local trailing = bits.bit_size % 8
	local unused = 0
	if trailing ~= 0 then
		unused = 8 - trailing
	end
	return makeTuple(2, { bit32.rshift(bitArrayByteAt(bits, 0), unused), bits.bit_size })
end

local function bitArrayStartsWith(bits: BitArray, prefix: BitArray): boolean
	if prefix.bit_size > bits.bit_size then
		return false
	end
	local wholeBytes = math.floor(prefix.bit_size / 8)
	for i = 0, wholeBytes - 1 do
		if bitArrayByteAt(bits, i) ~= bitArrayByteAt(prefix, i) then
			return false
		end
	end
	local trailing = prefix.bit_size % 8
	if trailing ~= 0 then
		local unused = 8 - trailing
		if
			bit32.rshift(bitArrayByteAt(bits, wholeBytes), unused)
			~= bit32.rshift(bitArrayByteAt(prefix, wholeBytes), unused)
		then
			return false
		end
	end
	return true
end

return {
	bit_array_from_string = bitArrayFromString,
	bit_array_bit_size = bitArrayBitSize,
	bit_array_byte_size = bitArrayByteSize,
	bit_array_slice = bitArraySlice,
	bit_array_to_string = bitArrayToString,
	bit_array_concat = bitArrayConcat,
	base64_encode = base64Encode,
	base64_decode = base64Decode,
	base16_encode = base16Encode,
	base16_decode = base16Decode,
	bit_array_to_int_and_size = bitArrayToIntAndSize,
	bit_array_starts_with = bitArrayStartsWith,
}

--!strict

-- Bundled Luau runtime for gleam_stdlib core externals (numbers, IO, inspect, dynamic/decode).

local U32 = 4294967296
local I32_MIN = -2147483648
local I32_MAX = 2147483647
local MAX_SAFE_INT = 9007199254740991
local BASE_DIGITS = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ"

local VARIANT_META = table.freeze({ __gleam_kind = "variant" })
local ERROR_NIL: any = table.freeze(setmetatable({ Variant = "Error" }, VARIANT_META))
local OPTION_NONE: any = table.freeze(setmetatable({ Variant = "None" }, VARIANT_META))

local EMPTY_LIST_META = table.freeze({ __gleam_kind = "empty_list" })
local EMPTY_LIST: any = table.freeze(setmetatable({}, EMPTY_LIST_META))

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

local gleamStructuralEqual = require("./gleam_structural_equal")
local readGleamKind = gleamStructuralEqual.readGleamKind
local isEmptyList = gleamStructuralEqual.isEmptyList
local isNonEmptyList = gleamStructuralEqual.isNonEmptyList
local isProperConsList = gleamStructuralEqual.isProperConsList
local isPlainDenseArray = gleamStructuralEqual.isPlainDenseArray
local structuralEqual = gleamStructuralEqual.structuralEqual

local function okResult(value: any): any
	return setmetatable({ Variant = "Ok", value }, VARIANT_META)
end

local function errorResult(value: any): any
	return setmetatable({ Variant = "Error", value }, VARIANT_META)
end

local function optionSome(value: any): any
	return setmetatable({ Variant = "Some", value }, VARIANT_META)
end

local function isFiniteInteger(value: number): boolean
	return value == value and value ~= math.huge and value ~= -math.huge and math.floor(value) == value
end

local function isSafeInteger(value: number): boolean
	return isFiniteInteger(value) and math.abs(value) <= MAX_SAFE_INT
end

local function arrayToList(items: { any }, count: number, tail: any): any
	local list: any = tail
	for i = count, 1, -1 do
		list = { first = rawget(items, i), rest = list }
	end
	return list
end

-- Identity

local function identity(value: any): any
	return value
end

-- Int

local function parseInt(value: string): any
	if string.match(value, "^[+-]?%d+$") == nil then
		return ERROR_NIL
	end
	local parsed = tonumber(value)
	if parsed == nil then
		return ERROR_NIL
	end
	if parsed == 0 then
		parsed = 0
	end
	return okResult(parsed)
end

local function digitValue(byte: number): number
	if byte >= 48 and byte <= 57 then
		return byte - 48
	elseif byte >= 65 and byte <= 90 then
		return byte - 55
	elseif byte >= 97 and byte <= 122 then
		return byte - 87
	end
	return -1
end

local function intFromBaseString(str: string, base: number): any
	if base < 2 or base > 36 or math.floor(base) ~= base then
		return ERROR_NIL
	end
	local len = #str
	if len == 0 then
		return ERROR_NIL
	end
	local startIdx = 1
	local negative = false
	local firstByte = string.byte(str, 1)
	if firstByte == 45 then
		negative = true
		startIdx = 2
	end
	if startIdx > len then
		return ERROR_NIL
	end
	local acc = 0
	for i = startIdx, len do
		local digit = digitValue(string.byte(str, i))
		if digit < 0 or digit >= base then
			return ERROR_NIL
		end
		acc = acc * base + digit
	end
	if negative then
		acc = -acc
	end
	if acc == 0 then
		acc = 0
	end
	return okResult(acc)
end

local function intToString(n: number): string
	if n == 0 then
		return "0"
	end
	if isSafeInteger(n) then
		return string.format("%.0f", n)
	end
	return tostring(n)
end

local function intToBaseString(n: number, base: number): string
	if n == 0 then
		return "0"
	end
	local negative = n < 0
	local remaining = n
	if negative then
		remaining = -n
	end
	local digits: { string } = {}
	local count = 0
	while remaining > 0 do
		local rem = remaining % base
		count += 1
		digits[count] = string.sub(BASE_DIGITS, rem + 1, rem + 1)
		remaining = math.floor(remaining / base)
	end
	local totalLen = count
	if negative then
		totalLen += 1
	end
	local out = table.create(totalLen)
	local writeIdx = 1
	if negative then
		out[writeIdx] = "-"
		writeIdx += 1
	end
	for i = count, 1, -1 do
		out[writeIdx] = digits[i]
		writeIdx += 1
	end
	return table.concat(out)
end

local function toSigned32(unsignedValue: number): number
	if unsignedValue >= 2147483648 then
		return unsignedValue - U32
	end
	return unsignedValue
end

local function toUnsigned32(signedValue: number): number
	if signedValue < 0 then
		return signedValue + U32
	end
	return signedValue
end

local function bitwiseBinary(x: number, y: number, op: (number, number) -> number): number
	if x >= I32_MIN and x <= I32_MAX and y >= I32_MIN and y <= I32_MAX then
		return toSigned32(op(toUnsigned32(x), toUnsigned32(y)))
	end
	local xHi = math.floor(x / U32)
	local xLo = x - xHi * U32
	local yHi = math.floor(y / U32)
	local yLo = y - yHi * U32
	local hi = toSigned32(op(toUnsigned32(xHi), toUnsigned32(yHi)))
	local lo = op(xLo, yLo)
	return hi * U32 + lo
end

local function bitwiseAnd(x: number, y: number): number
	return bitwiseBinary(x, y, bit32.band)
end

local function bitwiseOr(x: number, y: number): number
	return bitwiseBinary(x, y, bit32.bor)
end

local function bitwiseExclusiveOr(x: number, y: number): number
	return bitwiseBinary(x, y, bit32.bxor)
end

local function bitwiseNot(x: number): number
	if x >= I32_MIN and x <= I32_MAX then
		return toSigned32(bit32.bnot(toUnsigned32(x)))
	end
	local xHi = math.floor(x / U32)
	local xLo = x - xHi * U32
	local hi = toSigned32(bit32.bnot(toUnsigned32(xHi)))
	local lo = bit32.bnot(xLo)
	return hi * U32 + lo
end

local bitwiseShiftLeft: (x: number, y: number) -> number

local function bitwiseShiftRight(x: number, y: number): number
	if y == 0 then
		return x
	end
	if y < 0 then
		return bitwiseShiftLeft(x, -y)
	end
	if y >= 1024 then
		if x < 0 then
			return -1
		end
		return 0
	end
	local result = math.floor(x / (2 ^ y))
	if result == 0 then
		return 0
	end
	return result
end

bitwiseShiftLeft = function(x: number, y: number): number
	if y == 0 then
		return x
	end
	if x == 0 then
		return 0
	end
	if y < 0 then
		return bitwiseShiftRight(x, -y)
	end
	local result = x * (2 ^ y)
	if result == 0 then
		return 0
	end
	return result
end

-- Float

local function parseFloat(value: string): any
	if
		string.match(value, "^[+-]?%d+%.%d+$") == nil
		and string.match(value, "^[+-]?%d+%.%d+[eE][+-]?%d+$") == nil
	then
		return ERROR_NIL
	end
	local parsed = tonumber(value)
	if parsed == nil then
		return ERROR_NIL
	end
	return okResult(parsed)
end

local function floatToString(value: number): string
	if value ~= value then
		return "//js(NaN)"
	end
	if value == math.huge then
		return "//js(Infinity)"
	end
	if value == -math.huge then
		return "//js(-Infinity)"
	end
	if value == 0 then
		return "0.0"
	end
	local raw = tostring(value)
	local mantissa, expSign, expDigits = string.match(raw, "^([^eE]+)[eE]([+-]?)(%d+)$")
	if mantissa ~= nil and expSign ~= nil and expDigits ~= nil then
		if string.find(mantissa, ".", 1, true) == nil then
			mantissa = mantissa .. ".0"
		end
		local signOut = ""
		if expSign == "-" then
			signOut = "-"
		end
		local expNumber = tonumber(expDigits) or 0
		return mantissa .. "e" .. signOut .. tostring(expNumber)
	end
	if string.find(raw, ".", 1, true) == nil then
		return raw .. ".0"
	end
	return raw
end

local function floatCeiling(value: number): number
	return math.ceil(value)
end

local function floatFloor(value: number): number
	return math.floor(value)
end

local function floatRound(value: number): number
	local intPart, fracPart = math.modf(value)
	if value >= 0 then
		if fracPart >= 0.5 then
			return intPart + 1
		end
		if intPart == 0 then
			return 0
		end
		return intPart
	end
	if fracPart < -0.5 then
		return intPart - 1
	end
	if intPart == 0 then
		return 0
	end
	return intPart
end

local function floatTruncate(value: number): number
	local intPart = math.modf(value)
	if intPart == 0 then
		return 0
	end
	return intPart
end

local function floatPower(base: number, exponent: number): number
	return base ^ exponent
end

local function randomUniform(): number
	local value = math.random()
	while value >= 1.0 do
		value = math.random()
	end
	return value
end

local function floatLog(x: number): number
	return math.log(x)
end

local function floatExp(x: number): number
	return math.exp(x)
end

-- BitArray representation shared with inspect and dynamic decoding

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

local function inspectBitArray(bits: BitArray): string
	local bitSize = bits.bit_size
	if bitSize == 0 then
		return "<<>>"
	end
	local byteSize = math.floor((bitSize + 7) / 8)
	local parts: { string } = table.create(byteSize)
	local trailing = bitSize % 8
	for i = 0, byteSize - 1 do
		local b = bitArrayByteAt(bits, i)
		if i == byteSize - 1 and trailing ~= 0 then
			parts[i + 1] = tostring(bit32.rshift(b, 8 - trailing)) .. ":size(" .. tostring(trailing) .. ")"
		else
			parts[i + 1] = tostring(b)
		end
	end
	return "<<" .. table.concat(parts, ", ") .. ">>"
end

-- IO

local function ioPrint(str: string): nil
	print(str)
	return nil
end

local function ioPrintError(str: string): nil
	if type(warn) == "function" then
		warn(str)
	else
		print(str)
	end
	return nil
end

-- Inspect

local function inspectString(str: string): string
	local parts: { string } = { '"' }
	local count = 1
	for _, cp in utf8.codes(str) do
		count += 1
		if cp == 0x0A then
			parts[count] = "\\n"
		elseif cp == 0x0D then
			parts[count] = "\\r"
		elseif cp == 0x09 then
			parts[count] = "\\t"
		elseif cp == 0x0C then
			parts[count] = "\\f"
		elseif cp == 0x5C then
			parts[count] = "\\\\"
		elseif cp == 0x22 then
			parts[count] = '\\"'
		elseif cp < 0x20 or (cp >= 0x7F and cp < 0xA0) then
			parts[count] = string.format("\\u{%04X}", cp)
		else
			parts[count] = utf8.char(cp)
		end
	end
	count += 1
	parts[count] = '"'
	return table.concat(parts)
end

local inspectValue: (value: any, shape: any, seen: { [any]: boolean }) -> string

-- A variants shape is { "variants", variant... } and each variant is
-- { name, fieldCount, key1, shape1, key2, shape2, ... }, where a key is a
-- field label or the position of an unlabelled field.
local function findVariantShape(shape: any, name: string): any
	for i = 2, #shape do
		local variant = shape[i]
		if type(variant) == "table" and variant[1] == name then
			return variant
		end
	end
	return nil
end

-- Without a shape the field order of labelled fields is unknown, so unlabelled
-- fields print by position, with Nil for a position a Nil field left empty,
-- and labelled fields follow by label.
local function inspectUnshapedVariant(name: string, value: any, seen: { [any]: boolean }): string
	local lastPosition = 0
	local labels: { string } = {}
	for key in next, value do
		if type(key) == "number" then
			lastPosition = math.max(lastPosition, key)
		elseif key ~= "Variant" then
			table.insert(labels, key)
		end
	end
	table.sort(labels)
	local fields: { string } = {}
	for position = 1, lastPosition do
		table.insert(fields, inspectValue(rawget(value, position), nil, seen))
	end
	for _, label in labels do
		table.insert(fields, label .. ": " .. inspectValue(rawget(value, label), nil, seen))
	end
	if #fields == 0 then
		return name
	end
	return name .. "(" .. table.concat(fields, ", ") .. ")"
end

local function inspectList(list: any, elementShape: any, seen: { [any]: boolean }): string
	local listParts: { string } = {}
	local charParts: { string }? = {}
	local count = 0
	local cells: { any } = {}
	local cellCount = 0
	local current: any = list

	while current ~= nil and not isEmptyList(current) do
		if type(current) ~= "table" or getmetatable(current) ~= nil or rawget(current, "rest") == nil then
			count += 1
			listParts[count] = inspectValue(current, nil, seen)
			charParts = nil
			break
		end
		if seen[current] then
			count += 1
			listParts[count] = "//js(circular reference)"
			charParts = nil
			break
		end
		seen[current] = true
		cellCount += 1
		cells[cellCount] = current

		local element = rawget(current, "first")
		count += 1
		listParts[count] = inspectValue(element, elementShape, seen)

		if charParts ~= nil then
			if type(element) == "number" and isFiniteInteger(element) and element >= 32 and element <= 126 then
				charParts[count] = string.char(element)
			else
				charParts = nil
			end
		end

		current = rawget(current, "rest")
	end

	for i = 1, cellCount do
		seen[cells[i]] = nil
	end

	if charParts ~= nil and count > 0 then
		return 'charlist.from_string("' .. table.concat(charParts) .. '")'
	end
	return "[" .. table.concat(listParts, ", ") .. "]"
end

inspectValue = function(value: any, shape: any, seen: { [any]: boolean }): string
	local head: any = nil
	if shape ~= nil then
		head = shape[1]
	end
	if value == true then
		return "True"
	end
	if value == false then
		return "False"
	end
	if value == nil then
		return "Nil"
	end
	local kind = type(value)
	if kind == "string" then
		return inspectString(value)
	end
	if kind == "number" then
		if isSafeInteger(value) then
			return intToString(value)
		end
		return floatToString(value)
	end
	if kind == "function" then
		local args: { string } = {}
		if debug ~= nil and debug.info ~= nil then
			local arity = debug.info(value, "a")
			if type(arity) == "number" then
				for i = 1, arity do
					if i <= 26 then
						args[i] = string.char(96 + i)
					else
						args[i] = "a" .. tostring(i)
					end
				end
			end
		end
		return "//fn(" .. table.concat(args, ", ") .. ") { ... }"
	end
	if kind ~= "table" then
		return "//luau(" .. tostring(value) .. ")"
	end

	local mt = getmetatable(value)
	local isVariant = false
	if mt ~= nil then
		local gleamKind = readGleamKind(mt)
		if gleamKind == "empty_list" then
			return "[]"
		end
		if gleamKind == "utf_codepoint" then
			return "//utfcodepoint(" .. utf8.char(value.value) .. ")"
		end
		if gleamKind == "bit_array" then
			return inspectBitArray(value)
		end
		if gleamKind == "variant" then
			isVariant = true
		else
			if seen[value] then
				return "//js(circular reference)"
			end
			seen[value] = true
			local printed: string
			if gleamKind == "dict" then
				local entries: { string } = {}
				local entryCount = 0
				local foldDict = rawget(mt, "__gleam_dict_fold")
				foldDict(value, nil, function(_acc: any, k: any, v: any): any
					entryCount += 1
					entries[entryCount] = "#(" .. inspectValue(k, nil, seen) .. ", " .. inspectValue(v, nil, seen) .. ")"
					return nil
				end)
				printed = "dict.from_list([" .. table.concat(entries, ", ") .. "])"
			elseif gleamKind == "array" then
				local len = rawget(value, "__gleam_len")
				local items = rawget(value, "__gleam_items")
				local elems: { string } = table.create(len)
				for i = 1, len do
					elems[i] = inspectValue(rawget(items, i), nil, seen)
				end
				printed = "#(" .. table.concat(elems, ", ") .. ")"
			elseif gleamKind == "tuple" then
				local tupleLen = rawget(mt, "__gleam_len")
				local elems: { string } = table.create(tupleLen)
				for i = 1, tupleLen do
					local elemShape: any = nil
					if type(head) == "number" then
						elemShape = shape[i + 1]
					end
					elems[i] = inspectValue(rawget(value, i), elemShape, seen)
				end
				printed = "#(" .. table.concat(elems, ", ") .. ")"
			else
				printed = "//luau(" .. tostring(value) .. ")"
			end
			seen[value] = nil
			return printed
		end
	end

	if not isVariant and (head == "list" or isProperConsList(value)) then
		local elementShape: any = nil
		if head == "list" then
			elementShape = shape[2]
		end
		return inspectList(value, elementShape, seen)
	end

	if seen[value] then
		return "//js(circular reference)"
	end
	seen[value] = true

	local printed: string
	local tag = rawget(value, "Variant")
	local variant: any = nil
	if head == "variants" and type(tag) == "string" then
		variant = findVariantShape(shape, tag)
	end
	if type(tag) == "string" and (isVariant or variant ~= nil) then
		if variant ~= nil then
			local variantName: string = variant[1]
			local arity: number = variant[2]
			if arity == 0 then
				printed = variantName
			else
				local fields: { string } = {}
				for i = 1, arity do
					fields[i] = inspectValue(rawget(value, variant[i * 2 + 1]), variant[i * 2 + 2], seen)
				end
				printed = variantName .. "(" .. table.concat(fields, ", ") .. ")"
			end
		else
			printed = inspectUnshapedVariant(tag, value, seen)
		end
	else
		if type(head) == "number" then
			local elems: { string } = table.create(head)
			for i = 1, head do
				elems[i] = inspectValue(rawget(value, i), shape[i + 1], seen)
			end
			printed = "#(" .. table.concat(elems, ", ") .. ")"
		else
			local isDense, denseLen = isPlainDenseArray(value)
			if isDense then
				local elems: { string } = table.create(denseLen)
				for i = 1, denseLen do
					elems[i] = inspectValue(rawget(value, i), nil, seen)
				end
				printed = "#(" .. table.concat(elems, ", ") .. ")"
			else
				local fields: { string } = {}
				local fieldCount = 0
				for k, v in next, value do
					fieldCount += 1
					fields[fieldCount] = inspectValue(k, nil, seen) .. ": " .. inspectValue(v, nil, seen)
				end
				table.sort(fields)
				printed = "//luau({ " .. table.concat(fields, ", ") .. " })"
			end
		end
	end

	seen[value] = nil
	return printed
end

local function inspect(value: any, shape: any): string
	return inspectValue(value, shape, {})
end

-- Dynamic & Decode

local ArrayMeta = table.freeze({
	__gleam_kind = "array",
	__eq = function(left: any, right: any): boolean
		return structuralEqual(left, right)
	end,
})

local function listToArray(list: any): any
	local items: { any } = {}
	local count = 0
	local current = list
	while type(current) == "table" and not isEmptyList(current) and rawget(current, "rest") ~= nil do
		count += 1
		items[count] = rawget(current, "first")
		current = rawget(current, "rest")
	end
	return setmetatable({ __gleam_items = items, __gleam_len = count }, ArrayMeta)
end

local function classifyDynamic(data: any): string
	if data == nil then
		return "Nil"
	end
	local kind = type(data)
	if kind == "string" then
		return "String"
	end
	if kind == "boolean" then
		return "Bool"
	end
	if kind == "number" then
		if isFiniteInteger(data) then
			return "Int"
		end
		return "Float"
	end
	if kind == "table" then
		local mt = getmetatable(data)
		if mt ~= nil then
			local gleamKind = readGleamKind(mt)
			if gleamKind == "empty_list" then
				return "List"
			elseif gleamKind == "dict" then
				return "Dict"
			elseif gleamKind == "bit_array" then
				return "BitArray"
			elseif gleamKind == "array" or gleamKind == "tuple" then
				return "Array"
			elseif gleamKind == "utf_codepoint" then
				return "UtfCodepoint"
			elseif gleamKind == "variant" then
				return "CustomType"
			end
			return "Table"
		end
		if isProperConsList(data) then
			return "List"
		end
		return "Table"
	end
	return string.upper(string.sub(kind, 1, 1)) .. string.sub(kind, 2)
end

local function isNull(data: any): boolean
	return data == nil
end

local function isString(data: any): boolean
	return type(data) == "string"
end

local function isBool(data: any): boolean
	return type(data) == "boolean"
end

local function isInt(data: any): boolean
	return type(data) == "number" and isFiniteInteger(data)
end

local function isFloat(data: any): boolean
	return type(data) == "number"
end

local function keyToString(key: any): string
	if type(key) == "string" then
		return key
	end
	if type(key) == "number" then
		if isFiniteInteger(key) then
			return intToString(key)
		end
		return floatToString(key)
	end
	return "<" .. classifyDynamic(key) .. ">"
end

-- The variants of `gleam/dynamic/decode.Lookup`.
local LOOKUP_MISSING: any = table.freeze(setmetatable({ Variant = "Missing" }, VARIANT_META))
local LOOKUP_INVALID_INDEX: any = table.freeze(setmetatable({ Variant = "InvalidIndex" }, VARIANT_META))
local LOOKUP_INVALID_KEY: any = table.freeze(setmetatable({ Variant = "InvalidKey" }, VARIANT_META))

local function lookupFound(value: any): any
	return setmetatable({ Variant = "Found", value = value }, VARIANT_META)
end

local function invalidLookup(keyIsInt: boolean): any
	if keyIsInt then
		return LOOKUP_INVALID_INDEX
	end
	return LOOKUP_INVALID_KEY
end

local function lookupField(data: any, key: any): any
	local keyIsInt = type(key) == "number" and isFiniteInteger(key)
	if type(data) == "table" then
		local metatable = getmetatable(data)
		if metatable ~= nil then
			local gleamKind = readGleamKind(metatable)
			if gleamKind == "empty_list" or gleamKind == "variant" then
				return invalidLookup(keyIsInt)
			end
			if gleamKind == "dict" then
				local getDict = rawget(metatable, "__gleam_dict_get")
				local result = getDict(data, key)
				if result.Variant == "Ok" then
					return lookupFound(result[1])
				end
				return LOOKUP_MISSING
			end
			if gleamKind == "array" then
				if keyIsInt then
					if key >= 0 and key < data.__gleam_len then
						return lookupFound(rawget(data.__gleam_items, key + 1))
					end
					return LOOKUP_MISSING
				end
				return LOOKUP_INVALID_KEY
			end
			if gleamKind == "tuple" then
				if keyIsInt then
					local tupleLen = rawget(metatable, "__gleam_len")
					if key >= 0 and key < tupleLen then
						return lookupFound(rawget(data, key + 1))
					end
					return LOOKUP_MISSING
				end
				return LOOKUP_INVALID_KEY
			end
			return invalidLookup(keyIsInt)
		end

		if isProperConsList(data) then
			if keyIsInt and key >= 0 and key < 8 then
				local i = 0
				local current: any = data
				while not isEmptyList(current) do
					if i == key then
						return lookupFound(rawget(current, "first"))
					end
					current = rawget(current, "rest")
					i += 1
				end
				return LOOKUP_INVALID_INDEX
			end
			return invalidLookup(keyIsInt)
		end

		if key ~= nil then
			if keyIsInt and key >= 0 and isPlainDenseArray(data) then
				local shifted = rawget(data, key + 1)
				if shifted ~= nil then
					return lookupFound(shifted)
				end
				return LOOKUP_MISSING
			end
			local direct = rawget(data, key)
			if direct ~= nil then
				return lookupFound(direct)
			end
		end
		return LOOKUP_MISSING
	end

	return invalidLookup(keyIsInt)
end

local function decodeErrorList(expected: string, data: any, emptyList: any): any
	return {
		first = setmetatable(
			{ Variant = "DecodeError", expected = expected, found = classifyDynamic(data), path = emptyList },
			VARIANT_META
		),
		rest = emptyList,
	}
end

local function listDecodeError(data: any, emptyList: any): { any }
	return makeTuple(2, { emptyList, decodeErrorList("List", data, emptyList) })
end

local function prefixListErrors(prefixErrors: (string, any) -> any, layer: { any }, indexText: string): any
	return prefixErrors(indexText, layer[2])
end

local function pushLegacyListPath(pushPath: ({ any }, string) -> { any }, layer: { any }, indexText: string): any
	return pushPath(layer, indexText)[2]
end

local function decodeListWith<ErrorHandler>(
	data: any,
	decodeItem: (any) -> { any },
	errorFn: ErrorHandler,
	onElementError: (ErrorHandler, { any }, string) -> any,
	startIndex: number,
	emptyList: any
): { any }
	if data == nil then
		return listDecodeError(data, emptyList)
	end
	if isEmptyList(data) then
		return makeTuple(2, { emptyList, emptyList })
	end
	if type(data) ~= "table" then
		return listDecodeError(data, emptyList)
	end

	local metatable = getmetatable(data)
	local index = startIndex
	if metatable ~= nil then
		local gleamKind = readGleamKind(metatable)
		if gleamKind == "array" or gleamKind == "tuple" then
			local length: number
			local items: { any }
			if gleamKind == "tuple" then
				length = rawget(metatable, "__gleam_len")
				items = data
			else
				length = rawget(data, "__gleam_len")
				items = rawget(data, "__gleam_items")
			end
			local decoded: { any } = table.create(length)
			for i = 1, length do
				local element = rawget(items, i)
				local layer = decodeItem(element)
				local out = layer[1]
				local errors = layer[2]
				if isNonEmptyList(errors) then
					return makeTuple(2, { emptyList, onElementError(errorFn, layer, intToString(index)) })
				end
				decoded[i] = out
				index += 1
			end
			return makeTuple(2, { arrayToList(decoded, length, emptyList), emptyList })
		end
		return listDecodeError(data, emptyList)
	end

	if not isProperConsList(data) then
		return listDecodeError(data, emptyList)
	end

	local decoded: { any } = {}
	local count = 0
	local current: any = data
	while not isEmptyList(current) do
		local element = rawget(current, "first")
		local layer = decodeItem(element)
		local out = layer[1]
		local errors = layer[2]
		if isNonEmptyList(errors) then
			return makeTuple(2, { emptyList, onElementError(errorFn, layer, intToString(index)) })
		end
		count += 1
		decoded[count] = out
		index += 1
		current = rawget(current, "rest")
	end
	return makeTuple(2, { arrayToList(decoded, count, emptyList), emptyList })
end

local function decodeListV2(
	data: any,
	decodeItem: (any) -> { any },
	prefixErrors: (string, any) -> any
): { any }
	return decodeListWith(data, decodeItem, prefixErrors, prefixListErrors, 0, EMPTY_LIST)
end

local function coerceBitArray(data: any): BitArray?
	if type(data) == "table" then
		if readGleamKind(getmetatable(data)) == "bit_array" then
			return data :: BitArray
		end
	elseif type(data) == "buffer" then
		return setmetatable({
			buf = data,
			bit_size = buffer.len(data) * 8,
			bit_offset = 0,
		}, BitArrayMeta) :: any
	end
	return nil
end

local function decodeBitArrayV2(data: any): { any }
	local bits = coerceBitArray(data)
	if bits ~= nil then
		return makeTuple(2, { bits, EMPTY_LIST })
	end
	return makeTuple(2, { EMPTY_BIT_ARRAY, decodeErrorList("BitArray", data, EMPTY_LIST) })
end

local function decodeString(data: any): any
	if type(data) == "string" then
		return okResult(data)
	end
	return errorResult("")
end

local function decodeInt(data: any): any
	if type(data) == "number" and isFiniteInteger(data) then
		return okResult(data)
	end
	return errorResult(0)
end

local function decodeFloat(data: any): any
	if type(data) == "number" then
		return okResult(data)
	end
	return errorResult(0.0)
end

local function decodeIndex(data: any, key: any): any
	local result = lookupField(data, key)
	local tag = result.Variant
	if tag == "Found" then
		return okResult(optionSome(result.value))
	elseif tag == "Missing" then
		return okResult(OPTION_NONE)
	elseif tag == "InvalidIndex" then
		return errorResult("Indexable")
	elseif tag == "InvalidKey" then
		return errorResult("Dict")
	else
		error("unexpected lookupField variant: " .. tostring(tag))
	end
end

local function decodeList(
	data: any,
	decodeItem: (any) -> { any },
	pushPath: ({ any }, string) -> { any },
	startIndex: number,
	emptyList: any
): { any }
	return decodeListWith(data, decodeItem, pushPath, pushLegacyListPath, startIndex, emptyList)
end

local function decodeBitArray(data: any): any
	local bits = coerceBitArray(data)
	if bits ~= nil then
		return okResult(bits)
	end
	return errorResult(EMPTY_BIT_ARRAY)
end

return {
	identity = identity,
	-- Int
	parse_int = parseInt,
	int_from_base_string = intFromBaseString,
	to_string = intToString,
	int_to_base_string = intToBaseString,
	bitwise_and = bitwiseAnd,
	bitwise_not = bitwiseNot,
	bitwise_or = bitwiseOr,
	bitwise_exclusive_or = bitwiseExclusiveOr,
	bitwise_shift_left = bitwiseShiftLeft,
	bitwise_shift_right = bitwiseShiftRight,
	-- Float
	parse_float = parseFloat,
	float_to_string = floatToString,
	ceiling = floatCeiling,
	floor = floatFloor,
	round = floatRound,
	truncate = floatTruncate,
	power = floatPower,
	random_uniform = randomUniform,
	log = floatLog,
	exp = floatExp,
	-- Inspect
	inspect = inspect,
	-- IO
	print = ioPrint,
	print_error = ioPrintError,
	console_log = ioPrint,
	console_error = ioPrintError,
	-- Dynamic & Decode
	classify_dynamic = classifyDynamic,
	list_to_array = listToArray,
	is_null = isNull,
	is_string = isString,
	is_bool = isBool,
	is_int = isInt,
	is_float = isFloat,
	key_to_string = keyToString,
	lookup_field = lookupField,
	decode_list = decodeListV2,
	decode_bit_array = decodeBitArrayV2,
	index = decodeIndex,
	string = decodeString,
	int = decodeInt,
	float = decodeFloat,
	list = decodeList,
	bit_array = decodeBitArray,
}

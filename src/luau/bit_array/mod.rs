mod construct;
mod pattern;

use gleam_core::ast::Endianness;

const COMPILE_TIME_INT_MAX_BITS: u32 = 64;

pub(super) const BIT_ARRAY_EXPORTS: &[&str] = &[
    "gleam_bit_array_byte_at",
    "gleam_bit_array_codepoint_utf16",
    "gleam_bit_array_codepoint_utf32",
    "gleam_bit_array_codepoint_utf8",
    "gleam_bit_array_concat_segments",
    "gleam_bit_array_empty",
    "gleam_bit_array_from_bytes",
    "gleam_bit_array_is_finite",
    "gleam_bit_array_matches_bytes",
    "gleam_bit_array_sized_float",
    "gleam_bit_array_sized_int",
    "gleam_bit_array_slice",
    "gleam_bit_array_slice_to_float",
    "gleam_bit_array_slice_to_int",
    "gleam_bit_array_string_utf16",
    "gleam_bit_array_string_utf32",
];

pub(super) fn render_bit_array_runtime() -> &'static str {
    include_str!("bit_array_runtime.luau")
}

fn scale_by_unit(expression: String, unit: u8) -> String {
    if unit == 1 {
        return expression;
    }
    format!("(({expression}) * {unit})")
}

fn int_to_bytes(mut value: i128, size_bits: u32, endianness: Endianness) -> Option<Vec<u8>> {
    let Ok(byte_count) = usize::try_from(size_bits / 8) else {
        return None;
    };
    let mut bytes = Vec::with_capacity(byte_count);
    for _ in 0..byte_count {
        let low_byte = value.rem_euclid(256);
        let Ok(byte) = u8::try_from(low_byte) else {
            return None;
        };
        bytes.push(byte);
        value = value.div_euclid(256);
    }
    if endianness.is_big() {
        bytes.reverse();
    }
    Some(bytes)
}

#[derive(Clone, Copy)]
enum IntSignedness {
    Signed,
    Unsigned,
}

fn endianness_luau_flag(endianness: Endianness) -> &'static str {
    if endianness.is_big() {
        return "true";
    }
    "false"
}

const fn signedness_luau_flag(signedness: IntSignedness) -> &'static str {
    match signedness {
        IntSignedness::Signed => "true",
        IntSignedness::Unsigned => "false",
    }
}

fn quote_bytes(bytes: &[u8]) -> String {
    let mut out = String::with_capacity(bytes.len() + 2);
    out.push('"');
    for &byte in bytes {
        match byte {
            b'\\' => out.push_str("\\\\"),
            b'"' => out.push_str("\\\""),
            0x20..=0x7E => out.push(char::from(byte)),
            _ => {
                // Always 3 decimal digits so a following ASCII digit is never absorbed.
                out.push('\\');
                out.push(char::from(b'0' + (byte / 100)));
                out.push(char::from(b'0' + ((byte / 10) % 10)));
                out.push(char::from(b'0' + (byte % 10)));
            }
        }
    }
    out.push('"');
    out
}

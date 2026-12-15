use gleam_core::type_::Type;

use super::LIST_REST;
use super::variant_representation::VARIANT_TAG;

#[derive(Clone, Copy)]
pub(super) enum EqualityOperator {
    Equal,
    NotEqual,
}

impl EqualityOperator {
    pub(super) fn token(self) -> &'static str {
        match self {
            Self::Equal => "==",
            Self::NotEqual => "~=",
        }
    }

    pub(super) fn render_comparison(self, call: String) -> String {
        match self {
            Self::Equal => call,
            Self::NotEqual => format!("(not {call})"),
        }
    }
}

pub(super) fn has_scalar_equality(type_: &Type) -> bool {
    type_.is_int() || type_.is_float() || type_.is_bool() || type_.is_string() || type_.is_nil()
}

pub(super) fn render_value_equality(name: &str) -> String {
    format!(
        r#"local function {name}(left, right)
    while not rawequal(left, right) do
        if type(left) ~= "table" or type(right) ~= "table" then
            return left == right
        end
        local mt_left = getmetatable(left)
        local mt_right = getmetatable(right)
        if mt_left ~= nil or mt_right ~= nil then
            if mt_left ~= nil and mt_right ~= nil and mt_left.__gleam_kind == "bit_array" and mt_right.__gleam_kind == "bit_array" then
                return mt_left.__eq(left, right)
            end
            return left == right
        end
        if rawget(left, "{VARIANT_TAG}") ~= rawget(right, "{VARIANT_TAG}") then
            return false
        end

        local next_left, next_right
        for key, value in next, left do
            local other = rawget(right, key)
            if other == nil then
                return false
            end
            if not rawequal(value, other) then
                -- Reuse this frame for the list tail even when the head is a table.
                if type(value) == "table" and type(other) == "table"
                    and (next_left == nil or key == "{LIST_REST}") then
                    if next_left ~= nil and not {name}(next_left, next_right) then
                        return false
                    end
                    next_left, next_right = value, other
                elseif not {name}(value, other) then
                    return false
                end
            end
        end
        for key in next, right do
            if rawget(left, key) == nil then
                return false
            end
        end
        left, right = next_left, next_right
    end
    return true
end

"#
    )
}

use super::spec::YieldMode;
use crate::{
    luau::{
        syntax::{EMPTY_LIST, LIST_FIRST, LIST_REST, TUPLE_HELPER},
        variant_representation::{
            render_standard_variant_value, render_standard_variant_without_fields,
            render_variant_field_access, render_variant_name_check,
        },
    },
    variant_layout::{StandardVariant, VariantFieldKey},
};

/// The payload slot of `Some`, `Ok` and `Error`, their only and unlabelled field.
const STANDARD_PAYLOAD: VariantFieldKey<'static> = VariantFieldKey::Positional { position: 1 };

fn render_some(value: &str) -> String {
    render_standard_variant_value(StandardVariant::OptionSome, value)
}

fn render_none() -> String {
    render_standard_variant_without_fields(StandardVariant::OptionNone)
}

fn render_is_some(option: &str) -> String {
    render_variant_name_check(option, StandardVariant::OptionSome.into())
}

fn render_payload(variant: &str) -> String {
    render_variant_field_access(variant, STANDARD_PAYLOAD)
}

/// An operation on a Gleam `roblox/types.Array`. Each one stores Gleam's `Nil`, which is Luau
/// `nil`, as the array nil marker, and reads the marker back as `nil`, because a Luau array
/// cannot hold `nil`.
#[derive(Clone, Copy, Debug, PartialEq, Eq, PartialOrd, Ord)]
pub(in crate::luau) enum ArrayOperation {
    /// Copies a Gleam list into a new frozen array.
    FromList,
    /// Reads the element at a one-based position.
    Read,
    /// Replaces the element at a one-based position of an unfrozen copy.
    Write,
    /// Inserts an element at a one-based position of an unfrozen copy.
    Insert,
}

/// `ArrayNil` comes before `Array` so that a runtime, which declares its helpers in this order,
/// declares the marker before the array helpers that read it as an upvalue.
#[derive(Clone, Copy, PartialEq, Eq, PartialOrd, Ord)]
pub(in crate::luau) enum RobloxRuntimeHelper {
    /// The value a Gleam `Array` stores in place of `nil`.
    ArrayNil,
    Array(ArrayOperation),
    ToOption,
    FromOption,
    ArrayToList,
    ListToArray,
    OptionArrayToList,
    FromOptionListToArray,
    FreezeArray,
    OptionFreezeArray,
    PackTuple,
    Narrow,
    FindChildAs,
    WaitChildAs,
    PropertyChanged,
    Pcall,
    PcallYield,
    CellUpdate,
    CellTransition,
}

#[must_use]
pub(in crate::luau) const fn roblox_runtime_helper_name(
    helper: RobloxRuntimeHelper,
) -> &'static str {
    match helper {
        RobloxRuntimeHelper::ArrayNil => "gleam_roblox_array_nil",
        RobloxRuntimeHelper::Array(ArrayOperation::FromList) => "gleam_roblox_array_from_list",
        RobloxRuntimeHelper::Array(ArrayOperation::Read) => "gleam_roblox_array_read",
        RobloxRuntimeHelper::Array(ArrayOperation::Write) => "gleam_roblox_array_write",
        RobloxRuntimeHelper::Array(ArrayOperation::Insert) => "gleam_roblox_array_insert",
        RobloxRuntimeHelper::ToOption => "gleam_roblox_option",
        RobloxRuntimeHelper::FromOption => "gleam_roblox_from_option",
        RobloxRuntimeHelper::ArrayToList => "gleam_roblox_array_to_list",
        RobloxRuntimeHelper::ListToArray => "gleam_roblox_list_to_array",
        RobloxRuntimeHelper::OptionArrayToList => "gleam_roblox_option_array_to_list",
        RobloxRuntimeHelper::FromOptionListToArray => "gleam_roblox_from_option_list_to_array",
        RobloxRuntimeHelper::FreezeArray => "gleam_roblox_freeze_array",
        RobloxRuntimeHelper::OptionFreezeArray => "gleam_roblox_option_freeze_array",
        RobloxRuntimeHelper::PackTuple => "gleam_roblox_pack_tuple",
        RobloxRuntimeHelper::Narrow => "gleam_roblox_narrow",
        RobloxRuntimeHelper::FindChildAs => "gleam_roblox_find_child_as",
        RobloxRuntimeHelper::WaitChildAs => "gleam_roblox_wait_child_as",
        RobloxRuntimeHelper::PropertyChanged => "gleam_roblox_property_changed",
        RobloxRuntimeHelper::Pcall => "gleam_roblox_pcall",
        RobloxRuntimeHelper::PcallYield => "gleam_roblox_pcall_yield",
        RobloxRuntimeHelper::CellUpdate => "gleam_roblox_cell_update",
        RobloxRuntimeHelper::CellTransition => "gleam_roblox_cell_transition",
    }
}

#[derive(Clone, Copy)]
struct ChildLookupMethod {
    name: &'static str,
}

impl ChildLookupMethod {
    const FIND_FIRST_CHILD: Self = Self {
        name: "FindFirstChild",
    };
    const WAIT_FOR_CHILD: Self = Self {
        name: "WaitForChild",
    };
}

#[derive(Clone, Copy)]
struct CellCommit {
    commit_and_return: &'static str,
}

impl CellCommit {
    const UPDATE: Self = Self {
        commit_and_return: "    gleam_cell.value = gleam_result\n    return gleam_result\n",
    };
    const TRANSITION: Self = Self {
        commit_and_return: "    gleam_cell.value = gleam_result[1]\n    return gleam_result[2]\n",
    };
}

#[must_use]
pub(in crate::luau) fn render_roblox_runtime_function(helper: RobloxRuntimeHelper) -> String {
    let name = roblox_runtime_helper_name(helper);
    match helper {
        RobloxRuntimeHelper::ArrayNil => render_array_nil_marker(name),
        RobloxRuntimeHelper::Array(operation) => render_array_operation_helper(name, operation),
        RobloxRuntimeHelper::ToOption => render_option_helper(name),
        RobloxRuntimeHelper::FromOption => render_from_option_helper(name),
        RobloxRuntimeHelper::ArrayToList => render_array_to_list_helper(name),
        RobloxRuntimeHelper::ListToArray => render_list_to_array_helper(name),
        RobloxRuntimeHelper::OptionArrayToList => render_option_array_to_list_helper(name),
        RobloxRuntimeHelper::FromOptionListToArray => render_from_option_list_to_array_helper(name),
        RobloxRuntimeHelper::FreezeArray => render_freeze_array_helper(name),
        RobloxRuntimeHelper::OptionFreezeArray => render_option_freeze_array_helper(name),
        RobloxRuntimeHelper::PackTuple => format!(
            concat!(
                "local function {name}(gleam_len, ...)\n",
                "    if gleam_len == nil then\n",
                "        gleam_len = select(\"#\", ...)\n",
                "    end\n",
                "    return {tuple_helper}(gleam_len, {{ ... }})\n",
                "end\n\n",
            ),
            name = name,
            tuple_helper = TUPLE_HELPER,
        ),
        RobloxRuntimeHelper::Narrow => render_narrow_helper(name),
        RobloxRuntimeHelper::FindChildAs => {
            render_child_narrow_helper(name, ChildLookupMethod::FIND_FIRST_CHILD)
        }
        RobloxRuntimeHelper::WaitChildAs => {
            render_child_narrow_helper(name, ChildLookupMethod::WAIT_FOR_CHILD)
        }
        RobloxRuntimeHelper::PropertyChanged => render_property_changed_helper(name),
        RobloxRuntimeHelper::Pcall => render_pcall_helper(name, YieldMode::Synchronous),
        RobloxRuntimeHelper::PcallYield => render_pcall_helper(name, YieldMode::Yielding),
        RobloxRuntimeHelper::CellUpdate => render_cell_helper(name, CellCommit::UPDATE),
        RobloxRuntimeHelper::CellTransition => render_cell_helper(name, CellCommit::TRANSITION),
    }
}

#[must_use]
fn render_option_helper(name: &str) -> String {
    format!(
        concat!(
            "local function {name}(gleam_value)\n",
            "    if gleam_value == nil then\n",
            "        return {none}\n",
            "    end\n",
            "    return {some}\n",
            "end\n\n",
        ),
        name = name,
        none = render_none(),
        some = render_some("gleam_value"),
    )
}

#[must_use]
fn render_from_option_helper(name: &str) -> String {
    format!(
        concat!(
            "local function {name}(gleam_option)\n",
            "    if {is_some} then\n",
            "        return {payload}\n",
            "    end\n",
            "    return nil\n",
            "end\n\n",
        ),
        name = name,
        is_some = render_is_some("gleam_option"),
        payload = render_payload("gleam_option"),
    )
}

#[must_use]
fn render_array_to_list_helper(name: &str) -> String {
    format!(
        concat!(
            "local function {name}(gleam_array)\n",
            "    local gleam_list = {empty}\n",
            "    for gleam_index = #gleam_array, 1, -1 do\n",
            "        gleam_list = {{ {first} = gleam_array[gleam_index], {rest} = gleam_list }}\n",
            "    end\n",
            "    return gleam_list\n",
            "end\n\n",
        ),
        name = name,
        empty = EMPTY_LIST,
        first = LIST_FIRST,
        rest = LIST_REST,
    )
}

#[must_use]
fn render_list_to_array_helper(name: &str) -> String {
    format!(
        concat!(
            "local function {name}(gleam_list)\n",
            "    local gleam_array = {{}}\n",
            "    local gleam_current = gleam_list\n",
            "    local gleam_index = 1\n",
            "    while gleam_current.{rest} ~= nil do\n",
            "        gleam_array[gleam_index] = gleam_current.{first}\n",
            "        gleam_current = gleam_current.{rest}\n",
            "        gleam_index += 1\n",
            "    end\n",
            "    return gleam_array\n",
            "end\n\n",
        ),
        name = name,
        first = LIST_FIRST,
        rest = LIST_REST,
    )
}

#[must_use]
fn render_option_array_to_list_helper(name: &str) -> String {
    format!(
        concat!(
            "local function {name}(gleam_array)\n",
            "    if gleam_array == nil then\n",
            "        return {none}\n",
            "    end\n",
            "    local gleam_list = {empty}\n",
            "    for gleam_index = #gleam_array, 1, -1 do\n",
            "        gleam_list = {{ {first} = gleam_array[gleam_index], {rest} = gleam_list }}\n",
            "    end\n",
            "    return {some}\n",
            "end\n\n",
        ),
        name = name,
        none = render_none(),
        some = render_some("gleam_list"),
        empty = EMPTY_LIST,
        first = LIST_FIRST,
        rest = LIST_REST,
    )
}

#[must_use]
fn render_from_option_list_to_array_helper(name: &str) -> String {
    format!(
        concat!(
            "local function {name}(gleam_option)\n",
            "    if not ({is_some}) then\n",
            "        return nil\n",
            "    end\n",
            "    local gleam_array = {{}}\n",
            "    local gleam_current = {payload}\n",
            "    local gleam_index = 1\n",
            "    while gleam_current.{rest} ~= nil do\n",
            "        gleam_array[gleam_index] = gleam_current.{first}\n",
            "        gleam_current = gleam_current.{rest}\n",
            "        gleam_index += 1\n",
            "    end\n",
            "    return gleam_array\n",
            "end\n\n",
        ),
        name = name,
        is_some = render_is_some("gleam_option"),
        payload = render_payload("gleam_option"),
        first = LIST_FIRST,
        rest = LIST_REST,
    )
}

/// Freezes an array Roblox handed over so it can be a Gleam `Array` in place, without a copy.
/// A table that is already frozen stays as it is, because freezing it again is an error.
#[must_use]
fn render_freeze_array_helper(name: &str) -> String {
    format!(
        concat!(
            "local function {name}(gleam_array)\n",
            "    if not table.isfrozen(gleam_array) then\n",
            "        table.freeze(gleam_array)\n",
            "    end\n",
            "    return gleam_array\n",
            "end\n\n",
        ),
        name = name,
    )
}

/// Reads a Roblox array that may be `nil` as an `Option` of a frozen Gleam `Array`.
#[must_use]
fn render_option_freeze_array_helper(name: &str) -> String {
    format!(
        concat!(
            "local function {name}(gleam_array)\n",
            "    if gleam_array == nil then\n",
            "        return {none}\n",
            "    end\n",
            "    if not table.isfrozen(gleam_array) then\n",
            "        table.freeze(gleam_array)\n",
            "    end\n",
            "    return {some}\n",
            "end\n\n",
        ),
        name = name,
        none = render_none(),
        some = render_some("gleam_array"),
    )
}

/// A frozen empty table is equal only to itself, so no Gleam value an array holds can be
/// mistaken for the marker. The shared runtime module declares it once for every module.
#[must_use]
fn render_array_nil_marker(name: &str) -> String {
    format!("local {name} = table.freeze({{}})\n\n")
}

/// The Luau statement that turns `nil` in `variable` into the array nil marker before it is
/// written into an array.
#[must_use]
fn render_store_array_element(variable: &str) -> String {
    format!(
        "if {variable} == nil then {variable} = {marker} end",
        marker = roblox_runtime_helper_name(RobloxRuntimeHelper::ArrayNil),
    )
}

#[must_use]
fn render_array_operation_helper(name: &str, operation: ArrayOperation) -> String {
    match operation {
        ArrayOperation::FromList => format!(
            concat!(
                "local function {name}(gleam_list)\n",
                "    local gleam_array = {{}}\n",
                "    local gleam_current = gleam_list\n",
                "    local gleam_index = 1\n",
                "    while gleam_current.{rest} ~= nil do\n",
                "        local gleam_value = gleam_current.{first}\n",
                "        {store}\n",
                "        gleam_array[gleam_index] = gleam_value\n",
                "        gleam_current = gleam_current.{rest}\n",
                "        gleam_index += 1\n",
                "    end\n",
                "    return table.freeze(gleam_array)\n",
                "end\n\n",
            ),
            name = name,
            first = LIST_FIRST,
            rest = LIST_REST,
            store = render_store_array_element("gleam_value"),
        ),
        ArrayOperation::Read => format!(
            concat!(
                "local function {name}(gleam_array, gleam_position)\n",
                "    local gleam_value = gleam_array[gleam_position]\n",
                "    if gleam_value == {marker} then\n",
                "        return nil\n",
                "    end\n",
                "    return gleam_value\n",
                "end\n\n",
            ),
            name = name,
            marker = roblox_runtime_helper_name(RobloxRuntimeHelper::ArrayNil),
        ),
        ArrayOperation::Write => format!(
            concat!(
                "local function {name}(gleam_draft, gleam_position, gleam_value)\n",
                "    {store}\n",
                "    gleam_draft[gleam_position] = gleam_value\n",
                "    return gleam_draft\n",
                "end\n\n",
            ),
            name = name,
            store = render_store_array_element("gleam_value"),
        ),
        ArrayOperation::Insert => format!(
            concat!(
                "local function {name}(gleam_draft, gleam_position, gleam_value)\n",
                "    {store}\n",
                "    table.insert(gleam_draft, gleam_position, gleam_value)\n",
                "end\n\n",
            ),
            name = name,
            store = render_store_array_element("gleam_value"),
        ),
    }
}

#[must_use]
fn render_narrow_helper(name: &str) -> String {
    format!(
        concat!(
            "local function {name}(gleam_instance, gleam_class_name)\n",
            "    if gleam_instance ~= nil and gleam_instance:IsA(gleam_class_name) then\n",
            "        return {some}\n",
            "    end\n",
            "    return {none}\n",
            "end\n\n",
        ),
        name = name,
        some = render_some("gleam_instance"),
        none = render_none(),
    )
}

#[must_use]
fn render_child_narrow_helper(name: &str, lookup: ChildLookupMethod) -> String {
    format!(
        concat!(
            "local function {name}(gleam_parent, gleam_name, gleam_class_name)\n",
            "    local gleam_child = gleam_parent:{method}(gleam_name)\n",
            "    if gleam_child ~= nil and gleam_child:IsA(gleam_class_name) then\n",
            "        return {some}\n",
            "    end\n",
            "    return {none}\n",
            "end\n\n",
        ),
        name = name,
        method = lookup.name,
        some = render_some("gleam_child"),
        none = render_none(),
    )
}

#[must_use]
fn render_property_changed_helper(name: &str) -> String {
    format!(
        concat!(
            "local function {name}(gleam_instance, gleam_property, gleam_notify)\n",
            "    return (gleam_instance:GetPropertyChangedSignal(gleam_property):Connect(function()\n",
            "        gleam_notify(gleam_instance[gleam_property])\n",
            "    end))\n",
            "end\n\n",
        ),
        name = name,
    )
}

#[must_use]
fn render_pcall_helper(name: &str, yield_mode: YieldMode) -> String {
    let call = match yield_mode {
        YieldMode::Synchronous => "pcall(gleam_fn)",
        YieldMode::Yielding => "pcall(gleam_fn, nil)",
    };
    format!(
        concat!(
            "local function {name}(gleam_fn)\n",
            "    local gleam_ok, gleam_value = {call}\n",
            "    if gleam_ok then\n",
            "        return {ok}\n",
            "    end\n",
            "    return {error}\n",
            "end\n\n",
        ),
        name = name,
        call = call,
        ok = render_standard_variant_value(StandardVariant::ResultOk, "gleam_value"),
        error =
            render_standard_variant_value(StandardVariant::ResultError, "tostring(gleam_value)",),
    )
}

#[must_use]
fn render_cell_helper(name: &str, commit: CellCommit) -> String {
    format!(
        concat!(
            "local function {name}(gleam_cell, gleam_reducer, ...)\n",
            "    if gleam_cell.state ~= \"idle\" then\n",
            "        gleam_cell.state = \"aborted\"\n",
            "        error(\"Store reducer attempted a re-entrant update on the same store\")\n",
            "    end\n",
            "    local gleam_coroutine = coroutine.create(gleam_reducer)\n",
            "    gleam_cell.state = \"active\"\n",
            "    local gleam_ok, gleam_result = coroutine.resume(gleam_coroutine, gleam_cell.value, ...)\n",
            "    if coroutine.status(gleam_coroutine) == \"suspended\" then\n",
            "        gleam_cell.state = \"idle\"\n",
            "        if type(task) == \"table\" and type(task.cancel) == \"function\" then\n",
            "            task.cancel(gleam_coroutine)\n",
            "        else\n",
            "            coroutine.close(gleam_coroutine)\n",
            "        end\n",
            "        error(\"Store reducer attempted to yield; move yielding work into a post-commit effect\")\n",
            "    end\n",
            "    local gleam_aborted = gleam_cell.state == \"aborted\"\n",
            "    gleam_cell.state = \"idle\"\n",
            "    if not gleam_ok then\n",
            "        error(gleam_result, 0)\n",
            "    end\n",
            "    if gleam_aborted then\n",
            "        error(\"Store reducer attempted a re-entrant update on the same store\")\n",
            "    end\n",
            "{commit_and_return}",
            "end\n\n",
        ),
        name = name,
        commit_and_return = commit.commit_and_return,
    )
}

use crate::luau::{EMPTY_LIST, LIST_FIRST, LIST_REST, variant_representation::VARIANT_TAG};

#[derive(Clone, Copy, PartialEq, Eq, PartialOrd, Ord)]
pub(in crate::luau) enum RobloxRuntimeHelper {
    Option,
    FromOption,
    ArrayToList,
    ListToArray,
    OptionArrayToList,
    FromOptionListToArray,
    PackTuple,
    Narrow,
    FindChildAs,
    WaitChildAs,
    PropertyChanged,
}

impl RobloxRuntimeHelper {
    #[must_use]
    pub(in crate::luau) fn name(self) -> &'static str {
        match self {
            Self::Option => "gleam_roblox_option",
            Self::FromOption => "gleam_roblox_from_option",
            Self::ArrayToList => "gleam_roblox_array_to_list",
            Self::ListToArray => "gleam_roblox_list_to_array",
            Self::OptionArrayToList => "gleam_roblox_option_array_to_list",
            Self::FromOptionListToArray => "gleam_roblox_from_option_list_to_array",
            Self::PackTuple => "gleam_roblox_pack_tuple",
            Self::Narrow => "gleam_roblox_narrow",
            Self::FindChildAs => "gleam_roblox_find_child_as",
            Self::WaitChildAs => "gleam_roblox_wait_child_as",
            Self::PropertyChanged => "gleam_roblox_property_changed",
        }
    }
}

#[derive(Clone, Copy)]
enum ChildLookupMethod {
    FindFirstChild,
    WaitForChild,
}

impl ChildLookupMethod {
    #[must_use]
    fn method_name(self) -> &'static str {
        match self {
            Self::FindFirstChild => "FindFirstChild",
            Self::WaitForChild => "WaitForChild",
        }
    }
}

#[must_use]
pub(in crate::luau) fn render_roblox_runtime_function(
    helper: RobloxRuntimeHelper,
    name: &str,
) -> String {
    match helper {
        RobloxRuntimeHelper::Option => render_option_helper(name),
        RobloxRuntimeHelper::FromOption => render_from_option_helper(name),
        RobloxRuntimeHelper::ArrayToList => render_array_to_list_helper(name),
        RobloxRuntimeHelper::ListToArray => render_list_to_array_helper(name),
        RobloxRuntimeHelper::OptionArrayToList => render_option_array_to_list_helper(name),
        RobloxRuntimeHelper::FromOptionListToArray => render_from_option_list_to_array_helper(name),
        RobloxRuntimeHelper::PackTuple => {
            format!("local function {name}(...)\n    return {{ ... }}\nend\n\n")
        }
        RobloxRuntimeHelper::Narrow => render_narrow_helper(name),
        RobloxRuntimeHelper::FindChildAs => {
            render_child_narrow_helper(name, ChildLookupMethod::FindFirstChild)
        }
        RobloxRuntimeHelper::WaitChildAs => {
            render_child_narrow_helper(name, ChildLookupMethod::WaitForChild)
        }
        RobloxRuntimeHelper::PropertyChanged => render_property_changed_helper(name),
    }
}

#[must_use]
fn render_option_helper(name: &str) -> String {
    format!(
        concat!(
            "local function {name}(gleam_value)\n",
            "    if gleam_value == nil then\n",
            "        return {{ {tag} = 1 }}\n",
            "    end\n",
            "    return {{ {tag} = 0, gleam_value }}\n",
            "end\n\n",
        ),
        name = name,
        tag = VARIANT_TAG,
    )
}

#[must_use]
fn render_from_option_helper(name: &str) -> String {
    format!(
        concat!(
            "local function {name}(gleam_option)\n",
            "    if gleam_option.{tag} == 0 then\n",
            "        return gleam_option[1]\n",
            "    end\n",
            "    return nil\n",
            "end\n\n",
        ),
        name = name,
        tag = VARIANT_TAG,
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
            "    while gleam_current ~= {empty} do\n",
            "        gleam_array[gleam_index] = gleam_current.{first}\n",
            "        gleam_current = gleam_current.{rest}\n",
            "        gleam_index += 1\n",
            "    end\n",
            "    return gleam_array\n",
            "end\n\n",
        ),
        name = name,
        empty = EMPTY_LIST,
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
            "        return {{ {tag} = 1 }}\n",
            "    end\n",
            "    local gleam_list = {empty}\n",
            "    for gleam_index = #gleam_array, 1, -1 do\n",
            "        gleam_list = {{ {first} = gleam_array[gleam_index], {rest} = gleam_list }}\n",
            "    end\n",
            "    return {{ {tag} = 0, gleam_list }}\n",
            "end\n\n",
        ),
        name = name,
        tag = VARIANT_TAG,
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
            "    if gleam_option.{tag} ~= 0 then\n",
            "        return nil\n",
            "    end\n",
            "    local gleam_array = {{}}\n",
            "    local gleam_current = gleam_option[1]\n",
            "    local gleam_index = 1\n",
            "    while gleam_current ~= {empty} do\n",
            "        gleam_array[gleam_index] = gleam_current.{first}\n",
            "        gleam_current = gleam_current.{rest}\n",
            "        gleam_index += 1\n",
            "    end\n",
            "    return gleam_array\n",
            "end\n\n",
        ),
        name = name,
        tag = VARIANT_TAG,
        empty = EMPTY_LIST,
        first = LIST_FIRST,
        rest = LIST_REST,
    )
}

#[must_use]
fn render_narrow_helper(name: &str) -> String {
    format!(
        concat!(
            "local function {name}(gleam_instance, gleam_class_name)\n",
            "    if gleam_instance ~= nil and gleam_instance:IsA(gleam_class_name) then\n",
            "        return {{ {tag} = 0, gleam_instance }}\n",
            "    end\n",
            "    return {{ {tag} = 1 }}\n",
            "end\n\n",
        ),
        name = name,
        tag = VARIANT_TAG,
    )
}

#[must_use]
fn render_child_narrow_helper(name: &str, lookup: ChildLookupMethod) -> String {
    format!(
        concat!(
            "local function {name}(gleam_parent, gleam_name, gleam_class_name)\n",
            "    local gleam_child = gleam_parent:{method}(gleam_name)\n",
            "    if gleam_child ~= nil and gleam_child:IsA(gleam_class_name) then\n",
            "        return {{ {tag} = 0, gleam_child }}\n",
            "    end\n",
            "    return {{ {tag} = 1 }}\n",
            "end\n\n",
        ),
        name = name,
        method = lookup.method_name(),
        tag = VARIANT_TAG,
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

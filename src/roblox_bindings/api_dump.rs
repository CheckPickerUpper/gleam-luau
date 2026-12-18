use std::fmt;

use serde::{Deserialize, de::IgnoredAny};

/// Top-level Roblox Studio `Full-API-Dump.json` document.
#[derive(Debug, Deserialize)]
#[serde(rename_all = "PascalCase")]
pub(super) struct ApiDump {
    /// All Roblox classes declared in the dump.
    pub(super) classes: Vec<ApiClass>,
    /// All Roblox enums declared in the dump.
    pub(super) enums: Vec<ApiEnum>,
}

/// One Roblox class descriptor from `Full-API-Dump.json`.
#[derive(Debug, Deserialize)]
#[serde(rename_all = "PascalCase")]
pub(super) struct ApiClass {
    /// `PascalCase` Roblox class name, such as `BasePart` or `Workspace`.
    pub(super) name: String,
    /// Direct superclass name, or `<<<ROOT>>>` for `Object`.
    pub(super) superclass: String,
    /// Members declared directly on this class.
    #[serde(default)]
    pub(super) members: Vec<ApiMember>,
    /// Metadata flags and annotations attached to this class.
    #[serde(default)]
    pub(super) tags: Vec<ApiTag>,
}

/// A known string tag flag in a Roblox API dump.
#[derive(Clone, Debug, PartialEq, Eq, Deserialize, strum::EnumString)]
#[serde(from = "String")]
pub(super) enum ApiFlag {
    /// Member, class, enum, or enum item is deprecated.
    Deprecated,
    /// Class cannot be constructed with `Instance.new`.
    NotCreatable,
    /// Class is a singleton Roblox service.
    Service,
    /// Member is hidden from Studio editors and normal scripts.
    Hidden,
    /// Member is not accessible from Luau scripts.
    NotScriptable,
    /// Property cannot be written from scripts.
    ReadOnly,
    /// Method yields the current Luau coroutine.
    Yields,
    /// Method may yield the current Luau coroutine.
    CanYield,
    /// Any other string tag present in the API dump.
    #[strum(disabled)]
    Other(String),
}

impl From<String> for ApiFlag {
    fn from(raw: String) -> Self {
        match raw.parse::<Self>() {
            Ok(flag) => flag,
            // strum's ParseError keeps no text, so this arm keeps the tag word itself: a newer
            // dump may carry tags this list does not know.
            Err(strum::ParseError::VariantNotFound) => Self::Other(raw),
        }
    }
}

impl fmt::Display for ApiFlag {
    fn fmt(&self, formatter: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            Self::Deprecated => formatter.write_str("Deprecated"),
            Self::NotCreatable => formatter.write_str("NotCreatable"),
            Self::Service => formatter.write_str("Service"),
            Self::Hidden => formatter.write_str("Hidden"),
            Self::NotScriptable => formatter.write_str("NotScriptable"),
            Self::ReadOnly => formatter.write_str("ReadOnly"),
            Self::Yields => formatter.write_str("Yields"),
            Self::CanYield => formatter.write_str("CanYield"),
            Self::Other(raw) => formatter.write_str(raw),
        }
    }
}

/// A tag entry in a Roblox API dump, which is either a string flag or a metadata object.
#[derive(Debug, Deserialize)]
#[serde(untagged)]
pub(super) enum ApiTag {
    /// A string flag such as `NotCreatable`, `Service`, `Deprecated`, `ReadOnly`, or `Yields`.
    Flag(ApiFlag),
    /// A structured metadata entry such as `{"PreferredDescriptorName": ...}`.
    Metadata(IgnoredAny),
}

/// Security level required to access a Roblox API member.
#[derive(Clone, Debug, PartialEq, Eq, Deserialize, strum::EnumString)]
#[serde(from = "String")]
pub(super) enum SecurityLevel {
    /// Accessible from normal Luau scripts (`"None"` in the API dump).
    #[strum(serialize = "None")]
    Public,
    /// Restricted to elevated Roblox security contexts (such as `RobloxScriptSecurity`).
    #[strum(disabled)]
    Restricted(String),
}

impl From<String> for SecurityLevel {
    fn from(raw: String) -> Self {
        match raw.parse::<Self>() {
            Ok(level) => level,
            // strum's ParseError keeps no text, so this arm keeps the level's name itself: every
            // security level other than `None` is restricted, whatever the dump calls it.
            Err(strum::ParseError::VariantNotFound) => Self::Restricted(raw),
        }
    }
}

impl fmt::Display for SecurityLevel {
    fn fmt(&self, formatter: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            Self::Public => formatter.write_str("None"),
            Self::Restricted(raw) => formatter.write_str(raw),
        }
    }
}

/// Security level attached to a Roblox API member.
#[derive(Debug, Deserialize)]
#[serde(untagged)]
pub(super) enum ApiSecurity {
    /// A single security level shared by all operations on the member.
    Uniform(SecurityLevel),
    /// Separate read and write security levels for properties.
    Split {
        /// Security level required to read the property.
        #[serde(rename = "Read")]
        read: SecurityLevel,
        /// Security level required to write the property.
        #[serde(rename = "Write")]
        write: SecurityLevel,
    },
}

/// Return type of a Roblox function or callback, which may return one value or multiple values.
#[derive(Debug, Deserialize)]
#[serde(untagged)]
pub(super) enum ApiReturnType {
    /// A single return value.
    Single(ApiValueType),
    /// A Luau multi-return tuple of values.
    Multiple(Vec<ApiValueType>),
}

/// Category of a Roblox API type reference.
#[derive(Clone, Debug, PartialEq, Eq, Deserialize, strum::EnumString)]
#[serde(from = "String")]
pub(super) enum ApiTypeCategory {
    /// Primitive Luau/Roblox type such as `string`, `bool`, `int`, or `float`.
    Primitive,
    /// Group container such as `Instances`, `Objects`, or `Array`.
    Group,
    /// Built-in Roblox `DataType` such as `Vector3`, `CFrame`, or `Color3`.
    DataType,
    /// Roblox class reference such as `Instance`, `BasePart`, or `Player`.
    Class,
    /// Roblox enum reference such as `Material` or `KeyCode`.
    Enum,
    /// Any unrecognized category present in a newer API dump.
    #[strum(disabled)]
    Other(String),
}

impl From<String> for ApiTypeCategory {
    fn from(raw: String) -> Self {
        match raw.parse::<Self>() {
            Ok(category) => category,
            // strum's ParseError keeps no text, so this arm keeps the category word itself: a
            // newer dump may carry categories this list does not know.
            Err(strum::ParseError::VariantNotFound) => Self::Other(raw),
        }
    }
}

impl fmt::Display for ApiTypeCategory {
    fn fmt(&self, formatter: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            Self::Primitive => formatter.write_str("Primitive"),
            Self::Group => formatter.write_str("Group"),
            Self::DataType => formatter.write_str("DataType"),
            Self::Class => formatter.write_str("Class"),
            Self::Enum => formatter.write_str("Enum"),
            Self::Other(raw) => formatter.write_str(raw),
        }
    }
}

/// A Roblox type reference carrying its category and name.
#[derive(Clone, Debug, Deserialize)]
#[serde(rename_all = "PascalCase")]
pub(super) struct ApiValueType {
    /// Type category parsed from the dump.
    pub(super) category: ApiTypeCategory,
    /// Raw type name, optionally ending with `?` for nullable values.
    pub(super) name: String,
}

/// One parameter of a Roblox function, event, or callback.
#[derive(Debug, Deserialize)]
#[serde(rename_all = "PascalCase")]
pub(super) struct ApiParameter {
    /// Parameter name from the Roblox API dump.
    pub(super) name: String,
    /// Parameter type descriptor.
    #[serde(rename = "Type")]
    pub(super) value_type: ApiValueType,
}

/// One member declared on a Roblox class.
#[derive(Debug, Deserialize)]
#[serde(tag = "MemberType")]
pub(super) enum ApiMember {
    /// A readable and/or writable property.
    Property {
        /// Property name as exposed in Luau.
        #[serde(rename = "Name")]
        name: String,
        /// Property value type.
        #[serde(rename = "ValueType")]
        value_type: ApiValueType,
        /// Read and write security requirements.
        #[serde(rename = "Security")]
        security: ApiSecurity,
        /// Tags such as `ReadOnly`, `Hidden`, `NotScriptable`, or `Deprecated`.
        #[serde(default, rename = "Tags")]
        tags: Vec<ApiTag>,
    },
    /// A callable method on an instance.
    Function {
        /// Method name as exposed in Luau.
        #[serde(rename = "Name")]
        name: String,
        /// Ordered method parameters.
        #[serde(default, rename = "Parameters")]
        parameters: Vec<ApiParameter>,
        /// Single or multi-return type, or omitted for `Nil`.
        #[serde(default, rename = "ReturnType")]
        return_type: Option<ApiReturnType>,
        /// Security level required to invoke the method.
        #[serde(rename = "Security")]
        security: ApiSecurity,
        /// Tags such as `Yields`, `CanYield`, `Hidden`, `NotScriptable`, or `Deprecated`.
        #[serde(default, rename = "Tags")]
        tags: Vec<ApiTag>,
    },
    /// An `RBXScriptSignal` event on an instance.
    Event {
        /// Event name as exposed in Luau.
        #[serde(rename = "Name")]
        name: String,
        /// Ordered payload parameters delivered when the event fires.
        #[serde(default, rename = "Parameters")]
        parameters: Vec<ApiParameter>,
        /// Security level required to connect or wait on the event.
        #[serde(rename = "Security")]
        security: ApiSecurity,
        /// Tags such as `Hidden`, `NotScriptable`, or `Deprecated`.
        #[serde(default, rename = "Tags")]
        tags: Vec<ApiTag>,
    },
    /// A settable callback property on an instance.
    Callback {
        /// Callback name as exposed in Luau.
        #[serde(rename = "Name")]
        name: String,
        /// Ordered parameters passed into the callback.
        #[serde(default, rename = "Parameters")]
        parameters: Vec<ApiParameter>,
        /// Single or multi-return type expected from the callback.
        #[serde(default, rename = "ReturnType")]
        return_type: Option<ApiReturnType>,
        /// Security level required to assign the callback.
        #[serde(rename = "Security")]
        security: ApiSecurity,
        /// Tags such as `Hidden`, `NotScriptable`, or `Deprecated`.
        #[serde(default, rename = "Tags")]
        tags: Vec<ApiTag>,
    },
}

/// One Roblox enum descriptor from `Full-API-Dump.json`.
#[derive(Debug, Deserialize)]
#[serde(rename_all = "PascalCase")]
pub(super) struct ApiEnum {
    /// `PascalCase` Roblox enum name, such as `Material` or `PartType`.
    pub(super) name: String,
    /// Members belonging to this enum.
    #[serde(default)]
    pub(super) items: Vec<ApiEnumItem>,
    /// Tags attached to this enum.
    #[serde(default)]
    pub(super) tags: Vec<ApiTag>,
}

/// One item within a Roblox enum.
#[derive(Debug, Deserialize)]
#[serde(rename_all = "PascalCase")]
pub(super) struct ApiEnumItem {
    /// Enum item name as exposed under `Enum.<EnumName>.<ItemName>`.
    pub(super) name: String,
    /// Tags attached to this enum item.
    #[serde(default)]
    pub(super) tags: Vec<ApiTag>,
}

/// Read/write accessibility of a public Roblox property.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) enum PropertyAccess {
    /// Neither readable nor writable from normal scripts.
    Inaccessible,
    /// Readable only.
    ReadOnly,
    /// Writable only.
    WriteOnly,
    /// Both readable and writable.
    ReadWrite,
}

/// Returns whether a tag list contains the given API flag.
#[must_use]
pub(super) fn has_flag(tags: &[ApiTag], target: &ApiFlag) -> bool {
    tags.iter().any(|tag| match tag {
        ApiTag::Flag(flag) => flag == target,
        ApiTag::Metadata(_) => false,
    })
}

#[must_use]
fn is_excluded_member_tags(tags: &[ApiTag]) -> bool {
    tags.iter().any(|tag| match tag {
        ApiTag::Flag(ApiFlag::Deprecated | ApiFlag::Hidden | ApiFlag::NotScriptable) => true,
        ApiTag::Flag(
            ApiFlag::NotCreatable
            | ApiFlag::Service
            | ApiFlag::ReadOnly
            | ApiFlag::Yields
            | ApiFlag::CanYield
            | ApiFlag::Other(_),
        )
        | ApiTag::Metadata(_) => false,
    })
}

/// Classifies public script access to a property from its security and tags.
#[must_use]
pub(super) fn classify_property_access(security: &ApiSecurity, tags: &[ApiTag]) -> PropertyAccess {
    if is_excluded_member_tags(tags) {
        return PropertyAccess::Inaccessible;
    }
    let readable = is_public_read(security);
    let writable = is_public_write(security) && !has_flag(tags, &ApiFlag::ReadOnly);
    match (readable, writable) {
        (true, true) => PropertyAccess::ReadWrite,
        (true, false) => PropertyAccess::ReadOnly,
        (false, true) => PropertyAccess::WriteOnly,
        (false, false) => PropertyAccess::Inaccessible,
    }
}

/// Returns whether a non-property member is callable from normal scripts.
#[must_use]
pub(super) fn is_public_member(security: &ApiSecurity, tags: &[ApiTag]) -> bool {
    if is_excluded_member_tags(tags) {
        return false;
    }
    match security {
        ApiSecurity::Uniform(level) => is_public_level(level),
        ApiSecurity::Split { read, write } => is_public_level(read) && is_public_level(write),
    }
}

/// Returns whether a Roblox method can yield the current Luau coroutine.
#[must_use]
pub(super) fn member_yields(tags: &[ApiTag]) -> bool {
    tags.iter().any(|tag| match tag {
        ApiTag::Flag(ApiFlag::Yields | ApiFlag::CanYield) => true,
        ApiTag::Flag(
            ApiFlag::Deprecated
            | ApiFlag::NotCreatable
            | ApiFlag::Service
            | ApiFlag::Hidden
            | ApiFlag::NotScriptable
            | ApiFlag::ReadOnly
            | ApiFlag::Other(_),
        )
        | ApiTag::Metadata(_) => false,
    })
}

#[must_use]
fn is_public_level(level: &SecurityLevel) -> bool {
    match level {
        SecurityLevel::Public => true,
        SecurityLevel::Restricted(_) => false,
    }
}

#[must_use]
fn is_public_read(security: &ApiSecurity) -> bool {
    let level = match security {
        ApiSecurity::Uniform(level) | ApiSecurity::Split { read: level, .. } => level,
    };
    is_public_level(level)
}

#[must_use]
fn is_public_write(security: &ApiSecurity) -> bool {
    let level = match security {
        ApiSecurity::Uniform(level) | ApiSecurity::Split { write: level, .. } => level,
    };
    is_public_level(level)
}

/// Built-in Roblox `DataType` names that map to special Gleam types or canonical aliases.
#[derive(Clone, Copy)]
pub(super) enum BuiltinDataType {
    /// `Instances` or `Objects` list of Roblox instances.
    InstanceList,
    /// `RBXScriptSignal` carrying dynamic values.
    SignalVariant,
    /// `RBXScriptConnection` handle.
    Connection,
    /// Native Luau function value.
    LuauFunction,
    /// Native Luau buffer value.
    LuauBuffer,
    /// Legacy alias for another canonical Roblox `DataType` name.
    Alias(&'static str),
}

/// Classifies a Roblox `DataType` name when it maps to a built-in type or alias.
#[must_use]
pub(super) fn classify_builtin_datatype(name: &str) -> Option<BuiltinDataType> {
    match name {
        "Instances" | "Objects" => Some(BuiltinDataType::InstanceList),
        "RBXScriptSignal" => Some(BuiltinDataType::SignalVariant),
        "RBXScriptConnection" => Some(BuiltinDataType::Connection),
        "Function" => Some(BuiltinDataType::LuauFunction),
        "buffer" => Some(BuiltinDataType::LuauBuffer),
        "CoordinateFrame" => Some(BuiltinDataType::Alias("CFrame")),
        "Rect2D" => Some(BuiltinDataType::Alias("Rect")),
        _ => None,
    }
}

/// Strips a trailing `?` nullability marker from an API dump type name.
#[must_use]
pub(super) fn strip_optional_suffix(name: &str) -> &str {
    match name.strip_suffix('?') {
        Some(stripped) => stripped,
        None => name,
    }
}

/// Returns the raw Roblox name of an API member.
#[must_use]
pub(super) fn api_member_name(member: &ApiMember) -> &str {
    match member {
        ApiMember::Property { name, .. }
        | ApiMember::Function { name, .. }
        | ApiMember::Event { name, .. }
        | ApiMember::Callback { name, .. } => name.as_str(),
    }
}

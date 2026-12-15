use crate::LuauRefusal;

const LUAU_KEYWORDS: &[&str] = &[
    "and", "break", "do", "else", "elseif", "end", "false", "for", "function", "if", "in", "local",
    "nil", "not", "or", "repeat", "return", "then", "true", "until", "while",
];

#[derive(Clone, Copy)]
pub(in crate::luau) struct IntrinsicDeclaration<'module> {
    pub(in crate::luau) specifier: &'module str,
    pub(in crate::luau) target: &'module str,
    pub(in crate::luau) arity: usize,
}

#[derive(Clone, Copy)]
pub(in crate::luau) struct IndexedIntrinsic<'module> {
    pub(super) directive: &'module str,
    pub(super) intrinsic: RobloxIntrinsic<'module>,
}

pub(in crate::luau) enum IntrinsicParseOutcome<'module> {
    NotAnIntrinsic,
    Intrinsic(IndexedIntrinsic<'module>),
    Invalid(LuauRefusal),
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) enum MethodReturn {
    Direct,
    Option,
    List,
    Tuple,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) enum YieldMode {
    Synchronous,
    Yielding,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) enum EventWaitReturn {
    Direct,
    Tuple,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) enum TaskSpawnFunction {
    Spawn,
    Defer,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) enum PropertyIntrinsic<'module> {
    Get { name: &'module str },
    GetOption { name: &'module str },
    GetList { name: &'module str },
    Set { name: &'module str },
    SetOption { name: &'module str },
    CallbackSet { name: &'module str },
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) enum ZeroArityIntrinsic<'module> {
    InstanceNew {
        class_name: &'module str,
    },
    GetService {
        service_name: &'module str,
    },
    Global {
        name: &'module str,
    },
    EnumItem {
        enum_name: &'module str,
        item_name: &'module str,
    },
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) enum NarrowingIntrinsic {
    Narrow,
    FindChildAs,
    WaitChildAs,
    FindChildWhichIsA,
    FindAncestorWhichIsA,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) enum CellIntrinsic {
    New,
    Get,
    Set,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) enum OperatorIntrinsic {
    Add,
    Subtract,
    Multiply,
    Divide,
    Negate,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) struct GlobalCallTarget<'module> {
    pub(super) namespace: Option<&'module str>,
    pub(super) function: &'module str,
}

impl GlobalCallTarget<'_> {
    #[must_use]
    pub(super) fn render_path(self) -> String {
        match self.namespace {
            Some(namespace) => format!("{namespace}.{}", self.function),
            None => self.function.to_owned(),
        }
    }
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) enum RobloxIntrinsic<'module> {
    Property(PropertyIntrinsic<'module>),
    Method {
        name: &'module str,
        return_kind: MethodReturn,
        yield_mode: YieldMode,
    },
    ZeroArity(ZeroArityIntrinsic<'module>),
    GlobalCall {
        target: GlobalCallTarget<'module>,
        yield_mode: YieldMode,
    },
    TaskSpawn {
        function: TaskSpawnFunction,
    },
    TaskDelay,
    EventConnect {
        name: &'module str,
    },
    EventOnce {
        name: &'module str,
    },
    EventWait {
        name: &'module str,
        return_kind: EventWaitReturn,
    },
    PropertyChangedConnect {
        name: &'module str,
    },
    SignalConnect,
    SignalOnce,
    SignalWait,
    Narrowing(NarrowingIntrinsic),
    Cell(CellIntrinsic),
    Operator(OperatorIntrinsic),
}

#[derive(Clone, Copy)]
pub(super) enum YieldPosition {
    None,
    Leading,
    Trailing,
}

#[derive(Clone, Copy)]
pub(super) enum IntrinsicStatementForm {
    ExpressionOnly,
    Statement,
    NilMutation,
}

#[must_use]
pub(super) fn yield_position(intrinsic: RobloxIntrinsic<'_>) -> YieldPosition {
    match intrinsic {
        RobloxIntrinsic::GlobalCall {
            yield_mode: YieldMode::Yielding,
            ..
        } => YieldPosition::Leading,
        RobloxIntrinsic::Method {
            yield_mode: YieldMode::Yielding,
            ..
        }
        | RobloxIntrinsic::EventWait { .. }
        | RobloxIntrinsic::SignalWait
        | RobloxIntrinsic::Narrowing(NarrowingIntrinsic::WaitChildAs) => YieldPosition::Trailing,
        RobloxIntrinsic::Property(_)
        | RobloxIntrinsic::Method {
            yield_mode: YieldMode::Synchronous,
            ..
        }
        | RobloxIntrinsic::ZeroArity(_)
        | RobloxIntrinsic::GlobalCall {
            yield_mode: YieldMode::Synchronous,
            ..
        }
        | RobloxIntrinsic::TaskSpawn { .. }
        | RobloxIntrinsic::TaskDelay
        | RobloxIntrinsic::EventConnect { .. }
        | RobloxIntrinsic::EventOnce { .. }
        | RobloxIntrinsic::PropertyChangedConnect { .. }
        | RobloxIntrinsic::SignalConnect
        | RobloxIntrinsic::SignalOnce
        | RobloxIntrinsic::Narrowing(
            NarrowingIntrinsic::Narrow
            | NarrowingIntrinsic::FindChildAs
            | NarrowingIntrinsic::FindChildWhichIsA
            | NarrowingIntrinsic::FindAncestorWhichIsA,
        )
        | RobloxIntrinsic::Cell(_)
        | RobloxIntrinsic::Operator(_) => YieldPosition::None,
    }
}

#[must_use]
pub(super) fn statement_form(intrinsic: RobloxIntrinsic<'_>) -> IntrinsicStatementForm {
    match intrinsic {
        RobloxIntrinsic::Property(
            PropertyIntrinsic::Set { .. }
            | PropertyIntrinsic::SetOption { .. }
            | PropertyIntrinsic::CallbackSet { .. },
        )
        | RobloxIntrinsic::Cell(CellIntrinsic::Set) => IntrinsicStatementForm::NilMutation,
        RobloxIntrinsic::Method { .. }
        | RobloxIntrinsic::ZeroArity(
            ZeroArityIntrinsic::InstanceNew { .. } | ZeroArityIntrinsic::GetService { .. },
        )
        | RobloxIntrinsic::GlobalCall { .. }
        | RobloxIntrinsic::TaskSpawn { .. }
        | RobloxIntrinsic::TaskDelay
        | RobloxIntrinsic::EventConnect { .. }
        | RobloxIntrinsic::EventOnce { .. }
        | RobloxIntrinsic::EventWait { .. }
        | RobloxIntrinsic::PropertyChangedConnect { .. }
        | RobloxIntrinsic::SignalConnect
        | RobloxIntrinsic::SignalOnce
        | RobloxIntrinsic::SignalWait
        | RobloxIntrinsic::Narrowing(_) => IntrinsicStatementForm::Statement,
        RobloxIntrinsic::Property(
            PropertyIntrinsic::Get { .. }
            | PropertyIntrinsic::GetOption { .. }
            | PropertyIntrinsic::GetList { .. },
        )
        | RobloxIntrinsic::ZeroArity(
            ZeroArityIntrinsic::Global { .. } | ZeroArityIntrinsic::EnumItem { .. },
        )
        | RobloxIntrinsic::Cell(CellIntrinsic::New | CellIntrinsic::Get)
        | RobloxIntrinsic::Operator(_) => IntrinsicStatementForm::ExpressionOnly,
    }
}

#[derive(Clone, Copy)]
enum ArityRule {
    Exact(usize),
    AtLeast(usize),
}

impl ArityRule {
    fn check(self, directive: &str, actual: usize) -> Result<(), LuauRefusal> {
        match self {
            Self::Exact(expected) if actual == expected => Ok(()),
            Self::Exact(expected) => Err(LuauRefusal::InvalidRobloxIntrinsicArity {
                directive: directive.to_owned(),
                expected: format!("exact arity {expected}"),
                actual,
            }),
            Self::AtLeast(minimum) if actual >= minimum => Ok(()),
            Self::AtLeast(minimum) => Err(LuauRefusal::InvalidRobloxIntrinsicArity {
                directive: directive.to_owned(),
                expected: format!("at least {minimum} arguments"),
                actual,
            }),
        }
    }
}

struct ExactIntrinsicSpec {
    specifier: &'static str,
    target: &'static str,
    intrinsic: RobloxIntrinsic<'static>,
    arity: usize,
}

const EXACT_INTRINSICS: &[ExactIntrinsicSpec] = &[
    ExactIntrinsicSpec {
        specifier: "roblox:task_delay",
        target: "delay",
        intrinsic: RobloxIntrinsic::TaskDelay,
        arity: 2,
    },
    ExactIntrinsicSpec {
        specifier: "roblox:signal_connect",
        target: "Connect",
        intrinsic: RobloxIntrinsic::SignalConnect,
        arity: 2,
    },
    ExactIntrinsicSpec {
        specifier: "roblox:signal_once",
        target: "Once",
        intrinsic: RobloxIntrinsic::SignalOnce,
        arity: 2,
    },
    ExactIntrinsicSpec {
        specifier: "roblox:signal_wait",
        target: "Wait",
        intrinsic: RobloxIntrinsic::SignalWait,
        arity: 2,
    },
    ExactIntrinsicSpec {
        specifier: "roblox:narrow",
        target: "IsA",
        intrinsic: RobloxIntrinsic::Narrowing(NarrowingIntrinsic::Narrow),
        arity: 2,
    },
    ExactIntrinsicSpec {
        specifier: "roblox:find_child_as",
        target: "FindFirstChild",
        intrinsic: RobloxIntrinsic::Narrowing(NarrowingIntrinsic::FindChildAs),
        arity: 3,
    },
    ExactIntrinsicSpec {
        specifier: "roblox:wait_child_as",
        target: "WaitForChild",
        intrinsic: RobloxIntrinsic::Narrowing(NarrowingIntrinsic::WaitChildAs),
        arity: 4,
    },
    ExactIntrinsicSpec {
        specifier: "roblox:find_child_which_is_a",
        target: "FindFirstChildWhichIsA",
        intrinsic: RobloxIntrinsic::Narrowing(NarrowingIntrinsic::FindChildWhichIsA),
        arity: 3,
    },
    ExactIntrinsicSpec {
        specifier: "roblox:find_ancestor_which_is_a",
        target: "FindFirstAncestorWhichIsA",
        intrinsic: RobloxIntrinsic::Narrowing(NarrowingIntrinsic::FindAncestorWhichIsA),
        arity: 2,
    },
    ExactIntrinsicSpec {
        specifier: "roblox:cell_new",
        target: "new",
        intrinsic: RobloxIntrinsic::Cell(CellIntrinsic::New),
        arity: 1,
    },
    ExactIntrinsicSpec {
        specifier: "roblox:cell_get",
        target: "get",
        intrinsic: RobloxIntrinsic::Cell(CellIntrinsic::Get),
        arity: 1,
    },
    ExactIntrinsicSpec {
        specifier: "roblox:cell_set",
        target: "set",
        intrinsic: RobloxIntrinsic::Cell(CellIntrinsic::Set),
        arity: 2,
    },
];

struct MethodIntrinsicSpec {
    specifier: &'static str,
    return_kind: MethodReturn,
    yield_mode: YieldMode,
}

const METHOD_INTRINSICS: &[MethodIntrinsicSpec] = &[
    MethodIntrinsicSpec {
        specifier: "roblox:method",
        return_kind: MethodReturn::Direct,
        yield_mode: YieldMode::Synchronous,
    },
    MethodIntrinsicSpec {
        specifier: "roblox:method_option",
        return_kind: MethodReturn::Option,
        yield_mode: YieldMode::Synchronous,
    },
    MethodIntrinsicSpec {
        specifier: "roblox:method_list",
        return_kind: MethodReturn::List,
        yield_mode: YieldMode::Synchronous,
    },
    MethodIntrinsicSpec {
        specifier: "roblox:method_tuple",
        return_kind: MethodReturn::Tuple,
        yield_mode: YieldMode::Synchronous,
    },
    MethodIntrinsicSpec {
        specifier: "roblox:yield_method",
        return_kind: MethodReturn::Direct,
        yield_mode: YieldMode::Yielding,
    },
    MethodIntrinsicSpec {
        specifier: "roblox:yield_method_option",
        return_kind: MethodReturn::Option,
        yield_mode: YieldMode::Yielding,
    },
    MethodIntrinsicSpec {
        specifier: "roblox:yield_method_list",
        return_kind: MethodReturn::List,
        yield_mode: YieldMode::Yielding,
    },
    MethodIntrinsicSpec {
        specifier: "roblox:yield_method_tuple",
        return_kind: MethodReturn::Tuple,
        yield_mode: YieldMode::Yielding,
    },
];

struct OperatorIntrinsicSpec {
    target: &'static str,
    operator: OperatorIntrinsic,
    arity: usize,
}

const OPERATOR_INTRINSICS: &[OperatorIntrinsicSpec] = &[
    OperatorIntrinsicSpec {
        target: "add",
        operator: OperatorIntrinsic::Add,
        arity: 2,
    },
    OperatorIntrinsicSpec {
        target: "sub",
        operator: OperatorIntrinsic::Subtract,
        arity: 2,
    },
    OperatorIntrinsicSpec {
        target: "mul",
        operator: OperatorIntrinsic::Multiply,
        arity: 2,
    },
    OperatorIntrinsicSpec {
        target: "div",
        operator: OperatorIntrinsic::Divide,
        arity: 2,
    },
    OperatorIntrinsicSpec {
        target: "neg",
        operator: OperatorIntrinsic::Negate,
        arity: 1,
    },
];

#[must_use]
pub(in crate::luau) fn parse_roblox_intrinsic(
    declaration: IntrinsicDeclaration<'_>,
) -> IntrinsicParseOutcome<'_> {
    let parsed = parse_exact_table_intrinsic(declaration)
        .or_else(|| parse_method_table_intrinsic(declaration))
        .or_else(|| parse_named_intrinsic(declaration))
        .or_else(|| parse_prefixed_intrinsic(declaration));
    let Some(parsed) = parsed else {
        return IntrinsicParseOutcome::NotAnIntrinsic;
    };
    let (intrinsic, arity_rule) = match parsed {
        Ok(value) => value,
        Err(reason) => return IntrinsicParseOutcome::Invalid(reason),
    };
    match arity_rule.check(declaration.specifier, declaration.arity) {
        Ok(()) => IntrinsicParseOutcome::Intrinsic(IndexedIntrinsic {
            directive: declaration.specifier,
            intrinsic,
        }),
        Err(reason) => IntrinsicParseOutcome::Invalid(reason),
    }
}

fn parse_exact_table_intrinsic(
    declaration: IntrinsicDeclaration<'_>,
) -> Option<Result<(RobloxIntrinsic<'_>, ArityRule), LuauRefusal>> {
    let spec = EXACT_INTRINSICS
        .iter()
        .find(|entry| entry.specifier == declaration.specifier)?;
    if declaration.target != spec.target {
        return Some(Err(invalid_target(declaration)));
    }
    Some(Ok((spec.intrinsic, ArityRule::Exact(spec.arity))))
}

fn parse_method_table_intrinsic(
    declaration: IntrinsicDeclaration<'_>,
) -> Option<Result<(RobloxIntrinsic<'_>, ArityRule), LuauRefusal>> {
    let spec = METHOD_INTRINSICS
        .iter()
        .find(|entry| entry.specifier == declaration.specifier)?;
    Some(parse_method_intrinsic(
        declaration,
        spec.return_kind,
        spec.yield_mode,
    ))
}

fn parse_named_intrinsic(
    declaration: IntrinsicDeclaration<'_>,
) -> Option<Result<(RobloxIntrinsic<'_>, ArityRule), LuauRefusal>> {
    let result = match declaration.specifier {
        "roblox:get" => require_member_name(declaration).map(|name| {
            (
                RobloxIntrinsic::Property(PropertyIntrinsic::Get { name }),
                ArityRule::Exact(1),
            )
        }),
        "roblox:get_option" => require_member_name(declaration).map(|name| {
            (
                RobloxIntrinsic::Property(PropertyIntrinsic::GetOption { name }),
                ArityRule::Exact(1),
            )
        }),
        "roblox:get_list" => require_member_name(declaration).map(|name| {
            (
                RobloxIntrinsic::Property(PropertyIntrinsic::GetList { name }),
                ArityRule::Exact(1),
            )
        }),
        "roblox:set" => require_member_name(declaration).map(|name| {
            (
                RobloxIntrinsic::Property(PropertyIntrinsic::Set { name }),
                ArityRule::Exact(2),
            )
        }),
        "roblox:set_option" => require_member_name(declaration).map(|name| {
            (
                RobloxIntrinsic::Property(PropertyIntrinsic::SetOption { name }),
                ArityRule::Exact(2),
            )
        }),
        "roblox:callback_set" => require_member_name(declaration).map(|name| {
            (
                RobloxIntrinsic::Property(PropertyIntrinsic::CallbackSet { name }),
                ArityRule::Exact(2),
            )
        }),
        "roblox:new" => require_luau_identifier(declaration).map(|class_name| {
            (
                RobloxIntrinsic::ZeroArity(ZeroArityIntrinsic::InstanceNew { class_name }),
                ArityRule::Exact(0),
            )
        }),
        "roblox:service" => require_luau_identifier(declaration).map(|service_name| {
            (
                RobloxIntrinsic::ZeroArity(ZeroArityIntrinsic::GetService { service_name }),
                ArityRule::Exact(0),
            )
        }),
        "roblox:global" => require_luau_identifier(declaration).map(|name| {
            (
                RobloxIntrinsic::ZeroArity(ZeroArityIntrinsic::Global { name }),
                ArityRule::Exact(0),
            )
        }),
        "roblox:enum" => Err(invalid_target(declaration)),
        "roblox:call" => parse_global_call_intrinsic(declaration, None, YieldMode::Synchronous),
        "roblox:yield_call" => parse_global_call_intrinsic(declaration, None, YieldMode::Yielding),
        "roblox:task_spawn" => parse_task_spawn_intrinsic(declaration),
        "roblox:op" => parse_operator_intrinsic(declaration),
        "roblox:event_connect" => require_member_name(declaration)
            .map(|name| (RobloxIntrinsic::EventConnect { name }, ArityRule::Exact(2))),
        "roblox:event_once" => require_member_name(declaration)
            .map(|name| (RobloxIntrinsic::EventOnce { name }, ArityRule::Exact(2))),
        "roblox:event_wait" => require_member_name(declaration).map(|name| {
            (
                RobloxIntrinsic::EventWait {
                    name,
                    return_kind: EventWaitReturn::Direct,
                },
                ArityRule::Exact(2),
            )
        }),
        "roblox:event_wait_tuple" => require_member_name(declaration).map(|name| {
            (
                RobloxIntrinsic::EventWait {
                    name,
                    return_kind: EventWaitReturn::Tuple,
                },
                ArityRule::Exact(2),
            )
        }),
        "roblox:property_changed_connect" => require_member_name(declaration).map(|name| {
            (
                RobloxIntrinsic::PropertyChangedConnect { name },
                ArityRule::Exact(2),
            )
        }),
        _ => return None,
    };
    Some(result)
}

fn parse_prefixed_intrinsic(
    declaration: IntrinsicDeclaration<'_>,
) -> Option<Result<(RobloxIntrinsic<'_>, ArityRule), LuauRefusal>> {
    if let Some(enum_spec) = declaration.specifier.strip_prefix("roblox:enum:") {
        return Some(parse_enum_intrinsic(declaration, enum_spec));
    }
    if let Some(namespace) = declaration.specifier.strip_prefix("roblox:call:") {
        return Some(parse_global_call_intrinsic(
            declaration,
            Some(namespace),
            YieldMode::Synchronous,
        ));
    }
    if let Some(namespace) = declaration.specifier.strip_prefix("roblox:yield_call:") {
        return Some(parse_global_call_intrinsic(
            declaration,
            Some(namespace),
            YieldMode::Yielding,
        ));
    }
    None
}

fn parse_method_intrinsic(
    declaration: IntrinsicDeclaration<'_>,
    return_kind: MethodReturn,
    yield_mode: YieldMode,
) -> Result<(RobloxIntrinsic<'_>, ArityRule), LuauRefusal> {
    let name = require_luau_identifier(declaration)?;
    let arity = match yield_mode {
        YieldMode::Synchronous => ArityRule::AtLeast(1),
        YieldMode::Yielding => ArityRule::AtLeast(2),
    };
    Ok((
        RobloxIntrinsic::Method {
            name,
            return_kind,
            yield_mode,
        },
        arity,
    ))
}

fn parse_global_call_intrinsic<'module>(
    declaration: IntrinsicDeclaration<'module>,
    namespace: Option<&'module str>,
    yield_mode: YieldMode,
) -> Result<(RobloxIntrinsic<'module>, ArityRule), LuauRefusal> {
    if let Some(prefix) = namespace
        && !is_dotted_luau_path(prefix)
    {
        return Err(invalid_target(declaration));
    }
    if !is_luau_identifier(declaration.target) {
        return Err(invalid_target(declaration));
    }
    let arity = match yield_mode {
        YieldMode::Synchronous => ArityRule::AtLeast(0),
        YieldMode::Yielding => ArityRule::AtLeast(1),
    };
    Ok((
        RobloxIntrinsic::GlobalCall {
            target: GlobalCallTarget {
                namespace,
                function: declaration.target,
            },
            yield_mode,
        },
        arity,
    ))
}

fn parse_enum_intrinsic<'module>(
    declaration: IntrinsicDeclaration<'module>,
    enum_spec: &'module str,
) -> Result<(RobloxIntrinsic<'module>, ArityRule), LuauRefusal> {
    if declaration.target != "item" {
        return Err(invalid_target(declaration));
    }
    let Some((enum_name, item_name)) = enum_spec.split_once(':') else {
        return Err(invalid_target(declaration));
    };
    if enum_name.is_empty()
        || item_name.is_empty()
        || item_name.contains(':')
        || enum_name.as_bytes().iter().any(u8::is_ascii_control)
        || item_name.as_bytes().iter().any(u8::is_ascii_control)
    {
        return Err(invalid_target(declaration));
    }
    Ok((
        RobloxIntrinsic::ZeroArity(ZeroArityIntrinsic::EnumItem {
            enum_name,
            item_name,
        }),
        ArityRule::Exact(0),
    ))
}

fn parse_task_spawn_intrinsic(
    declaration: IntrinsicDeclaration<'_>,
) -> Result<(RobloxIntrinsic<'_>, ArityRule), LuauRefusal> {
    let function = match declaration.target {
        "spawn" => TaskSpawnFunction::Spawn,
        "defer" => TaskSpawnFunction::Defer,
        _ => return Err(invalid_target(declaration)),
    };
    Ok((RobloxIntrinsic::TaskSpawn { function }, ArityRule::Exact(1)))
}

fn parse_operator_intrinsic(
    declaration: IntrinsicDeclaration<'_>,
) -> Result<(RobloxIntrinsic<'_>, ArityRule), LuauRefusal> {
    let Some(spec) = OPERATOR_INTRINSICS
        .iter()
        .find(|entry| entry.target == declaration.target)
    else {
        return Err(invalid_target(declaration));
    };
    Ok((
        RobloxIntrinsic::Operator(spec.operator),
        ArityRule::Exact(spec.arity),
    ))
}

fn require_luau_identifier(declaration: IntrinsicDeclaration<'_>) -> Result<&str, LuauRefusal> {
    if !is_luau_identifier(declaration.target) {
        return Err(invalid_target(declaration));
    }
    Ok(declaration.target)
}

fn require_member_name(declaration: IntrinsicDeclaration<'_>) -> Result<&str, LuauRefusal> {
    if declaration.target.is_empty()
        || declaration
            .target
            .as_bytes()
            .iter()
            .any(u8::is_ascii_control)
    {
        return Err(invalid_target(declaration));
    }
    Ok(declaration.target)
}

#[must_use]
fn invalid_target(declaration: IntrinsicDeclaration<'_>) -> LuauRefusal {
    LuauRefusal::InvalidRobloxIntrinsicTarget {
        directive: declaration.specifier.to_owned(),
        target: declaration.target.to_owned(),
    }
}

#[must_use]
pub(super) fn is_luau_identifier(name: &str) -> bool {
    let mut bytes = name.bytes();
    let Some(first) = bytes.next() else {
        return false;
    };
    if !(first.is_ascii_alphabetic() || first == b'_') {
        return false;
    }
    if !bytes.all(|byte| byte.is_ascii_alphanumeric() || byte == b'_') {
        return false;
    }
    !LUAU_KEYWORDS.contains(&name)
}

#[must_use]
fn is_dotted_luau_path(path: &str) -> bool {
    !path.is_empty() && path.split('.').all(is_luau_identifier)
}

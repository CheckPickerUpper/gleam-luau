use gleam_core::type_::Type;

use super::{
    insert_record::{RecordFieldNames, SPEC_INSERT_RECORD_PREFIX, parse_record_insertion},
    native_returns::parse_native_returns,
    runtime::ArrayOperation,
};
use crate::{LuauRefusal, luau::syntax::is_luau_identifier};

pub(crate) const SPEC_ENUM_PREFIX: &str = "roblox:enum:";
pub(crate) const SPEC_NEW: &str = "roblox:new";
pub(crate) const SPEC_SERVICE: &str = "roblox:service";
pub(crate) const SPEC_EVENT_CONNECT: &str = "roblox:event_connect";
pub(crate) const SPEC_EVENT_ONCE: &str = "roblox:event_once";
pub(crate) const SPEC_EVENT_WAIT: &str = "roblox:event_wait";
pub(crate) const SPEC_EVENT_WAIT_TUPLE: &str = "roblox:event_wait_tuple";
pub(crate) const SPEC_CALLBACK_SET: &str = "roblox:callback_set";
pub(crate) const SPEC_METHOD: &str = "roblox:method";
pub(crate) const SPEC_METHOD_OPTION: &str = "roblox:method_option";
pub(crate) const SPEC_METHOD_ARRAY: &str = "roblox:method_array";
pub(crate) const SPEC_METHOD_TUPLE: &str = "roblox:method_tuple";
pub(crate) const SPEC_YIELD_METHOD: &str = "roblox:yield_method";
pub(crate) const SPEC_YIELD_METHOD_OPTION: &str = "roblox:yield_method_option";
pub(crate) const SPEC_YIELD_METHOD_ARRAY: &str = "roblox:yield_method_array";
pub(crate) const SPEC_YIELD_METHOD_TUPLE: &str = "roblox:yield_method_tuple";
pub(crate) const SPEC_GET: &str = "roblox:get";
pub(crate) const SPEC_GET_OPTION: &str = "roblox:get_option";
pub(crate) const SPEC_GET_ARRAY: &str = "roblox:get_array";
pub(crate) const SPEC_SET: &str = "roblox:set";
pub(crate) const SPEC_SET_OPTION: &str = "roblox:set_option";
pub(super) const SPEC_OPERATOR: &str = "roblox:op";

#[derive(Clone, Copy)]
pub(in crate::luau) struct IntrinsicDeclaration<'module> {
    pub(in crate::luau) specifier: &'module str,
    pub(in crate::luau) target: &'module str,
    pub(in crate::luau) arity: usize,
    pub(in crate::luau) return_type: &'module Type,
}

#[derive(Clone, Copy)]
pub(in crate::luau) struct IndexedIntrinsic<'module> {
    pub(super) directive: &'module str,
    pub(super) lowering: IntrinsicLowering<'module>,
}

#[derive(Clone, Copy)]
pub(super) enum IntrinsicLowering<'module> {
    Operands(RobloxIntrinsic<'module>),
    NativeReturns,
}

pub(in crate::luau) enum IntrinsicParseOutcome<'module> {
    NotAnIntrinsic,
    Intrinsic(IndexedIntrinsic<'module>),
    Invalid(LuauRefusal),
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) enum MethodReturn {
    Direct,
    Optional,
    Array,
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
pub(super) struct ConnectionMethod {
    pub(super) name: &'static str,
}

impl ConnectionMethod {
    pub(super) const CONNECT: Self = Self { name: "Connect" };
    pub(super) const ONCE: Self = Self { name: "Once" };
}

#[derive(Clone, Copy, Debug, PartialEq, Eq, strum::EnumString, strum::IntoStaticStr)]
#[strum(serialize_all = "lowercase")]
pub(super) enum TaskSpawnFunction {
    Spawn,
    Defer,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) enum PropertyIntrinsic<'module> {
    Get { name: &'module str },
    GetOption { name: &'module str },
    GetArray { name: &'module str },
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
    EmptyTable,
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
    Update,
    UpdateWith,
    Transition,
    TransitionWith,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) enum OperatorIntrinsic {
    Add,
    Subtract,
    Multiply,
    Divide,
    Index,
    Negate,
    Truthy,
    Invert,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) struct GlobalCallTarget<'module> {
    pub(super) namespace: Option<&'module str>,
    pub(super) function: &'module str,
}

#[must_use]
pub(super) fn render_global_call_target(target: GlobalCallTarget<'_>) -> String {
    match target.namespace {
        Some(namespace) => format!("{namespace}.{}", target.function),
        None => target.function.to_owned(),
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
    InsertRecord(RecordFieldNames<'module>),
    Pcall {
        yield_mode: YieldMode,
    },
    Identity,
    Array(ArrayOperation),
}

#[derive(Clone, Copy)]
pub(super) enum YieldPosition {
    NoYield,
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
        }
        | RobloxIntrinsic::Pcall {
            yield_mode: YieldMode::Yielding,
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
        | RobloxIntrinsic::Operator(_)
        | RobloxIntrinsic::InsertRecord(_)
        | RobloxIntrinsic::Pcall {
            yield_mode: YieldMode::Synchronous,
        }
        | RobloxIntrinsic::Identity
        | RobloxIntrinsic::Array(_) => YieldPosition::NoYield,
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
        | RobloxIntrinsic::InsertRecord(_) => IntrinsicStatementForm::NilMutation,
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
        | RobloxIntrinsic::Narrowing(_)
        | RobloxIntrinsic::Array(_) => IntrinsicStatementForm::Statement,
        RobloxIntrinsic::Property(
            PropertyIntrinsic::Get { .. }
            | PropertyIntrinsic::GetOption { .. }
            | PropertyIntrinsic::GetArray { .. },
        )
        | RobloxIntrinsic::ZeroArity(
            ZeroArityIntrinsic::Global { .. }
            | ZeroArityIntrinsic::EnumItem { .. }
            | ZeroArityIntrinsic::EmptyTable,
        )
        | RobloxIntrinsic::Cell(
            CellIntrinsic::New
            | CellIntrinsic::Get
            | CellIntrinsic::Update
            | CellIntrinsic::UpdateWith
            | CellIntrinsic::Transition
            | CellIntrinsic::TransitionWith,
        )
        | RobloxIntrinsic::Operator(_)
        | RobloxIntrinsic::Pcall { .. }
        | RobloxIntrinsic::Identity => IntrinsicStatementForm::ExpressionOnly,
    }
}

#[derive(Clone, Copy)]
pub(super) enum ArityRule {
    Exact(usize),
    AtLeast(usize),
}

fn check_arity_rule(rule: ArityRule, directive: &str, actual: usize) -> Result<(), LuauRefusal> {
    match rule {
        ArityRule::Exact(expected) if actual == expected => Ok(()),
        ArityRule::Exact(expected) => Err(LuauRefusal::InvalidRobloxIntrinsicArity {
            directive: directive.to_owned(),
            expected: format!("exact arity {expected}"),
            actual,
        }),
        ArityRule::AtLeast(minimum) if actual >= minimum => Ok(()),
        ArityRule::AtLeast(minimum) => Err(LuauRefusal::InvalidRobloxIntrinsicArity {
            directive: directive.to_owned(),
            expected: format!("at least {minimum} arguments"),
            actual,
        }),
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
        specifier: "roblox:cell_update",
        target: "update",
        intrinsic: RobloxIntrinsic::Cell(CellIntrinsic::Update),
        arity: 2,
    },
    ExactIntrinsicSpec {
        specifier: "roblox:cell_update_with",
        target: "update_with",
        intrinsic: RobloxIntrinsic::Cell(CellIntrinsic::UpdateWith),
        arity: 3,
    },
    ExactIntrinsicSpec {
        specifier: "roblox:cell_transition",
        target: "transition",
        intrinsic: RobloxIntrinsic::Cell(CellIntrinsic::Transition),
        arity: 2,
    },
    ExactIntrinsicSpec {
        specifier: "roblox:cell_transition_with",
        target: "transition_with",
        intrinsic: RobloxIntrinsic::Cell(CellIntrinsic::TransitionWith),
        arity: 3,
    },
    ExactIntrinsicSpec {
        specifier: "roblox:pcall",
        target: "pcall",
        intrinsic: RobloxIntrinsic::Pcall {
            yield_mode: YieldMode::Synchronous,
        },
        arity: 1,
    },
    ExactIntrinsicSpec {
        specifier: "roblox:yield_pcall",
        target: "pcall",
        intrinsic: RobloxIntrinsic::Pcall {
            yield_mode: YieldMode::Yielding,
        },
        arity: 2,
    },
    ExactIntrinsicSpec {
        specifier: "roblox:identity",
        target: "identity",
        intrinsic: RobloxIntrinsic::Identity,
        arity: 1,
    },
    ExactIntrinsicSpec {
        specifier: "roblox:array_from_list",
        target: "from_list",
        intrinsic: RobloxIntrinsic::Array(ArrayOperation::FromList),
        arity: 1,
    },
    ExactIntrinsicSpec {
        specifier: "roblox:array_read",
        target: "read",
        intrinsic: RobloxIntrinsic::Array(ArrayOperation::Read),
        arity: 2,
    },
    ExactIntrinsicSpec {
        specifier: "roblox:array_write",
        target: "write",
        intrinsic: RobloxIntrinsic::Array(ArrayOperation::Write),
        arity: 3,
    },
    ExactIntrinsicSpec {
        specifier: "roblox:array_insert",
        target: "insert",
        intrinsic: RobloxIntrinsic::Array(ArrayOperation::Insert),
        arity: 3,
    },
];

struct MethodIntrinsicSpec {
    specifier: &'static str,
    return_kind: MethodReturn,
    yield_mode: YieldMode,
}

const METHOD_INTRINSICS: &[MethodIntrinsicSpec] = &[
    MethodIntrinsicSpec {
        specifier: SPEC_METHOD,
        return_kind: MethodReturn::Direct,
        yield_mode: YieldMode::Synchronous,
    },
    MethodIntrinsicSpec {
        specifier: SPEC_METHOD_OPTION,
        return_kind: MethodReturn::Optional,
        yield_mode: YieldMode::Synchronous,
    },
    MethodIntrinsicSpec {
        specifier: SPEC_METHOD_ARRAY,
        return_kind: MethodReturn::Array,
        yield_mode: YieldMode::Synchronous,
    },
    MethodIntrinsicSpec {
        specifier: SPEC_METHOD_TUPLE,
        return_kind: MethodReturn::Tuple,
        yield_mode: YieldMode::Synchronous,
    },
    MethodIntrinsicSpec {
        specifier: SPEC_YIELD_METHOD,
        return_kind: MethodReturn::Direct,
        yield_mode: YieldMode::Yielding,
    },
    MethodIntrinsicSpec {
        specifier: SPEC_YIELD_METHOD_OPTION,
        return_kind: MethodReturn::Optional,
        yield_mode: YieldMode::Yielding,
    },
    MethodIntrinsicSpec {
        specifier: SPEC_YIELD_METHOD_ARRAY,
        return_kind: MethodReturn::Array,
        yield_mode: YieldMode::Yielding,
    },
    MethodIntrinsicSpec {
        specifier: SPEC_YIELD_METHOD_TUPLE,
        return_kind: MethodReturn::Tuple,
        yield_mode: YieldMode::Yielding,
    },
];

struct OperatorIntrinsicSpec {
    target: &'static str,
    intrinsic: RobloxIntrinsic<'static>,
    arity: usize,
}

const OPERATOR_INTRINSICS: &[OperatorIntrinsicSpec] = &[
    OperatorIntrinsicSpec {
        target: "add",
        intrinsic: RobloxIntrinsic::Operator(OperatorIntrinsic::Add),
        arity: 2,
    },
    OperatorIntrinsicSpec {
        target: "sub",
        intrinsic: RobloxIntrinsic::Operator(OperatorIntrinsic::Subtract),
        arity: 2,
    },
    OperatorIntrinsicSpec {
        target: "mul",
        intrinsic: RobloxIntrinsic::Operator(OperatorIntrinsic::Multiply),
        arity: 2,
    },
    OperatorIntrinsicSpec {
        target: "div",
        intrinsic: RobloxIntrinsic::Operator(OperatorIntrinsic::Divide),
        arity: 2,
    },
    OperatorIntrinsicSpec {
        target: "index",
        intrinsic: RobloxIntrinsic::Operator(OperatorIntrinsic::Index),
        arity: 2,
    },
    OperatorIntrinsicSpec {
        target: "neg",
        intrinsic: RobloxIntrinsic::Operator(OperatorIntrinsic::Negate),
        arity: 1,
    },
    OperatorIntrinsicSpec {
        target: "truthy",
        intrinsic: RobloxIntrinsic::Operator(OperatorIntrinsic::Truthy),
        arity: 1,
    },
    OperatorIntrinsicSpec {
        target: "invert",
        intrinsic: RobloxIntrinsic::Operator(OperatorIntrinsic::Invert),
        arity: 1,
    },
    OperatorIntrinsicSpec {
        target: "empty_table",
        intrinsic: RobloxIntrinsic::ZeroArity(ZeroArityIntrinsic::EmptyTable),
        arity: 0,
    },
];

#[must_use]
pub(in crate::luau) fn parse_roblox_intrinsic(
    declaration: IntrinsicDeclaration<'_>,
) -> IntrinsicParseOutcome<'_> {
    if let Some(parsed) = parse_native_returns(declaration) {
        return parsed;
    }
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
    index_intrinsic(
        declaration,
        IntrinsicLowering::Operands(intrinsic),
        arity_rule,
    )
}

pub(super) fn index_intrinsic<'module>(
    declaration: IntrinsicDeclaration<'module>,
    lowering: IntrinsicLowering<'module>,
    arity: ArityRule,
) -> IntrinsicParseOutcome<'module> {
    match check_arity_rule(arity, declaration.specifier, declaration.arity) {
        Ok(()) => IntrinsicParseOutcome::Intrinsic(IndexedIntrinsic {
            directive: declaration.specifier,
            lowering,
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
        SPEC_GET => require_member_name(declaration).map(|name| {
            (
                RobloxIntrinsic::Property(PropertyIntrinsic::Get { name }),
                ArityRule::Exact(1),
            )
        }),
        SPEC_GET_OPTION => require_member_name(declaration).map(|name| {
            (
                RobloxIntrinsic::Property(PropertyIntrinsic::GetOption { name }),
                ArityRule::Exact(1),
            )
        }),
        SPEC_GET_ARRAY => require_member_name(declaration).map(|name| {
            (
                RobloxIntrinsic::Property(PropertyIntrinsic::GetArray { name }),
                ArityRule::Exact(1),
            )
        }),
        SPEC_SET => require_member_name(declaration).map(|name| {
            (
                RobloxIntrinsic::Property(PropertyIntrinsic::Set { name }),
                ArityRule::Exact(2),
            )
        }),
        SPEC_SET_OPTION => require_member_name(declaration).map(|name| {
            (
                RobloxIntrinsic::Property(PropertyIntrinsic::SetOption { name }),
                ArityRule::Exact(2),
            )
        }),
        SPEC_CALLBACK_SET => require_member_name(declaration).map(|name| {
            (
                RobloxIntrinsic::Property(PropertyIntrinsic::CallbackSet { name }),
                ArityRule::Exact(2),
            )
        }),
        SPEC_NEW => require_luau_identifier(declaration).map(|class_name| {
            (
                RobloxIntrinsic::ZeroArity(ZeroArityIntrinsic::InstanceNew { class_name }),
                ArityRule::Exact(0),
            )
        }),
        SPEC_SERVICE => require_luau_identifier(declaration).map(|service_name| {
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
        SPEC_OPERATOR => parse_operator_intrinsic(declaration),
        SPEC_EVENT_CONNECT => require_member_name(declaration)
            .map(|name| (RobloxIntrinsic::EventConnect { name }, ArityRule::Exact(2))),
        SPEC_EVENT_ONCE => require_member_name(declaration)
            .map(|name| (RobloxIntrinsic::EventOnce { name }, ArityRule::Exact(2))),
        SPEC_EVENT_WAIT => require_member_name(declaration).map(|name| {
            (
                RobloxIntrinsic::EventWait {
                    name,
                    return_kind: EventWaitReturn::Direct,
                },
                ArityRule::Exact(2),
            )
        }),
        SPEC_EVENT_WAIT_TUPLE => require_member_name(declaration).map(|name| {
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
    if let Some(field_names) = declaration
        .specifier
        .strip_prefix(SPEC_INSERT_RECORD_PREFIX)
    {
        return Some(parse_record_insertion(declaration, field_names));
    }
    if let Some(enum_spec) = declaration.specifier.strip_prefix(SPEC_ENUM_PREFIX) {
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
    match declaration.target.parse::<TaskSpawnFunction>() {
        Ok(function @ (TaskSpawnFunction::Spawn | TaskSpawnFunction::Defer)) => {
            Ok((RobloxIntrinsic::TaskSpawn { function }, ArityRule::Exact(1)))
        }
        Err(_) => Err(invalid_target(declaration)),
    }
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
    Ok((spec.intrinsic, ArityRule::Exact(spec.arity)))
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
fn is_dotted_luau_path(path: &str) -> bool {
    !path.is_empty() && path.split('.').all(is_luau_identifier)
}

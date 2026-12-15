use gleam_core::{
    Error as GleamError,
    ast::TypedConstant,
    build::Target,
    exhaustiveness::{BoundValue, Decision, RuntimeCheck},
};
use src_span::SrcSpan;

/// Why a module could not be compiled to Luau.
#[derive(Debug, PartialEq, Eq, thiserror::Error)]
pub enum CompileModuleError {
    /// Gleam rejected the source.
    #[error("{diagnostic}")]
    Gleam {
        /// The upstream diagnostic, including the source and error details.
        #[source]
        diagnostic: Box<GleamError>,
    },
    /// The supplied name did not identify a source module Gleam could load.
    #[error("Gleam did not load module {module_name:?} from {path}")]
    SourceModuleNotLoaded {
        /// The supplied Gleam module name.
        module_name: String,
        /// The source path associated with the name.
        path: String,
    },
    /// The source contains a construct that cannot be emitted as Luau.
    #[error("{module_name} at bytes {}..{}: cannot emit Luau for {reason}", span.start, span.end)]
    Luau {
        /// The Gleam module containing the construct.
        module_name: String,
        /// The construct's byte span in the Gleam source.
        span: SrcSpan,
        /// Why the construct prevented Luau emission.
        #[source]
        reason: LuauRefusal,
    },
    /// A compiled Gleam module collides with a bundled runtime module name.
    #[error("module `{module_name}` collides with a bundled runtime module name")]
    ReservedRuntimeModuleName {
        /// The colliding module name.
        module_name: String,
    },
}

impl From<GleamError> for CompileModuleError {
    fn from(diagnostic: GleamError) -> Self {
        Self::Gleam {
            diagnostic: Box::new(diagnostic),
        }
    }
}

impl CompileModuleError {
    pub(crate) fn cannot_emit(module_name: &str, span: SrcSpan, reason: LuauRefusal) -> Self {
        Self::Luau {
            module_name: module_name.to_owned(),
            span,
            reason,
        }
    }
}

/// A Gleam construct that prevented Luau emission.
#[derive(Debug, PartialEq, Eq, thiserror::Error)]
pub enum LuauRefusal {
    /// An integer outside Luau's safe integer range.
    #[error("integer {literal} outside the safe integer range")]
    IntegerOutsideSafeRange {
        /// The literal as written in Gleam, including any sign and radix prefix.
        literal: String,
    },
    /// A definition with an explicit `@target` attribute.
    #[error("definition restricted to {target:?}")]
    TargetedDefinition {
        /// The target named in the attribute.
        target: Target,
    },
    /// A function bound to an external runtime other than Roblox.
    #[error("external function")]
    ExternalFunction,
    /// A Roblox binding without a relative or aliased `ModuleScript` path.
    #[error("Roblox ModuleScript path {path:?} must start with `./`, `../`, or `@`")]
    InvalidRobloxModulePath {
        /// The path after the `roblox:` prefix.
        path: String,
    },
    /// A Roblox path alias that cannot be resolved to a `ModuleScript` instance.
    #[error("Roblox ModuleScript path {path:?} uses unmapped alias {alias:?}")]
    UnsupportedRobloxModuleAlias {
        /// The Roblox path after the `roblox:` prefix.
        path: String,
        /// The alias at the start of the path.
        alias: String,
    },
    /// A Roblox `ModuleScript` path contains a missing segment.
    #[error("Roblox ModuleScript path {path:?} has an empty segment at index {index}")]
    EmptyRobloxModulePathSegment {
        /// The Roblox path after the `roblox:` prefix.
        path: String,
        /// The zero-based segment index, counting the prefix.
        index: usize,
    },
    /// A Roblox compiler intrinsic received an invalid target string.
    #[error("Roblox intrinsic {directive:?} has invalid target {target:?}")]
    InvalidRobloxIntrinsicTarget {
        /// The `@external` specifier, such as `roblox:get`.
        directive: String,
        /// The invalid target string given as the external export name.
        target: String,
    },
    /// A Roblox compiler intrinsic was declared or called with the wrong parameter count.
    #[error("Roblox intrinsic {directive:?} expects {expected}, got {actual}")]
    InvalidRobloxIntrinsicArity {
        /// The `@external` specifier, such as `roblox:get`.
        directive: String,
        /// Description of the expected parameter count.
        expected: String,
        /// The actual parameter or argument count.
        actual: usize,
    },
    /// A module function with no name in the checked syntax tree.
    #[error("unnamed module function")]
    NamelessFunction,
    /// A module function with no body in the checked syntax tree.
    #[error("empty function body")]
    EmptyFunction,
    /// The checked assignment does not have exactly one subject.
    #[error("assignment with {count} subjects")]
    AssignmentSubjectCount {
        /// The number of subjects in the checked assignment.
        count: usize,
    },
    /// A checked assignment with an unexpected decision tree.
    #[error("assignment pattern with decision {decision:?}")]
    AssignmentDecision {
        /// The decision in the checked pattern that could not be emitted.
        decision: Box<Decision>,
    },
    /// A checked case with no matching branch.
    #[error("case with no matching branch")]
    Case,
    /// A pattern check the backend cannot emit.
    #[error("case pattern with check {check:?}")]
    CasePattern {
        /// The check selected by the Gleam pattern compiler.
        check: Box<RuntimeCheck>,
    },
    /// A case binding for a pattern the backend cannot emit.
    #[error("case binding for {value:?}")]
    CaseBinding {
        /// The value selected by the Gleam pattern compiler.
        value: Box<BoundValue>,
    },
    /// A checked case references a guard missing from the source tree.
    #[error("missing guard for case clause {index}")]
    MissingCaseGuard {
        /// The zero-based clause index.
        index: usize,
    },
    /// A field access in a guard whose position is missing from the checked tree.
    #[error("guard field {label:?} is missing its index")]
    GuardFieldIndex {
        /// The field label from the checked access.
        label: String,
    },
    /// A constant the backend cannot emit.
    #[error("constant {constant:?}")]
    Constant {
        /// The constant in the checked syntax tree.
        constant: Box<TypedConstant>,
    },
    /// The checked case references a clause missing from the source tree.
    #[error("missing case clause {index}")]
    MissingCaseClause {
        /// The zero-based clause index.
        index: usize,
    },
    /// An `echo` without an expression or a preceding pipeline value.
    #[error("echo without a pipeline value")]
    EchoWithoutPipelineValue,
    /// A bit array literal.
    #[error("bit array literal")]
    BitArray,
    /// An invalid expression in the checked syntax tree.
    #[error("invalid expression")]
    InvalidExpression,
}

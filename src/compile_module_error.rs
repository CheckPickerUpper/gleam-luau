use gleam_core::{
    Error as GleamError,
    ast::TypedConstant,
    build::Target,
    exhaustiveness::{BoundValue, Decision, RuntimeCheck},
};
use src_span::SrcSpan;

use crate::FolderFileStem;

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
    /// A Gleam module named after a file stem a tool reads as its folder's own file: `init`,
    /// which Rojo builds as its folder, or `index`, whose declaration TypeScript reads as its
    /// folder's.
    #[error(
        "module `{module_name}` is named {stem}, which a tool reads as its folder's own file; \
         rename it"
    )]
    ModuleNamedFolderFile {
        /// The module's name.
        module_name: String,
        /// The folder file stem its last segment is.
        stem: FolderFileStem,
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

/// Why a `require` path cannot be read or names no module. Compiled modules and native runtime
/// files share one module tree in the output folder.
#[derive(Debug, Clone, PartialEq, Eq, thiserror::Error)]
pub enum RequirePathRefusal {
    /// The path starts with none of `./`, `../` or `@`.
    #[error("the require path {path:?} must start with `./`, `../` or `@`")]
    NoPathPrefix {
        /// The path as written.
        path: String,
    },
    /// The path has an empty segment, as in `./a//b` or a trailing `/`.
    #[error("the require path {path:?} has an empty segment at index {index}")]
    EmptySegment {
        /// The path as written.
        path: String,
        /// The segment's index, counting the path's start as index 0.
        index: usize,
    },
    /// A step of the path names a module no file can be named after.
    #[error("the require path {path} names {name:?}, which cannot be a module file")]
    UnusableModuleName {
        /// The path as written.
        path: String,
        /// The step's name: empty, `.`, `..`, or holding `/`, `\`, `:` or a control character.
        name: String,
    },
    /// A step of the path keeps its file extension, which Luau does not strip.
    #[error("the require path {path} names {name:?} with its file extension; leave it out")]
    FileExtension {
        /// The path as written.
        path: String,
        /// The step's name, ending in `.luau` or `.lua`.
        name: String,
    },
    /// The path steps into a folder and back out, so it only loads if that folder exists.
    #[error("the require path {path} steps into {name:?} and back out; leave {name:?} out")]
    StepsBackOut {
        /// The path as written.
        path: String,
        /// The folder the path steps into before climbing back out.
        name: String,
    },
    /// The path ends at an `init` file, which Rojo turns into its folder's own module.
    #[error("the require path {path} ends at init, which Rojo makes its folder; name the folder")]
    NamesInitFile {
        /// The path as written.
        path: String,
    },
    /// The path ends at a folder of a string path, which names no module file.
    #[error("the require path {path:?} ends at a folder; end it with the module's name")]
    NamesNoModule {
        /// The path as written.
        path: String,
    },
    /// The path names `game` itself, Roblox's `DataModel`, which is no module.
    #[error(
        "the require path {path} names game itself, which is no module; name the module below it"
    )]
    NamesDataModel {
        /// The path as written.
        path: String,
    },
    /// The path names the module that holds it.
    #[error("the require path {path} names the module that holds it")]
    NamesImporter {
        /// The path as written.
        path: String,
    },
    /// The path climbs above the root its alias names.
    #[error("the require path {path:?} climbs above its alias")]
    ClimbsAboveAlias {
        /// The path as written.
        path: String,
    },
    /// The path ends at the top of the output folder itself rather than at a module.
    #[error("the require path {path} names the output folder, not a module")]
    NamesOutputFolder {
        /// The path as written.
        path: String,
    },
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
    #[error("external function {module_specifier:?}.{export_name:?}")]
    ExternalFunction {
        /// The external module specifier from the `@external` attribute.
        module_specifier: String,
        /// The external export name from the `@external` attribute.
        export_name: String,
    },
    /// A Roblox binding without a relative or aliased `ModuleScript` path.
    #[error("Roblox ModuleScript path {path:?} must start with `./`, `../`, or `@`")]
    InvalidRobloxModulePath {
        /// The path after the `roblox:` prefix.
        path: String,
    },
    /// A Roblox path with an empty segment, a step into a name no module can carry, or an end
    /// at the output folder.
    #[error(transparent)]
    UnplaceableRobloxModulePath {
        /// Why the path names no module the build can place.
        cause: RequirePathRefusal,
    },
    /// A Roblox path alias that cannot be resolved to a `ModuleScript` instance.
    #[error("Roblox ModuleScript path {path:?} uses unmapped alias {alias:?}")]
    UnsupportedRobloxModuleAlias {
        /// The Roblox path after the `roblox:` prefix.
        path: String,
        /// The alias at the start of the path.
        alias: String,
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
    #[error("empty function body for {function_name:?}")]
    EmptyFunction {
        /// The Gleam function name.
        function_name: String,
    },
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
    /// A bit array segment with a type the backend cannot emit.
    #[error("unsupported bit array segment type {segment_type:?}")]
    BitArray {
        /// The unsupported segment type name or description.
        segment_type: String,
    },
    /// An invalid expression in the checked syntax tree.
    #[error("invalid expression")]
    InvalidExpression,
    /// An invalid guard expression in the checked syntax tree.
    #[error("invalid guard expression")]
    InvalidGuard,
    /// An operator or expression received a different number of operands than expected.
    #[error("expected {expected} operands, got {actual}")]
    UnexpectedOperandCount {
        /// The expected number of operands.
        expected: usize,
        /// The actual number of operands found.
        actual: usize,
    },
}

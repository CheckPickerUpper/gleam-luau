use gleam_core::{
    Error as GleamError,
    ast::TypedConstant,
    build::Target,
    exhaustiveness::{BoundValue, Decision, RuntimeCheck},
};
use src_span::SrcSpan;

use crate::FolderFileStem;

#[doc = "Why a module could not be compiled to Luau."]
#[derive(Debug, PartialEq, Eq, thiserror::Error)]
pub enum CompileModuleError {
    #[doc = "Gleam rejected the source."]
    #[error("{diagnostic}")]
    Gleam {
        #[doc = "The upstream diagnostic, including the source and error details."]
        #[source]
        diagnostic: Box<GleamError>,
    },
    #[doc = "The supplied name did not identify a source module Gleam could load."]
    #[error("Gleam did not load module {module_name:?} from {path}")]
    SourceModuleNotLoaded {
        #[doc = "The supplied Gleam module name."]
        module_name: String,
        #[doc = "The source path associated with the name."]
        path: String,
    },
    #[doc = "The source contains a construct that cannot be emitted as Luau."]
    #[error("{module_name} at bytes {}..{}: cannot emit Luau for {reason}", span.start, span.end)]
    Luau {
        #[doc = "The Gleam module containing the construct."]
        module_name: String,
        #[doc = "The construct's byte span in the Gleam source."]
        span: SrcSpan,
        #[doc = "Why the construct prevented Luau emission."]
        #[source]
        reason: LuauRefusal,
    },
    #[doc = "A compiled Gleam module collides with a bundled runtime module name."]
    #[error("module `{module_name}` collides with a bundled runtime module name")]
    ReservedRuntimeModuleName {
        #[doc = "The colliding module name."]
        module_name: String,
    },
    #[doc = "A Gleam module named after a file stem a tool reads as its folder's own file: `init`,"]
    #[doc = "which Rojo builds as its folder, or `index`, whose declaration TypeScript reads as its"]
    #[doc = "folder's."]
    #[error(
        "module `{module_name}` is named {stem}, which a tool reads as its folder's own file; \
         rename it"
    )]
    ModuleNamedFolderFile {
        #[doc = "The module's name."]
        module_name: String,
        #[doc = "The folder file stem its last segment is."]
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

#[doc = "Why a `require` path cannot be read or names no module. Compiled modules and native runtime"]
#[doc = "files share one module tree in the output folder."]
#[derive(Debug, Clone, PartialEq, Eq, thiserror::Error)]
pub enum RequirePathRefusal {
    #[doc = "The path starts with none of `./`, `../` or `@`."]
    #[error("the require path {path:?} must start with `./`, `../` or `@`")]
    NoPathPrefix {
        #[doc = "The path as written."]
        path: String,
    },
    #[doc = "The path has an empty segment, as in `./a//b` or a trailing `/`."]
    #[error("the require path {path:?} has an empty segment at index {index}")]
    EmptySegment {
        #[doc = "The path as written."]
        path: String,
        #[doc = "The segment's index, counting the path's start as index 0."]
        index: usize,
    },
    #[doc = "A step of the path names a module no file can be named after."]
    #[error("the require path {path} names {name:?}, which cannot be a module file")]
    UnusableModuleName {
        #[doc = "The path as written."]
        path: String,
        #[doc = "The step's name: empty, `.`, `..`, or holding `/`, `\\`, `:` or a control character."]
        name: String,
    },
    #[doc = "A step of the path keeps its file extension, which Luau does not strip."]
    #[error("the require path {path} names {name:?} with its file extension; leave it out")]
    FileExtension {
        #[doc = "The path as written."]
        path: String,
        #[doc = "The step's name, ending in `.luau` or `.lua`."]
        name: String,
    },
    #[doc = "The path steps into a folder and back out, so it only loads if that folder exists."]
    #[error("the require path {path} steps into {name:?} and back out; leave {name:?} out")]
    StepsBackOut {
        #[doc = "The path as written."]
        path: String,
        #[doc = "The folder the path steps into before climbing back out."]
        name: String,
    },
    #[doc = "The path ends at an `init` file, which Rojo turns into its folder's own module."]
    #[error("the require path {path} ends at init, which Rojo makes its folder; name the folder")]
    NamesInitFile {
        #[doc = "The path as written."]
        path: String,
    },
    #[doc = "The path ends at a folder of a string path, which names no module file."]
    #[error("the require path {path:?} ends at a folder; end it with the module's name")]
    NamesNoModule {
        #[doc = "The path as written."]
        path: String,
    },
    #[doc = "The path names `game` itself, Roblox's `DataModel`, which is no module."]
    #[error(
        "the require path {path} names game itself, which is no module; name the module below it"
    )]
    NamesDataModel {
        #[doc = "The path as written."]
        path: String,
    },
    #[doc = "The path names the module that holds it."]
    #[error("the require path {path} names the module that holds it")]
    NamesImporter {
        #[doc = "The path as written."]
        path: String,
    },
    #[doc = "The path climbs above the root its alias names."]
    #[error("the require path {path:?} climbs above its alias")]
    ClimbsAboveAlias {
        #[doc = "The path as written."]
        path: String,
    },
    #[doc = "The path ends at the top of the output folder itself rather than at a module."]
    #[error("the require path {path} names the output folder, not a module")]
    NamesOutputFolder {
        #[doc = "The path as written."]
        path: String,
    },
}

#[doc = "A Gleam construct that prevented Luau emission."]
#[derive(Debug, PartialEq, Eq, thiserror::Error)]
pub enum LuauRefusal {
    #[doc = "An integer outside Luau's safe integer range."]
    #[error("integer {literal} outside the safe integer range")]
    IntegerOutsideSafeRange {
        #[doc = "The literal as written in Gleam, including any sign and radix prefix."]
        literal: String,
    },
    #[doc = "A definition with an explicit `@target` attribute."]
    #[error("definition restricted to {target:?}")]
    TargetedDefinition {
        #[doc = "The target named in the attribute."]
        target: Target,
    },
    #[doc = "A function bound to an external runtime other than Roblox."]
    #[error("external function {module_specifier:?}.{export_name:?}")]
    ExternalFunction {
        #[doc = "The external module specifier from the `@external` attribute."]
        module_specifier: String,
        #[doc = "The external export name from the `@external` attribute."]
        export_name: String,
    },
    #[doc = "A Roblox binding without a relative or aliased `ModuleScript` path."]
    #[error("Roblox ModuleScript path {path:?} must start with `./`, `../`, or `@`")]
    InvalidRobloxModulePath {
        #[doc = "The path after the `roblox:` prefix."]
        path: String,
    },
    #[doc = "A Roblox path with an empty segment, a step into a name no module can carry, or an end"]
    #[doc = "at the output folder."]
    #[error(transparent)]
    UnplaceableRobloxModulePath {
        #[doc = "Why the path names no module the build can place."]
        cause: RequirePathRefusal,
    },
    #[doc = "A Roblox path alias that cannot be resolved to a `ModuleScript` instance."]
    #[error("Roblox ModuleScript path {path:?} uses unmapped alias {alias:?}")]
    UnsupportedRobloxModuleAlias {
        #[doc = "The Roblox path after the `roblox:` prefix."]
        path: String,
        #[doc = "The alias at the start of the path."]
        alias: String,
    },
    #[doc = "A Roblox compiler intrinsic received an invalid target string."]
    #[error("Roblox intrinsic {directive:?} has invalid target {target:?}")]
    InvalidRobloxIntrinsicTarget {
        #[doc = "The `@external` specifier, such as `roblox:get`."]
        directive: String,
        #[doc = "The invalid target string given as the external export name."]
        target: String,
    },
    #[doc = "An `insert_record` specifier names a field that cannot appear in a Luau table literal."]
    #[error(
        "Roblox intrinsic {directive:?} has invalid field {field:?}, expected a Luau identifier"
    )]
    InvalidRobloxRecordField {
        #[doc = "The `@external` specifier containing the field."]
        directive: String,
        #[doc = "The invalid field name."]
        field: String,
    },
    #[doc = "An `insert_record` specifier names the same field more than once."]
    #[error("Roblox intrinsic {directive:?} repeats field {field:?}")]
    DuplicateRobloxRecordField {
        #[doc = "The `@external` specifier containing the duplicate."]
        directive: String,
        #[doc = "The repeated field name."]
        field: String,
    },
    #[doc = "A Roblox compiler intrinsic was declared or called with the wrong parameter count."]
    #[error("Roblox intrinsic {directive:?} expects {expected}, got {actual}")]
    InvalidRobloxIntrinsicArity {
        #[doc = "The `@external` specifier, such as `roblox:get`."]
        directive: String,
        #[doc = "Description of the expected parameter count."]
        expected: String,
        #[doc = "The actual parameter or argument count."]
        actual: usize,
    },
    #[doc = "A Roblox intrinsic whose result type does not match its Luau behavior."]
    #[error("Roblox intrinsic {directive:?} must return {expected}, got {actual}")]
    InvalidRobloxIntrinsicReturn {
        #[doc = "The `@external` specifier."]
        directive: String,
        #[doc = "The result type the intrinsic requires."]
        expected: &'static str,
        #[doc = "The result type in the external declaration."]
        actual: String,
    },
    #[doc = "A native returns intrinsic used outside a direct call with a literal callback."]
    #[error("native_returns must be called directly with a literal fn callback")]
    NativeReturnsRequiresLiteral,
    #[doc = "A native callback whose last statement does not give its return values explicitly."]
    #[error(
        "native_returns requires the callback to end with a tuple literal of at least two values"
    )]
    NativeReturnsRequiresTuple,
    #[doc = "A native callback whose parameters exceed the direct Luau function limit."]
    #[error("native_returns supports at most {maximum} fixed parameters, got {actual}")]
    NativeReturnsTooManyParameters {
        #[doc = "The callback's parameter count."]
        actual: usize,
        #[doc = "The maximum direct parameter count."]
        maximum: usize,
    },
    #[doc = "A native return list too wide for the callback's available registers."]
    #[error(
        "native_returns cannot emit {values} return slots with {active_locals} active locals within the {limit}-register budget"
    )]
    NativeReturnsTooWide {
        #[doc = "The number of expressions in the return tuple."]
        values: usize,
        #[doc = "The local slots used before the return list."]
        active_locals: usize,
        #[doc = "The Luau register budget for this frame."]
        limit: usize,
    },
    #[doc = "A module function with no name in the checked syntax tree."]
    #[error("unnamed module function")]
    NamelessFunction,
    #[doc = "A module function with no body in the checked syntax tree."]
    #[error("empty function body for {function_name:?}")]
    EmptyFunction {
        #[doc = "The Gleam function name."]
        function_name: String,
    },
    #[doc = "The checked assignment does not have exactly one subject."]
    #[error("assignment with {count} subjects")]
    AssignmentSubjectCount {
        #[doc = "The number of subjects in the checked assignment."]
        count: usize,
    },
    #[doc = "A checked assignment with an unexpected decision tree."]
    #[error("assignment pattern with decision {decision:?}")]
    AssignmentDecision {
        #[doc = "The decision in the checked pattern that could not be emitted."]
        decision: Box<Decision>,
    },
    #[doc = "A checked case with no matching branch."]
    #[error("case with no matching branch")]
    Case,
    #[doc = "A pattern check the backend cannot emit."]
    #[error("case pattern with check {check:?}")]
    CasePattern {
        #[doc = "The check selected by the Gleam pattern compiler."]
        check: Box<RuntimeCheck>,
    },
    #[doc = "A case binding for a pattern the backend cannot emit."]
    #[error("case binding for {value:?}")]
    CaseBinding {
        #[doc = "The value selected by the Gleam pattern compiler."]
        value: Box<BoundValue>,
    },
    #[doc = "A checked case references a guard missing from the source tree."]
    #[error("missing guard for case clause {index}")]
    MissingCaseGuard {
        #[doc = "The zero-based clause index."]
        index: usize,
    },
    #[doc = "A constant the backend cannot emit."]
    #[error("constant {constant:?}")]
    Constant {
        #[doc = "The constant in the checked syntax tree."]
        constant: Box<TypedConstant>,
    },
    #[doc = "The checked case references a clause missing from the source tree."]
    #[error("missing case clause {index}")]
    MissingCaseClause {
        #[doc = "The zero-based clause index."]
        index: usize,
    },
    #[doc = "An `echo` without an expression or a preceding pipeline value."]
    #[error("echo without a pipeline value")]
    EchoWithoutPipelineValue,
    #[doc = "A bit array segment with a type the backend cannot emit."]
    #[error("unsupported bit array segment type {segment_type:?}")]
    BitArray {
        #[doc = "The unsupported segment type name or description."]
        segment_type: String,
    },
    #[doc = "An invalid expression in the checked syntax tree."]
    #[error("invalid expression")]
    InvalidExpression,
    #[doc = "An invalid guard expression in the checked syntax tree."]
    #[error("invalid guard expression")]
    InvalidGuard,
    #[doc = "An operator or expression received a different number of operands than expected."]
    #[error("expected {expected} operands, got {actual}")]
    UnexpectedOperandCount {
        #[doc = "The expected number of operands."]
        expected: usize,
        #[doc = "The actual number of operands found."]
        actual: usize,
    },
}

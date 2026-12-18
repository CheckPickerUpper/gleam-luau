use std::{
    borrow::Cow,
    collections::{BTreeMap, BTreeSet},
    fmt, iter,
    string::FromUtf8Error,
};

use full_moon::{
    LuaVersion,
    ast::{
        Assignment, BinOp, Call, CompoundAssignment, Expression, Field, FunctionArgs, FunctionCall,
        FunctionName, Index, MethodCall, Prefix, Suffix, Var, VarExpression,
        luau::{
            ElseIfExpression, GenericParameterInfo, IndexedTypeInfo, TypeArgument, TypeDeclaration,
            TypeFieldKey, TypeInfo,
        },
    },
    node::Node,
    tokenizer::{Symbol, Token, TokenReference, TokenType},
    visitors::Visitor,
};
use gleam_luau::{
    ChildLookupFailure, ChildLookupMethod, InstanceProperty, InstanceRoot, NativeRequire,
    RelativeRequire, RequirePath, RequirePathName, RequirePathRefusal, RequireStep,
    ServiceLookupMethod, UncheckedPlace, read_module_name, read_require_route,
    read_require_string_path, resolve_relative_require,
};
use mlua::Lua;
use strum::IntoEnumIterator;

/// A native Luau module name and its UTF-8 source text for `require(...)` scanning.
#[derive(Clone, Copy)]
pub(super) struct LuauModuleSource<'text> {
    /// Gleam-style slash-separated module name without `.luau` suffix.
    pub(super) module_name: &'text str,
    /// Full UTF-8 Luau source text of the module.
    pub(super) source: &'text str,
}

/// Why the build cannot follow a native module's `require`s.
#[derive(Debug, thiserror::Error)]
pub(crate) enum NativeRequireRefusal {
    /// The module is not Luau the parser can read.
    #[error("{module_name} is not Luau the build can read: {}", describe_parse_errors(.errors))]
    UnparsableModule {
        /// The native module.
        module_name: String,
        /// Every error the parser reported.
        errors: Vec<full_moon::Error>,
    },
    /// One or more `require`s in the module name their target in a way the build cannot follow.
    #[error("{module_name}: {}", describe_require_call_refusals(.refusals))]
    UnfollowableRequires {
        /// The native module.
        module_name: String,
        /// Every refused `require`, in source order.
        refusals: Vec<RequireCallRefusal>,
    },
}

/// Why the build cannot follow one `require` in a native module.
#[derive(Debug, thiserror::Error)]
pub(crate) enum RequireCallRefusal {
    /// The call passes no argument, or more than one.
    #[error("line {line}: require takes one module path, found {argument_count} arguments")]
    ArgumentCount {
        /// The line of the `require`.
        line: usize,
        /// How many arguments the call passes.
        argument_count: usize,
    },
    /// The argument names its module through a part the build cannot follow.
    #[error("line {line}: {call} reaches its module through {part}, {reason}")]
    Unfollowable {
        /// The line of the `require`.
        line: usize,
        /// The `require` call as written.
        call: String,
        /// The part of the argument the build cannot follow.
        part: String,
        /// Why the build cannot follow that part.
        reason: UnfollowableReason,
    },
    /// The name `require` appears somewhere other than at the start of a call: read as a value,
    /// given another value, or used as a field or method. A `require` passed around can load a
    /// module the build never sees, and a `require` given another value makes the calls the
    /// build reads load something else.
    #[error(
        "line {line}: require is used here other than in a call require(path); call it directly \
         with the module's path, and give no other value the name require"
    )]
    RequireNotCalled {
        /// The line of the name.
        line: usize,
    },
    /// A name that reaches globals or compiles code at run time, through which a module can
    /// reach `require` without the build seeing it.
    #[error(
        "line {line}: {} reaches globals or code the build cannot read, so a require through it \
         cannot be followed; remove it",
        <&str>::from(*.name)
    )]
    EnvironmentAccess {
        /// The line of the name.
        line: usize,
        /// The name.
        name: EnvironmentName,
    },
    /// `script` or `game` is bound or assigned rather than only read. A `script` or `game`
    /// given another value makes the paths that start from it lead somewhere the build cannot
    /// see. A field or table key of that name is a different thing and is not refused.
    #[error(
        "line {line}: {} is given another value here; leave it to Roblox so \
         the paths that start from it can be followed",
        <&str>::from(*.root)
    )]
    InstanceRootNotRead {
        /// The line of the name.
        line: usize,
        /// The name.
        root: InstanceRoot,
    },
    /// `error` bound or assigned rather than only read; a field or table key of that name is
    /// not refused. The build follows `lookup or
    /// error(...)` as `lookup` because Luau's `error` never returns, which an `error` given
    /// another value can.
    #[error(
        "line {line}: {} is given another value here; leave it to Luau so a path ending in \
         `or {}(...)` can be followed",
        <&str>::from(*.failure),
        <&str>::from(*.failure)
    )]
    LookupFailureNotRead {
        /// The line of the name.
        line: usize,
        /// The name.
        failure: ChildLookupFailure,
    },
    /// A `Name` or `Parent` set on an existing instance reached from an instance global, which
    /// renames or moves an instance the paths `require`s follow may lead through.
    #[error(
        "line {line}: {target} is set here, which renames or moves an instance the paths \
         starting from {root} may lead through; leave it as Roblox places it"
    )]
    InstanceMoved {
        /// The line of the assignment.
        line: usize,
        /// The assigned target as written.
        target: String,
        /// The global the target starts from.
        root: InstanceGlobal,
    },
    /// A removal method called on an existing instance, or read as a value from any instance,
    /// which every instance carries and which can then remove any instance.
    #[error(
        "line {line}: {call} removes or moves instances, or takes the function that does, on a chain \
         starting from {root}; leave the instances the paths may lead through in place"
    )]
    InstanceRemoved {
        /// The line of the method's name.
        line: usize,
        /// The chain as written.
        call: String,
        /// The global the chain starts from.
        root: InstanceGlobal,
    },
    /// An instance indexed by a key only known when the module runs, which can read `Destroy`
    /// or another method that removes instances, to call now or later.
    #[error(
        "line {line}: {call} reads an instance member through a key only known when the module \
         runs, on a chain starting from {root}; name the member, so the build can see it removes \
         nothing"
    )]
    InstanceMethodUnknown {
        /// The line of the key's opening bracket.
        line: usize,
        /// The chain as written.
        call: String,
        /// The global the chain starts from.
        root: InstanceGlobal,
    },
    /// The Debris service reached, whose `AddItem` removes any instance handed to it.
    #[error(
        "line {line}: {call} reaches the Debris service, which removes the instances handed to \
         it; leave the instances the paths may lead through in place"
    )]
    RemovalServiceReached {
        /// The line of the step naming the service.
        line: usize,
        /// The chain as written.
        call: String,
    },
    /// A service looked up by a name the build cannot read, which can be the Debris service.
    #[error(
        "line {line}: {call} looks up a service {reason}, on a chain starting from {root}; pass \
         the service's name as one string, so the build can see it is not Debris"
    )]
    ServiceUnknown {
        /// The line of the lookup.
        line: usize,
        /// The chain as written.
        call: String,
        /// The global the chain starts from.
        root: InstanceGlobal,
        /// Why the build cannot read the service's name.
        reason: ServiceNameUnread,
    },
    /// A method that finds an instance by name, read as a field on an instance that may be the
    /// `DataModel`, so the name it is later called with is not seen as a lookup's name.
    #[error(
        "line {line}: {call} reads a lookup method as a field, on a chain starting from {root}; \
         call it with ':', as game:{method}(\"Name\"), so the build can see what it finds"
    )]
    LookupReadAsField {
        /// The line of the field.
        line: usize,
        /// The chain as written.
        call: String,
        /// The global the chain starts from.
        root: InstanceGlobal,
        /// The method's name.
        method: String,
    },
    /// `debug` read as a value or indexed by a key only known when the module runs, either of
    /// which reaches `debug.loadmodule` without the build seeing its name.
    #[error(
        "line {line}: debug is used here other than as debug.name; name the function, so the \
         build can see it is not loadmodule"
    )]
    DebugLibraryNotNamed {
        /// The line of the name.
        line: usize,
    },
    /// Luau's own lexer refused a string in the path, for example over a bad escape.
    #[error("line {line}: Luau cannot read the string {literal}: {cause}")]
    LuauRefusedLiteral {
        /// The line of the `require`.
        line: usize,
        /// The string as written, quotes included.
        literal: String,
        /// Luau's error for the string.
        #[source]
        cause: Box<mlua::Error>,
    },
    /// A string in the path decodes to bytes that are not UTF-8, so no module can have that name.
    #[error("line {line}: the string {literal} is not UTF-8 text: {cause}")]
    LiteralNotUtf8 {
        /// The line of the `require`.
        line: usize,
        /// The string as written, quotes included.
        literal: String,
        /// The UTF-8 decoding error.
        #[source]
        cause: FromUtf8Error,
    },
    /// The path cannot be read, or ends at no module the build places.
    #[error("line {line}: {cause}")]
    UnreadablePath {
        /// The line of the `require`.
        line: usize,
        /// Why the path names no module.
        #[source]
        cause: RequirePathRefusal,
    },
}

/// Why the build cannot follow one part of a `require` argument.
#[derive(Debug, thiserror::Error)]
pub(crate) enum UnfollowableReason {
    /// A variable, call result or computed string, only known when the module runs.
    #[error(
        "which is only known when the module runs; write the path inline, as \"./name\" or \
         script.Parent:FindFirstChild(\"name\")"
    )]
    RunTimeValue,
    /// A `.name` or `["name"]` step other than `Parent`, which Roblox reads as the instance's
    /// property of that name when it has one, and as a child only otherwise.
    #[error(
        "which Roblox reads as a property wherever the instance has one of that name; find the \
         child with :FindFirstChild(\"name\") or :WaitForChild(\"name\")"
    )]
    PropertyOrChild,
    /// A method other than `FindFirstChild` or `WaitForChild`.
    #[error("a method the build cannot follow; use FindFirstChild or WaitForChild")]
    UnknownMethod,
    /// A `FindFirstChild` search through every descendant.
    #[error("a recursive search, which can find a module anywhere below; name its path")]
    RecursiveSearch,
    /// A child lookup whose arguments are not a name and an optional flag or timeout.
    #[error(
        "with arguments the build cannot read; pass the child's name, then FindFirstChild's false \
         or WaitForChild's timeout"
    )]
    LookupArguments,
    /// A `GetService` or `FindService` step whose service the build cannot read.
    #[error(
        "which looks up a service {0}; pass the service's name as one string, as \
         game:GetService(\"ReplicatedStorage\")"
    )]
    ServiceName(ServiceNameUnread),
}

/// The global that loads a module.
#[derive(Clone, Copy, strum::EnumString, strum::IntoStaticStr)]
#[strum(serialize_all = "lowercase")]
enum ModuleLoader {
    Require,
}

/// The library one of whose functions, `loadmodule`, loads a module as `require` does.
#[derive(Clone, Copy, strum::EnumString)]
#[strum(serialize_all = "lowercase")]
enum ModuleLoadingLibrary {
    Debug,
}

/// The methods Roblox's API dump lists that take instances out of their place in the tree:
/// they destroy or move the instance called on, its children, or an instance handed to them.
/// The deprecated lowercase spellings Roblox still runs are read too.
#[derive(Clone, Copy, strum::EnumString)]
enum InstanceRemovalMethod {
    #[strum(serialize = "Destroy", serialize = "destroy")]
    Destroy,
    #[strum(serialize = "Remove", serialize = "remove")]
    Remove,
    ClearAllChildren,
    /// `BasePart`, `Model` and `Workspace`.
    #[strum(serialize = "BreakJoints", serialize = "breakJoints")]
    BreakJoints,
    /// `Humanoid`: moves the tool into the character.
    EquipTool,
    /// `Humanoid`: moves the character's tools into the backpack.
    UnequipTools,
    /// `Humanoid`: moves the accessory into the character.
    AddAccessory,
    /// `Humanoid`: destroys the character's accessories.
    RemoveAccessories,
    /// `Humanoid`: destroys the body part it replaces.
    ReplaceBodyPartR15,
    /// `Humanoid`: replaces the character's parts and accessories.
    ApplyDescription,
    ApplyDescriptionAsync,
    ApplyDescriptionReset,
    ApplyDescriptionResetAsync,
    /// `Player`: destroys the old character.
    LoadCharacter,
    LoadCharacterAsync,
    LoadCharacterBlocking,
    LoadCharacterWithAvatarRules,
    LoadCharacterWithHumanoidDescription,
    LoadCharacterWithHumanoidDescriptionAsync,
    /// `Player`: destroys the character.
    RemoveCharacter,
    /// `Player`: destroys the character's accessories and clothing.
    ClearCharacterAppearance,
    /// `Player`: removes the player and its character.
    Kick,
}

/// The service that removes the instances handed to it.
#[derive(Clone, Copy, strum::EnumString)]
enum InstanceRemovalService {
    Debris,
}

/// The removal service's method that takes an instance out of the tree after a delay, with
/// its deprecated lowercase spelling.
#[derive(Clone, Copy, strum::EnumString)]
enum InstanceRemovalServiceMethod {
    #[strum(serialize = "AddItem", serialize = "addItem")]
    AddItem,
}

/// The method that makes a new instance from an existing one, with its deprecated lowercase
/// spelling.
#[derive(Clone, Copy, strum::EnumString)]
enum InstanceCopyMethod {
    #[strum(serialize = "Clone", serialize = "clone")]
    Clone,
}

/// The methods, besides the child lookups a `require` path may use, that return an instance
/// below the one they are called on.
#[derive(Clone, Copy, strum::EnumString)]
enum DescendantLookupMethod {
    FindFirstChildOfClass,
    FindFirstChildWhichIsA,
    FindFirstDescendant,
}

/// What a method does with the instance it is called on, read from the method's name.
#[derive(Clone, Copy)]
enum InstanceMethodKind {
    /// Takes the instance, or its children, out of the tree.
    Removal,
    /// The removal service's `AddItem`, which takes the instance handed to it out of the tree.
    DelayedRemoval,
    /// Makes a new instance from the one it is called on.
    Copy,
    /// Returns an instance below the one it is called on.
    ChildLookup,
    /// Returns a service of the `DataModel` it is called on.
    ServiceLookup,
    /// Any other method, which may return any instance.
    Other,
}

/// Why the build cannot read which service a `GetService` or `FindService` call names.
#[derive(Debug, Clone, Copy, thiserror::Error)]
pub(crate) enum ServiceNameUnread {
    /// The name is a variable, call result or computed string.
    #[error("by a name only known when the module runs")]
    RunTimeName,
    /// The call passes no argument, more than one, or a table.
    #[error("with arguments other than one service name")]
    OtherArguments,
}

/// The globals other than `script` and `game` that reach existing instances: `Game` is `game`,
/// `workspace` and `Workspace` are its `Workspace` service, and `stats` and `Stats` return its
/// `Stats` service. The scan reads a call on any existing instance's value as reaching one
/// that may be the `DataModel`, so `stats().Parent` is read as the `DataModel` it is.
#[derive(Debug, Clone, Copy, strum::EnumString, strum::IntoStaticStr)]
pub(crate) enum InstanceRootAlias {
    /// `Game`.
    #[strum(serialize = "Game")]
    Game,
    /// `workspace`.
    #[strum(serialize = "workspace")]
    Workspace,
    /// `Workspace`.
    #[strum(serialize = "Workspace")]
    WorkspaceCapitalized,
    /// `stats`, with its deprecated spelling `Stats`.
    #[strum(to_string = "stats", serialize = "Stats")]
    Stats,
}

/// The global that makes new instances, every one of which carries the same removal methods
/// as an existing instance.
#[derive(Debug, Clone, Copy, strum::EnumString, strum::IntoStaticStr)]
pub(crate) enum InstanceLibrary {
    /// `Instance`, as in `Instance.new("Folder")`.
    Instance,
}

/// A global an instance chain starts from.
#[derive(Debug, Clone, Copy)]
pub(crate) enum InstanceGlobal {
    /// `script` or `game`.
    Root(InstanceRoot),
    /// Another name for `game` or its `Workspace`.
    Alias(InstanceRootAlias),
    /// `Instance`.
    Library(InstanceLibrary),
}

impl fmt::Display for InstanceGlobal {
    fn fmt(&self, formatter: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            Self::Root(root) => formatter.write_str(<&str>::from(*root)),
            Self::Alias(alias) => formatter.write_str(<&str>::from(*alias)),
            Self::Library(library) => formatter.write_str(<&str>::from(*library)),
        }
    }
}

/// Whether an existing instance may be the `DataModel` itself, the one instance whose
/// children include the Debris service.
#[derive(Clone, Copy)]
enum InstancePlace {
    MayBeDataModel,
    BelowDataModel,
}

/// What a chain has reached after its steps so far.
#[derive(Clone, Copy)]
enum ChainPosition {
    /// The `Instance` library or one of its functions, before any instance is made.
    InstanceLibrary,
    /// An instance already in the tree, which the paths `require`s follow may lead through.
    ExistingInstance { place: InstancePlace },
    /// An instance made when the module runs, by `Instance.new` or `:Clone()`, or one below it.
    NewInstance,
}

/// The global an instance chain starts from, and what it reaches before any step.
struct InstanceChainRoot {
    global: InstanceGlobal,
    position: ChainPosition,
}

/// The globals that reach the module's environment or compile code at run time, through which
/// a module can reach `require` under a name the build cannot see.
#[derive(Debug, Clone, Copy, strum::EnumString, strum::IntoStaticStr, strum::EnumIter)]
pub(crate) enum EnvironmentName {
    /// The table of globals, where `_G["re" .. "quire"]` is `require`.
    #[strum(serialize = "_G")]
    GlobalTable,
    /// Reads a function's environment, which holds `require`.
    #[strum(serialize = "getfenv")]
    ReadEnvironment,
    /// Replaces a function's environment, so `require` in it can name something else.
    #[strum(serialize = "setfenv")]
    ReplaceEnvironment,
    /// Compiles source text, whose `require`s the build never reads.
    #[strum(serialize = "loadstring")]
    CompileText,
    /// `debug.loadmodule`, which loads a `ModuleScript` as `require` does.
    #[strum(serialize = "loadmodule")]
    LoadModule,
}

/// The property that renames an instance when set. `Parent`, which moves it, is the library's
/// `InstanceProperty`.
#[derive(Clone, Copy, strum::EnumString)]
enum InstanceNameProperty {
    Name,
}

/// One native module being scanned, with the Luau engine that decodes its string literals.
struct NativeModuleScan<'scan> {
    module_name: &'scan str,
    /// The module's text, which refusals quote code from.
    source: &'scan str,
    luau: &'scan Lua,
}

/// The `require` call being read: its line and the call as written.
struct RequireCall {
    line: usize,
    call: String,
}

/// What one `require` call names.
enum RequireCallReading {
    /// A module the build places, or a place outside the output folder that the build warns
    /// it cannot check.
    Followed(NativeRequire),
    /// A `require` the build cannot follow.
    Refused(RequireCallRefusal),
}

/// What the scan has found so far.
struct FoundRequires {
    requires: BTreeSet<NativeRequire>,
    refusals: Vec<RequireCallRefusal>,
    /// The line of every `require` name in the module, by its byte offset.
    require_names: BTreeMap<usize, usize>,
    /// The byte offset of every `require` name that starts a call the scan read.
    called_require_names: BTreeSet<usize>,
    /// Every `script`, `game` and `error` name in the module, by its byte offset.
    guarded_names: BTreeMap<usize, GuardedName>,
    /// The byte offset of every name read as a value, such as the start of `script.Parent`.
    read_names: BTreeSet<usize>,
    /// The byte offset of every name that only names a field, method or type, such as `game`
    /// in `settings.game` or `{ game = "chess" }`, which can never be the global of that name.
    field_names: BTreeSet<usize>,
}

/// A global the scan reads `require` paths through, so a module may only read it, never bind
/// or assign it.
#[derive(Clone, Copy)]
enum GuardedGlobal {
    /// `script` or `game`, where paths start.
    Root(InstanceRoot),
    /// `error`, which ends a `lookup or error(...)` step without giving a value.
    LookupFailure(ChildLookupFailure),
}

/// One `script`, `game` or `error` name in a module.
struct GuardedName {
    line: usize,
    global: GuardedGlobal,
}

/// Walks a parsed module and reads every `require` in it.
struct RequireCallVisitor<'scan> {
    scan: NativeModuleScan<'scan>,
    found: FoundRequires,
}

impl Visitor for RequireCallVisitor<'_> {
    fn visit_function_call(&mut self, call: &FunctionCall) {
        record_read_prefix(&mut self.found, call.prefix());
        record_debug_lookup(&mut self.found, call.prefix(), call.suffixes());
        record_instance_removal(
            &self.scan,
            &mut self.found,
            call.prefix(),
            call.suffixes(),
            &written_text(&self.scan, call),
        );
        read_require_chain(&self.scan, &mut self.found, call.prefix(), call.suffixes());
    }

    fn visit_var_expression(&mut self, var: &VarExpression) {
        record_read_prefix(&mut self.found, var.prefix());
        record_debug_lookup(&mut self.found, var.prefix(), var.suffixes());
        record_instance_removal(
            &self.scan,
            &mut self.found,
            var.prefix(),
            var.suffixes(),
            &written_text(&self.scan, var),
        );
        read_require_chain(&self.scan, &mut self.found, var.prefix(), var.suffixes());
    }

    fn visit_index(&mut self, index: &Index) {
        if let Index::Dot { name, .. } = index {
            record_field_name(&mut self.found, name);
        }
        record_environment_key(&self.scan, &mut self.found, index);
    }

    fn visit_method_call(&mut self, method: &MethodCall) {
        record_field_name(&mut self.found, method.name());
    }

    fn visit_field(&mut self, field: &Field) {
        if let Field::NameKey { key, .. } = field {
            record_field_name(&mut self.found, key);
        }
    }

    /// In `function settings.game.require()`, every name after the first is a field.
    fn visit_function_name(&mut self, function_name: &FunctionName) {
        for name in function_name
            .names()
            .iter()
            .skip(1)
            .chain(function_name.method_name())
        {
            record_field_name(&mut self.found, name);
        }
    }

    fn visit_type_field_key(&mut self, key: &TypeFieldKey) {
        if let TypeFieldKey::Name(name) = key {
            record_field_name(&mut self.found, name);
        }
    }

    // Types have names of their own, apart from values: `game` in `(game: DataModel) -> ()`
    // or `local function f<game>()` is never the global. Only `typeof(...)` holds a value,
    // whose names are read as values.

    fn visit_type_declaration(&mut self, declaration: &TypeDeclaration) {
        record_field_name(&mut self.found, declaration.type_name());
    }

    fn visit_type_argument(&mut self, argument: &TypeArgument) {
        if let Some((name, _)) = argument.name() {
            record_field_name(&mut self.found, name);
        }
    }

    fn visit_generic_parameter_info(&mut self, parameter: &GenericParameterInfo) {
        match parameter {
            GenericParameterInfo::Name(name) | GenericParameterInfo::Variadic { name, .. } => {
                record_field_name(&mut self.found, name);
            }
            // Any form a later full_moon adds names no value either.
            _ => {}
        }
    }

    fn visit_type_info(&mut self, type_info: &TypeInfo) {
        match type_info {
            TypeInfo::Basic(name)
            | TypeInfo::Generic { base: name, .. }
            | TypeInfo::GenericPack { name, .. }
            | TypeInfo::VariadicPack { name, .. }
            | TypeInfo::Module { module: name, .. } => record_field_name(&mut self.found, name),
            TypeInfo::Array { .. }
            | TypeInfo::String(_)
            | TypeInfo::Boolean(_)
            | TypeInfo::Callback { .. }
            | TypeInfo::Intersection(_)
            | TypeInfo::Optional { .. }
            | TypeInfo::Table { .. }
            | TypeInfo::Typeof { .. }
            | TypeInfo::Tuple { .. }
            | TypeInfo::Union(_)
            | TypeInfo::Variadic { .. }
            | _ => {}
        }
    }

    fn visit_indexed_type_info(&mut self, type_info: &IndexedTypeInfo) {
        match type_info {
            IndexedTypeInfo::Basic(name) | IndexedTypeInfo::Generic { base: name, .. } => {
                record_field_name(&mut self.found, name);
            }
            // Any form a later full_moon adds names no value either.
            _ => {}
        }
    }

    fn visit_assignment(&mut self, assignment: &Assignment) {
        for target in assignment.variables() {
            record_instance_move(&self.scan, &mut self.found, target);
        }
    }

    fn visit_compound_assignment(&mut self, assignment: &CompoundAssignment) {
        record_instance_move(&self.scan, &mut self.found, assignment.lhs());
    }

    fn visit_expression(&mut self, expression: &Expression) {
        let Expression::Var(Var::Name(name)) = expression else {
            return;
        };
        record_debug_value(&mut self.found, name);
        self.found
            .read_names
            .insert(name.token().start_position().bytes());
    }

    /// Notes every `require`, `script` and `game` name, wherever it sits, and refuses every
    /// global that reaches the environment. A name token is the one place every use of a name
    /// passes through, so no form of binding, assignment, field or method gets past the scan.
    fn visit_identifier(&mut self, identifier: &Token) {
        // full_moon visits a node before the name tokens inside it, so a field's name is known
        // by now.
        if self
            .found
            .field_names
            .contains(&identifier.start_position().bytes())
        {
            return;
        }
        let name = identifier.to_string();
        match name.parse::<ModuleLoader>() {
            Ok(ModuleLoader::Require) => {
                let position = identifier.start_position();
                self.found
                    .require_names
                    .insert(position.bytes(), position.line());
            }
            // strum's parse error carries nothing: the name is simply not `require`.
            Err(_) => record_other_name(&mut self.found, &name, identifier),
        }
    }
}

/// A node as written in the module, without the comments and whitespace around it, so a
/// refusal quotes the code alone, never a comment such as the one a runtime copy starts with.
fn written_text(scan: &NativeModuleScan<'_>, node: &(impl Node + fmt::Display)) -> String {
    // full_moon ends some bracketed nodes' ranges before their closing bracket, so the span
    // runs from the first token's start to the furthest token's end.
    let start = node
        .tokens()
        .map(|token| token.token().start_position().bytes())
        .min();
    let end = node
        .tokens()
        .map(|token| token.token().end_position().bytes())
        .max();
    let written = start
        .zip(end)
        .and_then(|(start, end)| scan.source.get(start..end));
    match written {
        Some(written) => written.to_owned(),
        // Only a node with no tokens has no position, and it prints as nothing but trivia.
        None => node.to_string().trim().to_owned(),
    }
}

fn record_field_name(found: &mut FoundRequires, name: &TokenReference) {
    found
        .field_names
        .insert(name.token().start_position().bytes());
}

/// Notes the name a chain starts from as read.
fn record_read_prefix(found: &mut FoundRequires, prefix: &Prefix) {
    let Prefix::Name(name) = prefix else {
        return;
    };
    found
        .read_names
        .insert(name.token().start_position().bytes());
}

/// The instance global a chain starts from, with the name as written and what the chain's
/// prefix reaches before its own steps. A prefix in parentheses or a type assertion, as
/// `(script.Parent :: any)`, reaches what its own steps reach.
fn find_instance_chain_root<'chain>(
    scan: &NativeModuleScan<'_>,
    prefix: &'chain Prefix,
) -> Option<(&'chain TokenReference, InstanceChainRoot)> {
    match prefix {
        Prefix::Name(name) => read_named_chain_root(name),
        Prefix::Expression(expression) => find_expression_chain_root(scan, expression),
        // Any form a later full_moon adds starts from no name the scan knows.
        _ => None,
    }
}

fn read_named_chain_root(name: &TokenReference) -> Option<(&TokenReference, InstanceChainRoot)> {
    let root = read_instance_chain_root(&name.token().to_string())?;
    Some((name, root))
}

/// What an expression a chain starts from reaches. The value of an `if` expression, or of
/// `and` or `or`, is any of its branches, so one branch from an instance global makes it an
/// instance that may be the `DataModel`. Every other expression makes no instance.
fn find_expression_chain_root<'chain>(
    scan: &NativeModuleScan<'_>,
    expression: &'chain Expression,
) -> Option<(&'chain TokenReference, InstanceChainRoot)> {
    match expression {
        Expression::Parentheses { expression, .. }
        | Expression::TypeAssertion { expression, .. } => {
            find_expression_chain_root(scan, expression)
        }
        Expression::Var(Var::Name(name)) => read_named_chain_root(name),
        Expression::Var(Var::Expression(chain)) => {
            follow_instance_chain(scan, chain.prefix(), chain.suffixes())
        }
        Expression::FunctionCall(call) => {
            follow_instance_chain(scan, call.prefix(), call.suffixes())
        }
        Expression::IfExpression(branches) => {
            let values = iter::once(branches.if_expression())
                .chain(
                    branches
                        .else_if_expressions()
                        .into_iter()
                        .flatten()
                        .map(ElseIfExpression::expression),
                )
                .chain(iter::once(branches.else_expression()));
            find_branch_chain_root(scan, values)
        }
        Expression::BinaryOperator {
            lhs,
            binop: BinOp::And(_) | BinOp::Or(_),
            rhs,
        } => find_branch_chain_root(scan, [lhs.as_ref(), rhs.as_ref()].into_iter()),
        Expression::Var(_) | _ => None,
    }
}

/// What a chain reaches after all its steps.
fn follow_instance_chain<'chain>(
    scan: &NativeModuleScan<'_>,
    prefix: &'chain Prefix,
    suffixes: impl Iterator<Item = &'chain Suffix>,
) -> Option<(&'chain TokenReference, InstanceChainRoot)> {
    let (root_name, root) = find_instance_chain_root(scan, prefix)?;
    let position = read_chain_steps(scan, suffixes).fold(root.position, |position, step| {
        position_after_step(position, &step)
    });
    Some((
        root_name,
        InstanceChainRoot {
            global: root.global,
            position,
        },
    ))
}

fn find_branch_chain_root<'chain>(
    scan: &NativeModuleScan<'_>,
    mut branches: impl Iterator<Item = &'chain Expression>,
) -> Option<(&'chain TokenReference, InstanceChainRoot)> {
    let (root_name, root) = branches.find_map(|branch| find_expression_chain_root(scan, branch))?;
    Some((
        root_name,
        InstanceChainRoot {
            global: root.global,
            position: ChainPosition::ExistingInstance {
                place: InstancePlace::MayBeDataModel,
            },
        },
    ))
}

/// Reads a name as an instance global. A name that is none of them starts no instance chain.
fn read_instance_chain_root(name: &str) -> Option<InstanceChainRoot> {
    if let Ok(root) = name.parse::<InstanceRoot>() {
        let place = match root {
            InstanceRoot::Script => InstancePlace::BelowDataModel,
            InstanceRoot::Game => InstancePlace::MayBeDataModel,
        };
        return Some(InstanceChainRoot {
            global: InstanceGlobal::Root(root),
            position: ChainPosition::ExistingInstance { place },
        });
    }
    if let Ok(alias) = name.parse::<InstanceRootAlias>() {
        let place = match alias {
            InstanceRootAlias::Game => InstancePlace::MayBeDataModel,
            InstanceRootAlias::Workspace
            | InstanceRootAlias::WorkspaceCapitalized
            | InstanceRootAlias::Stats => InstancePlace::BelowDataModel,
        };
        return Some(InstanceChainRoot {
            global: InstanceGlobal::Alias(alias),
            position: ChainPosition::ExistingInstance { place },
        });
    }
    if let Ok(library) = name.parse::<InstanceLibrary>() {
        return Some(InstanceChainRoot {
            global: InstanceGlobal::Library(library),
            position: ChainPosition::InstanceLibrary,
        });
    }
    None
}

/// What a chain has reached after `step`. Every step that may hand back an existing instance
/// leads to one: a new instance's `.Parent`, or a property such as an `ObjectValue`'s `.Value`,
/// is an instance already in the tree.
fn position_after_step(position: ChainPosition, step: &InstanceStep<'_>) -> ChainPosition {
    match (position, step) {
        // `Instance.new` is still a function; calling it makes the instance.
        (ChainPosition::InstanceLibrary, InstanceStep::Field { .. }) => {
            ChainPosition::InstanceLibrary
        }
        (
            ChainPosition::InstanceLibrary,
            InstanceStep::Method { .. }
            | InstanceStep::Call
            | InstanceStep::RunTimeKey { .. }
            | InstanceStep::Element
            | InstanceStep::UnreadableKey { .. }
            | InstanceStep::Unnamed,
        ) => ChainPosition::NewInstance,
        (
            ChainPosition::ExistingInstance { .. } | ChainPosition::NewInstance,
            InstanceStep::Method { kind, .. },
        ) => position_after_method(position, *kind),
        (
            ChainPosition::ExistingInstance { .. } | ChainPosition::NewInstance,
            InstanceStep::Field { name, .. },
        ) => position_after_field(name),
        (
            ChainPosition::ExistingInstance { .. } | ChainPosition::NewInstance,
            InstanceStep::Call
            | InstanceStep::RunTimeKey { .. }
            | InstanceStep::Element
            | InstanceStep::UnreadableKey { .. }
            | InstanceStep::Unnamed,
        ) => ChainPosition::ExistingInstance {
            place: InstancePlace::MayBeDataModel,
        },
    }
}

/// What a method call reaches: a copy is new, a child of a new instance is new, a child or
/// service of an existing one is below the `DataModel`, and any other method may return any
/// instance.
fn position_after_method(position: ChainPosition, kind: InstanceMethodKind) -> ChainPosition {
    match (kind, position) {
        (
            InstanceMethodKind::Copy,
            ChainPosition::InstanceLibrary
            | ChainPosition::ExistingInstance { .. }
            | ChainPosition::NewInstance,
        )
        | (
            InstanceMethodKind::ChildLookup,
            ChainPosition::InstanceLibrary | ChainPosition::NewInstance,
        ) => ChainPosition::NewInstance,
        (InstanceMethodKind::ChildLookup, ChainPosition::ExistingInstance { .. })
        | (
            InstanceMethodKind::ServiceLookup,
            ChainPosition::InstanceLibrary
            | ChainPosition::ExistingInstance { .. }
            | ChainPosition::NewInstance,
        ) => ChainPosition::ExistingInstance {
            place: InstancePlace::BelowDataModel,
        },
        (
            InstanceMethodKind::Removal
            | InstanceMethodKind::DelayedRemoval
            | InstanceMethodKind::Other,
            ChainPosition::InstanceLibrary
            | ChainPosition::ExistingInstance { .. }
            | ChainPosition::NewInstance,
        ) => ChainPosition::ExistingInstance {
            place: InstancePlace::MayBeDataModel,
        },
    }
}

/// What a `.name` or `["name"]` field reaches: `Parent` can climb to the `DataModel`, and any
/// other field is a child or a property, either below it.
fn position_after_field(name: &FieldName) -> ChainPosition {
    match name {
        FieldName::Parent => ChainPosition::ExistingInstance {
            place: InstancePlace::MayBeDataModel,
        },
        FieldName::Name | FieldName::RemovalService(_) | FieldName::Member { .. } => {
            ChainPosition::ExistingInstance {
                place: InstancePlace::BelowDataModel,
            }
        }
    }
}

/// What a `.name` or `["name"]` step names, read once from the text of its name.
enum FieldName {
    /// `Parent`, which can climb to the `DataModel`, and which moves the instance when set.
    Parent,
    /// `Name`, which renames the instance when set.
    Name,
    /// The Debris service, as the `DataModel`'s child.
    RemovalService(InstanceRemovalService),
    /// Any other child or property, with what it does when it is one of the methods every
    /// instance carries, read as a value.
    Member {
        kind: InstanceMethodKind,
        name: String,
    },
}

fn read_field_name(name: &[u8]) -> FieldName {
    // No Roblox property, method or service has a name that is anything but UTF-8 text.
    let Ok(name) = str::from_utf8(name) else {
        return FieldName::Member {
            kind: InstanceMethodKind::Other,
            name: String::from_utf8_lossy(name).into_owned(),
        };
    };
    // The sets are disjoint, so at most one parse succeeds; strum's parse errors carry nothing.
    match (
        name.parse::<InstanceProperty>(),
        name.parse::<InstanceNameProperty>(),
        name.parse::<InstanceRemovalService>(),
    ) {
        (Ok(InstanceProperty::Parent), _, _) => FieldName::Parent,
        (_, Ok(InstanceNameProperty::Name), _) => FieldName::Name,
        (_, _, Ok(service)) => FieldName::RemovalService(service),
        (Err(_), Err(_), Err(_)) => FieldName::Member {
            kind: read_instance_method(name),
            name: name.to_owned(),
        },
    }
}

/// Reads what a method does from its name.
fn read_instance_method(name: &str) -> InstanceMethodKind {
    // The sets are disjoint, so at most one parse succeeds; strum's parse errors carry nothing.
    match (
        name.parse::<InstanceRemovalMethod>(),
        name.parse::<InstanceRemovalServiceMethod>(),
        name.parse::<InstanceCopyMethod>(),
        name.parse::<ServiceLookupMethod>(),
        name.parse::<ChildLookupMethod>(),
        name.parse::<DescendantLookupMethod>(),
    ) {
        (
            Ok(
                InstanceRemovalMethod::Destroy
                | InstanceRemovalMethod::Remove
                | InstanceRemovalMethod::ClearAllChildren
                | InstanceRemovalMethod::BreakJoints
                | InstanceRemovalMethod::EquipTool
                | InstanceRemovalMethod::UnequipTools
                | InstanceRemovalMethod::AddAccessory
                | InstanceRemovalMethod::RemoveAccessories
                | InstanceRemovalMethod::ReplaceBodyPartR15
                | InstanceRemovalMethod::ApplyDescription
                | InstanceRemovalMethod::ApplyDescriptionAsync
                | InstanceRemovalMethod::ApplyDescriptionReset
                | InstanceRemovalMethod::ApplyDescriptionResetAsync
                | InstanceRemovalMethod::LoadCharacter
                | InstanceRemovalMethod::LoadCharacterAsync
                | InstanceRemovalMethod::LoadCharacterBlocking
                | InstanceRemovalMethod::LoadCharacterWithAvatarRules
                | InstanceRemovalMethod::LoadCharacterWithHumanoidDescription
                | InstanceRemovalMethod::LoadCharacterWithHumanoidDescriptionAsync
                | InstanceRemovalMethod::RemoveCharacter
                | InstanceRemovalMethod::ClearCharacterAppearance
                | InstanceRemovalMethod::Kick,
            ),
            _,
            _,
            _,
            _,
            _,
        ) => InstanceMethodKind::Removal,
        (_, Ok(InstanceRemovalServiceMethod::AddItem), _, _, _, _) => {
            InstanceMethodKind::DelayedRemoval
        }
        (_, _, Ok(InstanceCopyMethod::Clone), _, _, _) => InstanceMethodKind::Copy,
        (_, _, _, Ok(ServiceLookupMethod::GetService | ServiceLookupMethod::FindService), _, _) => {
            InstanceMethodKind::ServiceLookup
        }
        (
            _,
            _,
            _,
            _,
            Ok(ChildLookupMethod::FindFirstChild | ChildLookupMethod::WaitForChild),
            _,
        )
        | (
            _,
            _,
            _,
            _,
            _,
            Ok(
                DescendantLookupMethod::FindFirstChildOfClass
                | DescendantLookupMethod::FindFirstChildWhichIsA
                | DescendantLookupMethod::FindFirstDescendant,
            ),
        ) => InstanceMethodKind::ChildLookup,
        (Err(_), Err(_), Err(_), Err(_), Err(_), Err(_)) => InstanceMethodKind::Other,
    }
}

/// The removal service `name` names, if it names one.
fn read_removal_service(name: &[u8]) -> Option<InstanceRemovalService> {
    match str::from_utf8(name).map(str::parse::<InstanceRemovalService>) {
        Ok(Ok(service)) => Some(service),
        // strum's parse error carries nothing, and no service's name is anything but UTF-8
        // text: the name is not a removal service's.
        Ok(Err(_)) | Err(_) => None,
    }
}

/// Refuses an assignment target reached from an existing instance whose last step sets `Name`
/// or `Parent`, by name or through a key only known when the module runs. Setting either on a
/// new instance, such as a `:Clone()`, only adds an instance.
fn record_instance_move(scan: &NativeModuleScan<'_>, found: &mut FoundRequires, target: &Var) {
    let Var::Expression(target_chain) = target else {
        return;
    };
    let Some((root_name, root)) = find_instance_chain_root(scan, target_chain.prefix()) else {
        return;
    };
    let mut steps: Vec<InstanceStep<'_>> =
        read_chain_steps(scan, target_chain.suffixes()).collect();
    let Some(last) = steps.pop() else {
        return;
    };
    let mut position = root.position;
    for step in steps {
        position = position_after_step(position, &step);
        match step {
            // The same string is refused once however many checks read it.
            InstanceStep::UnreadableKey { refusal } => found.refusals.push(refusal),
            InstanceStep::Method { .. }
            | InstanceStep::Field { .. }
            | InstanceStep::RunTimeKey { .. }
            | InstanceStep::Element
            | InstanceStep::Call
            | InstanceStep::Unnamed => {}
        }
    }
    match position {
        ChainPosition::ExistingInstance { .. } => {}
        ChainPosition::InstanceLibrary | ChainPosition::NewInstance => return,
    }
    let root = root.global;
    let line = token_line(root_name);
    match last {
        // A key only known at run time can be `Name` or `Parent`.
        InstanceStep::Field {
            name: FieldName::Parent | FieldName::Name,
            ..
        }
        | InstanceStep::RunTimeKey { .. } => push_instance_move(scan, found, (line, target, root)),
        InstanceStep::UnreadableKey { refusal } => found.refusals.push(refusal),
        // A call ends no assignment target, and a numbered element is a list's, not a member.
        InstanceStep::Field {
            name: FieldName::RemovalService(_) | FieldName::Member { .. },
            ..
        }
        | InstanceStep::Method { .. }
        | InstanceStep::Element
        | InstanceStep::Call
        | InstanceStep::Unnamed => {}
    }
}

/// One step of an instance chain, as the move and removal checks read it.
enum InstanceStep<'chain> {
    /// `:name(...)`: a method called on the instance.
    Method {
        method: &'chain MethodCall,
        kind: InstanceMethodKind,
        line: usize,
    },
    /// `.name` or `["name"]`: a field read.
    Field { name: FieldName, line: usize },
    /// `[key]` with a key only known when the module runs.
    RunTimeKey { line: usize },
    /// `[1]`: a numbered element, as of the list `:GetChildren()` returns. No instance member
    /// has a number for its name, so the key reads no method.
    Element,
    /// `["..."]` with a string Luau cannot read.
    UnreadableKey { refusal: RequireCallRefusal },
    /// `(...)`, `"..."` or `{...}`: a call of the value the chain has reached.
    Call,
    /// A form a later `full_moon` adds, which names nothing the scan knows.
    Unnamed,
}

/// What a `[key]` on a chain holds.
enum InstanceKey<'key> {
    /// A string literal naming a member.
    Text(&'key TokenReference),
    /// A number literal, which no member is named by.
    Number,
    /// A key only known when the module runs.
    RunTime,
}

fn read_instance_key(expression: &Expression) -> InstanceKey<'_> {
    match expression {
        Expression::Parentheses { expression, .. }
        | Expression::TypeAssertion { expression, .. } => read_instance_key(expression),
        Expression::Number(_) => InstanceKey::Number,
        Expression::String(_) | Expression::InterpolatedString(_) => {
            match read_literal(expression) {
                LiteralReading::Literal(literal) => InstanceKey::Text(literal),
                LiteralReading::RunTimeValue => InstanceKey::RunTime,
            }
        }
        // Any other form, and any form a later full_moon adds, is only known when the module
        // runs.
        Expression::Var(_) | _ => InstanceKey::RunTime,
    }
}

/// The steps of a chain. A type instantiation, as `<<any>>` in `x[k]<<any>>(y)`, only states a
/// type, so the value passes through it unchanged and it is no step.
fn read_chain_steps<'chain>(
    scan: &NativeModuleScan<'_>,
    suffixes: impl Iterator<Item = &'chain Suffix>,
) -> impl Iterator<Item = InstanceStep<'chain>> {
    suffixes
        .filter(|suffix| !matches!(suffix, Suffix::TypeInstantiation(_)))
        .map(|suffix| read_chain_step(scan, suffix))
}

fn read_chain_step<'chain>(
    scan: &NativeModuleScan<'_>,
    suffix: &'chain Suffix,
) -> InstanceStep<'chain> {
    match suffix {
        Suffix::Call(Call::MethodCall(method)) => InstanceStep::Method {
            method,
            kind: read_instance_method(&method.name().token().to_string()),
            line: token_line(method.name()),
        },
        Suffix::Call(Call::AnonymousCall(_)) => InstanceStep::Call,
        Suffix::Index(Index::Dot { name, .. }) => InstanceStep::Field {
            name: read_field_name(name.token().to_string().as_bytes()),
            line: token_line(name),
        },
        Suffix::Index(Index::Brackets {
            brackets,
            expression,
        }) => {
            let line = token_line(brackets.tokens().0);
            match read_instance_key(expression) {
                InstanceKey::Text(literal) => match decode_string_bytes(scan, line, literal) {
                    Ok(name) => InstanceStep::Field {
                        name: read_field_name(&name),
                        line,
                    },
                    Err(refusal) => InstanceStep::UnreadableKey { refusal },
                },
                InstanceKey::Number => InstanceStep::Element,
                InstanceKey::RunTime => InstanceStep::RunTimeKey { line },
            }
        }
        // Any form a later full_moon adds names nothing the scan knows.
        Suffix::Call(_) | Suffix::Index(_) | Suffix::TypeInstantiation(_) | _ => {
            InstanceStep::Unnamed
        }
    }
}

/// One instance chain the removal check walks, with the chain as written for refusals.
struct InstanceChain<'chain> {
    root: InstanceGlobal,
    written: &'chain str,
}

/// Refuses every way a chain from an instance global removes instances:
/// - a removal method read as a field or literal key on any such chain, as in
///   `Instance.new("Folder").Destroy(target)`, since every instance carries the same function;
/// - a removal method called with `:` on an existing instance;
/// - a key only known when the module runs, on an existing or new instance;
/// - a lookup method read as a field on an instance that may be the `DataModel`;
/// - the Debris service reached from the `DataModel`, by name or by a service name the build
///   cannot read.
fn record_instance_removal<'chain>(
    scan: &NativeModuleScan<'_>,
    found: &mut FoundRequires,
    prefix: &Prefix,
    suffixes: impl Iterator<Item = &'chain Suffix>,
    written: &str,
) {
    let Some((_, root)) = find_instance_chain_root(scan, prefix) else {
        return;
    };
    let chain = InstanceChain {
        root: root.global,
        written,
    };
    let mut position = root.position;
    for step in read_chain_steps(scan, suffixes) {
        let next_position = position_after_step(position, &step);
        match step {
            InstanceStep::Field { ref name, line } => {
                record_removal_field(found, &chain, position, (name, line));
            }
            InstanceStep::Method { method, kind, line } => {
                record_removal_method(scan, found, &chain, position, (method, kind, line));
            }
            InstanceStep::RunTimeKey { line } => {
                record_run_time_key(found, &chain, (position, line));
            }
            InstanceStep::UnreadableKey { refusal } => found.refusals.push(refusal),
            InstanceStep::Element | InstanceStep::Call | InstanceStep::Unnamed => {}
        }
        position = next_position;
    }
}

fn record_removal_field(
    found: &mut FoundRequires,
    chain: &InstanceChain<'_>,
    position: ChainPosition,
    (name, line): (&FieldName, usize),
) {
    match (name, position) {
        (
            FieldName::Member {
                kind: InstanceMethodKind::Removal | InstanceMethodKind::DelayedRemoval,
                ..
            },
            ChainPosition::InstanceLibrary
            | ChainPosition::ExistingInstance { .. }
            | ChainPosition::NewInstance,
        ) => {
            found.refusals.push(RequireCallRefusal::InstanceRemoved {
                line,
                call: chain.written.to_owned(),
                root: chain.root,
            });
        }
        (
            FieldName::Member {
                kind: InstanceMethodKind::ChildLookup | InstanceMethodKind::ServiceLookup,
                name,
            },
            ChainPosition::ExistingInstance {
                place: InstancePlace::MayBeDataModel,
            },
        ) => {
            found.refusals.push(RequireCallRefusal::LookupReadAsField {
                line,
                call: chain.written.to_owned(),
                root: chain.root,
                method: name.clone(),
            });
        }
        (
            FieldName::RemovalService(InstanceRemovalService::Debris),
            ChainPosition::ExistingInstance {
                place: InstancePlace::MayBeDataModel,
            },
        ) => {
            found
                .refusals
                .push(RequireCallRefusal::RemovalServiceReached {
                    line,
                    call: chain.written.to_owned(),
                });
        }
        // Only the `DataModel` holds the service, so a field of anything below it is a child
        // or property of its own.
        (
            FieldName::Member {
                kind: InstanceMethodKind::ChildLookup | InstanceMethodKind::ServiceLookup,
                ..
            }
            | FieldName::RemovalService(InstanceRemovalService::Debris),
            ChainPosition::InstanceLibrary
            | ChainPosition::ExistingInstance {
                place: InstancePlace::BelowDataModel,
            }
            | ChainPosition::NewInstance,
        )
        | (
            FieldName::Member {
                kind: InstanceMethodKind::Copy | InstanceMethodKind::Other,
                ..
            }
            | FieldName::Parent
            | FieldName::Name,
            ChainPosition::InstanceLibrary
            | ChainPosition::ExistingInstance { .. }
            | ChainPosition::NewInstance,
        ) => {}
    }
}

fn record_removal_method(
    scan: &NativeModuleScan<'_>,
    found: &mut FoundRequires,
    chain: &InstanceChain<'_>,
    position: ChainPosition,
    (method, kind, line): (&MethodCall, InstanceMethodKind, usize),
) {
    match (kind, position) {
        (
            InstanceMethodKind::Removal | InstanceMethodKind::DelayedRemoval,
            ChainPosition::ExistingInstance { .. },
        ) => {
            found.refusals.push(RequireCallRefusal::InstanceRemoved {
                line,
                call: chain.written.to_owned(),
                root: chain.root,
            });
        }
        (
            InstanceMethodKind::ServiceLookup,
            ChainPosition::ExistingInstance {
                place: InstancePlace::MayBeDataModel,
            },
        ) => record_service_lookup(scan, found, chain, (method, line)),
        // The service is a child of the `DataModel`, so any lookup on it can find it.
        (
            InstanceMethodKind::ChildLookup | InstanceMethodKind::Other,
            ChainPosition::ExistingInstance {
                place: InstancePlace::MayBeDataModel,
            },
        ) => record_child_lookup_of_service(scan, found, chain, (method, line)),
        (
            InstanceMethodKind::Removal | InstanceMethodKind::DelayedRemoval,
            ChainPosition::InstanceLibrary | ChainPosition::NewInstance,
        )
        | (
            InstanceMethodKind::ServiceLookup
            | InstanceMethodKind::ChildLookup
            | InstanceMethodKind::Other,
            ChainPosition::InstanceLibrary
            | ChainPosition::ExistingInstance {
                place: InstancePlace::BelowDataModel,
            }
            | ChainPosition::NewInstance,
        )
        | (
            InstanceMethodKind::Copy,
            ChainPosition::InstanceLibrary
            | ChainPosition::ExistingInstance { .. }
            | ChainPosition::NewInstance,
        ) => {}
    }
}

/// Refuses `:GetService` or `:FindService` naming the removal service, or naming a service
/// the build cannot read.
fn record_service_lookup(
    scan: &NativeModuleScan<'_>,
    found: &mut FoundRequires,
    chain: &InstanceChain<'_>,
    (method, line): (&MethodCall, usize),
) {
    let literal = match read_service_name(method) {
        Ok(literal) => literal,
        Err(reason) => {
            found.refusals.push(RequireCallRefusal::ServiceUnknown {
                line,
                call: chain.written.to_owned(),
                root: chain.root,
                reason,
            });
            return;
        }
    };
    record_removal_service_name(scan, found, chain, (literal, line));
}

/// Refuses a method on an instance that may be the `DataModel` whose first argument is the
/// removal service's name, as in `game:FindFirstChild("Debris")`. A name only known when the
/// module runs is left to the removal checks on the rest of the chain, which refuse any
/// removal called on what it finds.
fn record_child_lookup_of_service(
    scan: &NativeModuleScan<'_>,
    found: &mut FoundRequires,
    chain: &InstanceChain<'_>,
    (method, line): (&MethodCall, usize),
) {
    match read_call_arguments(method.args()) {
        CallArguments::Listed {
            first: LiteralReading::Literal(literal),
            ..
        } => record_removal_service_name(scan, found, chain, (literal, line)),
        CallArguments::Listed {
            first: LiteralReading::RunTimeValue,
            ..
        }
        | CallArguments::Empty => {}
    }
}

/// Refuses a lookup whose name argument decodes to the removal service's name.
fn record_removal_service_name(
    scan: &NativeModuleScan<'_>,
    found: &mut FoundRequires,
    chain: &InstanceChain<'_>,
    (literal, line): (&TokenReference, usize),
) {
    let name = match decode_string_bytes(scan, line, literal) {
        Ok(name) => name,
        Err(refusal) => {
            found.refusals.push(refusal);
            return;
        }
    };
    match read_removal_service(&name) {
        Some(InstanceRemovalService::Debris) => {
            found
                .refusals
                .push(RequireCallRefusal::RemovalServiceReached {
                    line,
                    call: chain.written.to_owned(),
                });
        }
        None => {}
    }
}

/// Refuses a key only known at run time on an instance. It can read a removal method, which
/// the module may call at once, call later through a copy, or call through parentheses, a cast
/// or a branch the chain does not continue past.
fn record_run_time_key(
    found: &mut FoundRequires,
    chain: &InstanceChain<'_>,
    (position, line): (ChainPosition, usize),
) {
    match position {
        // A new instance carries every removal method too, as `Instance.new("Folder")[k]`.
        ChainPosition::ExistingInstance { .. } | ChainPosition::NewInstance => {
            found
                .refusals
                .push(RequireCallRefusal::InstanceMethodUnknown {
                    line,
                    call: chain.written.to_owned(),
                    root: chain.root,
                });
        }
        // The `Instance` library's functions make instances; none removes one.
        ChainPosition::InstanceLibrary => {}
    }
}

/// Refuses `debug` indexed by a key only known when the module runs, which reaches
/// `debug.loadmodule` without its name.
fn record_debug_lookup<'chain>(
    found: &mut FoundRequires,
    prefix: &Prefix,
    mut suffixes: impl Iterator<Item = &'chain Suffix>,
) {
    let Prefix::Name(name) = prefix else {
        return;
    };
    // strum's parse error carries nothing: the name is simply not `debug`.
    let Ok(library) = name.token().to_string().parse::<ModuleLoadingLibrary>() else {
        return;
    };
    match (library, suffixes.next()) {
        (ModuleLoadingLibrary::Debug, Some(Suffix::Index(Index::Brackets { expression, .. }))) => {
            match read_literal(expression) {
                // The key's words are read where every bracket key is.
                LiteralReading::Literal(_) => {}
                LiteralReading::RunTimeValue => {
                    found
                        .refusals
                        .push(RequireCallRefusal::DebugLibraryNotNamed {
                            line: token_line(name),
                        });
                }
            }
        }
        // `debug.name` and `debug:name()` name the function, which may be `loadmodule`.
        (ModuleLoadingLibrary::Debug, Some(Suffix::Index(Index::Dot { name: field, .. }))) => {
            record_environment_access(found, &field.token().to_string(), token_line(field));
        }
        (ModuleLoadingLibrary::Debug, Some(Suffix::Call(Call::MethodCall(method)))) => {
            let field = method.name();
            record_environment_access(found, &field.token().to_string(), token_line(field));
        }
        (
            ModuleLoadingLibrary::Debug,
            Some(Suffix::Index(_) | Suffix::Call(_) | Suffix::TypeInstantiation(_) | _) | None,
        ) => {}
    }
}

/// Refuses `debug` read as a value, which hands `debug.loadmodule` to code the scan cannot
/// follow.
fn record_debug_value(found: &mut FoundRequires, name: &TokenReference) {
    // strum's parse error carries nothing: the name is simply not `debug`.
    let Ok(library) = name.token().to_string().parse::<ModuleLoadingLibrary>() else {
        return;
    };
    match library {
        ModuleLoadingLibrary::Debug => {
            found
                .refusals
                .push(RequireCallRefusal::DebugLibraryNotNamed {
                    line: token_line(name),
                });
        }
    }
}

/// Refuses a bracket key written as a string that names a global reaching the environment, as
/// in `debug["loadmodule"]`.
fn record_environment_key(scan: &NativeModuleScan<'_>, found: &mut FoundRequires, index: &Index) {
    let Index::Brackets {
        brackets,
        expression,
    } = index
    else {
        return;
    };
    match read_literal(expression) {
        LiteralReading::Literal(literal) => {
            let line = token_line(brackets.tokens().0);
            match decode_string_bytes(scan, line, literal) {
                Ok(key) => {
                    let named = EnvironmentName::iter()
                        .filter(|name| <&str>::from(*name).as_bytes() == key.as_slice())
                        .map(|name| RequireCallRefusal::EnvironmentAccess { line, name });
                    found.refusals.extend(named);
                }
                Err(refusal) => found.refusals.push(refusal),
            }
        }
        // A key only known at run time reaches the environment only through `debug`, `_G` or
        // `getfenv()`, each refused where it is named.
        LiteralReading::RunTimeValue => {}
    }
}

fn push_instance_move(
    scan: &NativeModuleScan<'_>,
    found: &mut FoundRequires,
    (line, target, root): (usize, &Var, InstanceGlobal),
) {
    found.refusals.push(RequireCallRefusal::InstanceMoved {
        line,
        target: written_text(scan, target),
        root,
    });
}

/// Notes a `script`, `game` or `error` name, or refuses a name that reaches the environment.
fn record_other_name(found: &mut FoundRequires, name: &str, identifier: &Token) {
    let position = identifier.start_position();
    let mut record = |global| {
        found.guarded_names.insert(
            position.bytes(),
            GuardedName {
                line: position.line(),
                global,
            },
        );
    };
    match (
        name.parse::<InstanceRoot>(),
        name.parse::<ChildLookupFailure>(),
    ) {
        (Ok(root), _) => record(GuardedGlobal::Root(root)),
        (Err(_), Ok(failure)) => record(GuardedGlobal::LookupFailure(failure)),
        // strum's parse errors carry nothing: the name is simply none of the guarded globals.
        (Err(_), Err(_)) => record_environment_access(found, name, position.line()),
    }
}

/// Refuses every `script`, `game` or `error` name that is not read as a value.
fn refuse_unread_guarded_names(found: &mut FoundRequires) {
    let unread = found
        .guarded_names
        .iter()
        .filter(|(position, _)| !found.read_names.contains(position))
        .map(|(_, guarded)| match guarded.global {
            GuardedGlobal::Root(root) => RequireCallRefusal::InstanceRootNotRead {
                line: guarded.line,
                root,
            },
            GuardedGlobal::LookupFailure(failure) => RequireCallRefusal::LookupFailureNotRead {
                line: guarded.line,
                failure,
            },
        });
    found.refusals.extend(unread);
}

/// Refuses a name that reaches the environment.
fn record_environment_access(found: &mut FoundRequires, name: &str, line: usize) {
    // strum's parse error carries nothing: the name is simply none of them.
    let Ok(environment_name) = name.parse::<EnvironmentName>() else {
        return;
    };
    found.refusals.push(RequireCallRefusal::EnvironmentAccess {
        line,
        name: environment_name,
    });
}

/// Refuses every `require` name that starts no call the scan read.
fn refuse_uncalled_requires(found: &mut FoundRequires) {
    let uncalled = found
        .require_names
        .iter()
        .filter(|(position, _)| !found.called_require_names.contains(position))
        .map(|(_, line)| RequireCallRefusal::RequireNotCalled { line: *line });
    found.refusals.extend(uncalled);
}

/// Reads the `require`s of one native module, returning where each relative one leads.
///
/// # Errors
///
/// Returns a [`NativeRequireRefusal`] when the module is not Luau the parser reads, or when any
/// `require` in it names its module through something the build cannot follow.
pub(super) fn collect_native_luau_requires(
    module: LuauModuleSource<'_>,
    luau: &Lua,
) -> Result<BTreeSet<NativeRequire>, NativeRequireRefusal> {
    let syntax_tree = full_moon::parse_fallible(module.source, LuaVersion::luau())
        .into_result()
        .map_err(|errors| NativeRequireRefusal::UnparsableModule {
            module_name: module.module_name.to_owned(),
            errors,
        })?;
    let mut visitor = RequireCallVisitor {
        scan: NativeModuleScan {
            module_name: module.module_name,
            source: module.source,
            luau,
        },
        found: FoundRequires {
            requires: BTreeSet::new(),
            refusals: Vec::new(),
            require_names: BTreeMap::new(),
            called_require_names: BTreeSet::new(),
            guarded_names: BTreeMap::new(),
            read_names: BTreeSet::new(),
            field_names: BTreeSet::new(),
        },
    };
    visitor.visit_ast(&syntax_tree);
    refuse_uncalled_requires(&mut visitor.found);
    refuse_unread_guarded_names(&mut visitor.found);
    let FoundRequires {
        requires,
        mut refusals,
        ..
    } = visitor.found;
    if !refusals.is_empty() {
        refusals.sort_by_key(refusal_line);
        // One unreadable string is met by every check that reads its chain; report it once.
        let mut unreadable_literals = BTreeSet::new();
        refusals.retain(|refusal| keep_first_literal_refusal(&mut unreadable_literals, refusal));
        return Err(NativeRequireRefusal::UnfollowableRequires {
            module_name: module.module_name.to_owned(),
            refusals,
        });
    }
    Ok(requires)
}

/// Keeps every refusal except a second one for a string already refused on the same line.
fn keep_first_literal_refusal(
    unreadable_literals: &mut BTreeSet<(usize, String)>,
    refusal: &RequireCallRefusal,
) -> bool {
    match refusal {
        RequireCallRefusal::LuauRefusedLiteral { line, literal, .. }
        | RequireCallRefusal::LiteralNotUtf8 { line, literal, .. } => {
            unreadable_literals.insert((*line, literal.clone()))
        }
        RequireCallRefusal::ArgumentCount { .. }
        | RequireCallRefusal::Unfollowable { .. }
        | RequireCallRefusal::RequireNotCalled { .. }
        | RequireCallRefusal::EnvironmentAccess { .. }
        | RequireCallRefusal::InstanceRootNotRead { .. }
        | RequireCallRefusal::LookupFailureNotRead { .. }
        | RequireCallRefusal::InstanceMoved { .. }
        | RequireCallRefusal::InstanceRemoved { .. }
        | RequireCallRefusal::InstanceMethodUnknown { .. }
        | RequireCallRefusal::RemovalServiceReached { .. }
        | RequireCallRefusal::ServiceUnknown { .. }
        | RequireCallRefusal::LookupReadAsField { .. }
        | RequireCallRefusal::DebugLibraryNotNamed { .. }
        | RequireCallRefusal::UnreadablePath { .. } => true,
    }
}

fn refusal_line(refusal: &RequireCallRefusal) -> usize {
    match refusal {
        RequireCallRefusal::ArgumentCount { line, .. }
        | RequireCallRefusal::Unfollowable { line, .. }
        | RequireCallRefusal::RequireNotCalled { line }
        | RequireCallRefusal::EnvironmentAccess { line, .. }
        | RequireCallRefusal::InstanceRootNotRead { line, .. }
        | RequireCallRefusal::LookupFailureNotRead { line, .. }
        | RequireCallRefusal::InstanceMoved { line, .. }
        | RequireCallRefusal::InstanceRemoved { line, .. }
        | RequireCallRefusal::InstanceMethodUnknown { line, .. }
        | RequireCallRefusal::RemovalServiceReached { line, .. }
        | RequireCallRefusal::ServiceUnknown { line, .. }
        | RequireCallRefusal::LookupReadAsField { line, .. }
        | RequireCallRefusal::DebugLibraryNotNamed { line }
        | RequireCallRefusal::LuauRefusedLiteral { line, .. }
        | RequireCallRefusal::LiteralNotUtf8 { line, .. }
        | RequireCallRefusal::UnreadablePath { line, .. } => *line,
    }
}

fn record_reading(found: &mut FoundRequires, reading: RequireCallReading) {
    match reading {
        RequireCallReading::Followed(require) => {
            found.requires.insert(require);
        }
        RequireCallReading::Refused(refusal) => found.refusals.push(refusal),
    }
}

fn read_module_loader(name: &TokenReference) -> Result<ModuleLoader, strum::ParseError> {
    name.token().to_string().parse::<ModuleLoader>()
}

#[must_use]
fn token_line(token: &TokenReference) -> usize {
    token.token().start_position().line()
}

/// Reads a prefix and its suffixes as a `require(...)` call when the prefix is `require`
/// followed by a call. A `require` name in any other place is refused once the whole module
/// has been read.
fn read_require_chain<'chain>(
    scan: &NativeModuleScan<'_>,
    found: &mut FoundRequires,
    prefix: &Prefix,
    mut suffixes: impl Iterator<Item = &'chain Suffix>,
) {
    let Prefix::Name(name) = prefix else {
        return;
    };
    // strum's parse error carries nothing: the name is simply not `require`.
    let Ok(loader) = read_module_loader(name) else {
        return;
    };
    let Some(Suffix::Call(Call::AnonymousCall(arguments))) = suffixes.next() else {
        return;
    };
    found
        .called_require_names
        .insert(name.token().start_position().bytes());
    let call = RequireCall {
        line: token_line(name),
        call: format!("{}{}", <&str>::from(loader), written_text(scan, arguments)),
    };
    record_reading(found, read_require_arguments(scan, &call, arguments));
}

fn read_require_arguments(
    scan: &NativeModuleScan<'_>,
    call: &RequireCall,
    arguments: &FunctionArgs,
) -> RequireCallReading {
    match arguments {
        FunctionArgs::Parentheses { arguments, .. } => {
            let mut values = arguments.iter();
            match (values.next(), values.next()) {
                (Some(expression), None) => read_require_expression(scan, call, expression),
                (None, _) | (Some(_), Some(_)) => {
                    RequireCallReading::Refused(RequireCallRefusal::ArgumentCount {
                        line: call.line,
                        argument_count: arguments.len(),
                    })
                }
            }
        }
        FunctionArgs::String(literal) => read_string_require(scan, call, literal),
        // full_moon may add argument forms; none of them is a module path.
        other @ (FunctionArgs::TableConstructor(_) | _) => {
            RequireCallReading::Refused(unfollowable(
                call,
                &written_text(scan, other),
                UnfollowableReason::RunTimeValue,
            ))
        }
    }
}

#[must_use]
fn unreadable_path(call: &RequireCall, cause: RequirePathRefusal) -> RequireCallRefusal {
    RequireCallRefusal::UnreadablePath {
        line: call.line,
        cause,
    }
}

#[must_use]
fn unfollowable(call: &RequireCall, part: &str, reason: UnfollowableReason) -> RequireCallRefusal {
    RequireCallRefusal::Unfollowable {
        line: call.line,
        call: call.call.clone(),
        part: part.to_owned(),
        reason,
    }
}

/// What an expression is when read as a string.
enum LiteralReading<'expression> {
    /// A string literal: a quoted string, or a template string with no `{...}` holes, inside
    /// any parentheses or type assertion.
    Literal(&'expression TokenReference),
    /// Any other expression, whose value is only known when the module runs.
    RunTimeValue,
}

fn read_literal(expression: &Expression) -> LiteralReading<'_> {
    match expression {
        Expression::Parentheses { expression, .. }
        | Expression::TypeAssertion { expression, .. } => read_literal(expression),
        Expression::String(literal) => LiteralReading::Literal(literal),
        Expression::InterpolatedString(interpolated) => match interpolated.segments().next() {
            None => LiteralReading::Literal(interpolated.last_string()),
            Some(_) => LiteralReading::RunTimeValue,
        },
        // Any form a later full_moon adds is read as unknown until the module runs.
        Expression::Var(_) | _ => LiteralReading::RunTimeValue,
    }
}

/// A call's arguments, with its first read as a string.
enum CallArguments<'call> {
    /// `f()`.
    Empty,
    /// The first argument and every argument after it.
    Listed {
        first: LiteralReading<'call>,
        rest: Vec<&'call Expression>,
    },
}

/// Reads a call's arguments: `f"name"` passes one string, and `f{...}` one table, whose value
/// is only known when the module runs.
fn read_call_arguments(arguments: &FunctionArgs) -> CallArguments<'_> {
    match arguments {
        FunctionArgs::Parentheses { arguments, .. } => {
            let mut values = arguments.iter();
            match values.next() {
                Some(first) => CallArguments::Listed {
                    first: read_literal(first),
                    rest: values.collect(),
                },
                None => CallArguments::Empty,
            }
        }
        FunctionArgs::String(literal) => CallArguments::Listed {
            first: LiteralReading::Literal(literal),
            rest: Vec::new(),
        },
        // Any form a later full_moon adds is read as unknown until the module runs.
        FunctionArgs::TableConstructor(_) | _ => CallArguments::Listed {
            first: LiteralReading::RunTimeValue,
            rest: Vec::new(),
        },
    }
}

/// The string literal `expression` is, refusing any other expression in a `require` path.
fn read_literal_expression(expression: &Expression) -> Result<&TokenReference, UnfollowableReason> {
    match read_literal(expression) {
        LiteralReading::Literal(literal) => Ok(literal),
        LiteralReading::RunTimeValue => Err(UnfollowableReason::RunTimeValue),
    }
}

fn read_require_expression(
    scan: &NativeModuleScan<'_>,
    call: &RequireCall,
    expression: &Expression,
) -> RequireCallReading {
    match expression {
        Expression::Parentheses { expression, .. }
        | Expression::TypeAssertion { expression, .. } => {
            read_require_expression(scan, call, expression)
        }
        Expression::BinaryOperator {
            lhs: lookup,
            binop: BinOp::Or(_),
            rhs: fallback,
        } if raises_lookup_failure(fallback) => read_require_expression(scan, call, lookup),
        Expression::String(_) | Expression::InterpolatedString(_) => {
            match read_literal_expression(expression) {
                Ok(literal) => read_string_require(scan, call, literal),
                Err(reason) => RequireCallReading::Refused(unfollowable(
                    call,
                    &written_text(scan, expression),
                    reason,
                )),
            }
        }
        Expression::Var(Var::Name(root)) => read_instance_require(
            scan,
            call,
            &written_text(scan, expression),
            root,
            iter::empty(),
        ),
        Expression::Var(Var::Expression(var)) => {
            read_prefixed_require(scan, call, expression, (var.prefix(), var.suffixes()))
        }
        Expression::FunctionCall(function_call) => read_prefixed_require(
            scan,
            call,
            expression,
            (function_call.prefix(), function_call.suffixes()),
        ),
        // Every other expression, and any form a later full_moon adds, is only known when the
        // module runs.
        other @ (Expression::BinaryOperator { .. }
        | Expression::UnaryOperator { .. }
        | Expression::Function(_)
        | Expression::IfExpression(_)
        | Expression::TableConstructor(_)
        | Expression::Number(_)
        | Expression::Symbol(_)
        | Expression::Var(_)
        | _) => RequireCallReading::Refused(unfollowable(
            call,
            &written_text(scan, other),
            UnfollowableReason::RunTimeValue,
        )),
    }
}

/// Decodes a string literal's bytes through Luau itself, so every escape means exactly what it
/// means when the module runs.
fn decode_string_bytes(
    scan: &NativeModuleScan<'_>,
    line: usize,
    literal: &TokenReference,
) -> Result<Vec<u8>, RequireCallRefusal> {
    let written = literal.token().to_string();
    let value = scan
        .luau
        .load(format!("return {written}"))
        .set_name(scan.module_name)
        .call::<mlua::LuaString>(())
        .map_err(|cause| RequireCallRefusal::LuauRefusedLiteral {
            line,
            literal: written,
            cause: Box::new(cause),
        })?;
    Ok(value.as_bytes().to_vec())
}

fn decode_string_literal(
    scan: &NativeModuleScan<'_>,
    line: usize,
    literal: &TokenReference,
) -> Result<String, RequireCallRefusal> {
    let bytes = decode_string_bytes(scan, line, literal)?;
    String::from_utf8(bytes).map_err(|cause| RequireCallRefusal::LiteralNotUtf8 {
        line,
        literal: literal.token().to_string(),
        cause,
    })
}

fn read_string_require(
    scan: &NativeModuleScan<'_>,
    call: &RequireCall,
    literal: &TokenReference,
) -> RequireCallReading {
    let path = match decode_string_literal(scan, call.line, literal) {
        Ok(path) => path,
        Err(refusal) => return RequireCallReading::Refused(refusal),
    };
    match read_require_string_path(&path) {
        Ok(RequirePath::Relative(route)) => resolve_require(
            call,
            &RelativeRequire {
                importer_module_name: scan.module_name,
                route: &route,
                written_path: &path,
            },
        ),
        Ok(RequirePath::Alias { .. }) => {
            RequireCallReading::Followed(NativeRequire::OutsideOutputFolder {
                written_path: path,
                place: UncheckedPlace::Alias,
            })
        }
        Err(cause) => RequireCallReading::Refused(unreadable_path(call, cause)),
    }
}

fn resolve_require(call: &RequireCall, request: &RelativeRequire<'_>) -> RequireCallReading {
    match resolve_relative_require(request) {
        Ok(require) => RequireCallReading::Followed(require),
        Err(cause) => RequireCallReading::Refused(unreadable_path(call, cause)),
    }
}

/// Reads a chain whose prefix may sit in parentheses or a type assertion, as
/// `(script.Parent :: Instance):FindFirstChild("Signal")`, as the one chain it is.
fn read_prefixed_require<'chain>(
    scan: &NativeModuleScan<'_>,
    call: &RequireCall,
    expression: &Expression,
    (prefix, suffixes): (&'chain Prefix, impl Iterator<Item = &'chain Suffix>),
) -> RequireCallReading {
    let Some((root, steps)) = flatten_require_chain(prefix, suffixes) else {
        return RequireCallReading::Refused(unfollowable(
            call,
            &written_text(scan, prefix),
            UnfollowableReason::RunTimeValue,
        ));
    };
    read_instance_require(
        scan,
        call,
        &written_text(scan, expression),
        root,
        steps.into_iter(),
    )
}

/// The name a prefix starts from and the steps inside it, looking through parentheses and
/// type assertions. A prefix that starts from no name has none.
fn flatten_require_prefix(prefix: &Prefix) -> Option<(&TokenReference, Vec<&Suffix>)> {
    match prefix {
        Prefix::Name(name) => Some((name, Vec::new())),
        Prefix::Expression(expression) => flatten_require_expression(expression),
        // Any form a later full_moon adds starts from no name the scan knows.
        _ => None,
    }
}

fn flatten_require_expression(expression: &Expression) -> Option<(&TokenReference, Vec<&Suffix>)> {
    match expression {
        Expression::Parentheses { expression, .. }
        | Expression::TypeAssertion { expression, .. } => flatten_require_expression(expression),
        Expression::BinaryOperator {
            lhs: lookup,
            binop: BinOp::Or(_),
            rhs: fallback,
        } if raises_lookup_failure(fallback) => flatten_require_expression(lookup),
        Expression::Var(Var::Name(name)) => Some((name, Vec::new())),
        Expression::Var(Var::Expression(chain)) => {
            flatten_require_chain(chain.prefix(), chain.suffixes())
        }
        Expression::FunctionCall(call) => flatten_require_chain(call.prefix(), call.suffixes()),
        Expression::Var(_) | _ => None,
    }
}

/// Whether `fallback` is one call to `error`, which raises instead of giving a value, so
/// `lookup or error(...)` leads wherever `lookup` does. The scan refuses a module that binds
/// or assigns `error`, so the name is always Luau's own. Generated `ModuleScript` requires end
/// each `:WaitForChild` step this way.
fn raises_lookup_failure(fallback: &Expression) -> bool {
    let Expression::FunctionCall(call) = fallback else {
        return false;
    };
    let Prefix::Name(name) = call.prefix() else {
        return false;
    };
    let suffixes = call.suffixes().collect::<Vec<_>>();
    match (
        name.token().to_string().parse::<ChildLookupFailure>(),
        suffixes.as_slice(),
    ) {
        (Ok(ChildLookupFailure::Error), [Suffix::Call(Call::AnonymousCall(_))]) => true,
        // strum's parse error carries nothing: the call is simply not `error`.
        (Ok(ChildLookupFailure::Error) | Err(_), _) => false,
    }
}

fn flatten_require_chain<'chain>(
    prefix: &'chain Prefix,
    suffixes: impl Iterator<Item = &'chain Suffix>,
) -> Option<(&'chain TokenReference, Vec<&'chain Suffix>)> {
    let (root, mut steps) = flatten_require_prefix(prefix)?;
    steps.extend(suffixes);
    Some((root, steps))
}

/// Reads `script` or `game` followed by instance steps. `written_path` is the whole chain as
/// written, such as `script.Parent.Signal`.
fn read_instance_require<'chain>(
    scan: &NativeModuleScan<'_>,
    call: &RequireCall,
    written_path: &str,
    root: &TokenReference,
    suffixes: impl Iterator<Item = &'chain Suffix>,
) -> RequireCallReading {
    let root_name = root.token().to_string();
    let Ok(instance_root) = root_name.parse::<InstanceRoot>() else {
        return RequireCallReading::Refused(unfollowable(
            call,
            &root_name,
            UnfollowableReason::RunTimeValue,
        ));
    };
    let mut steps = Vec::new();
    for (index, suffix) in suffixes.enumerate() {
        // Only `game` itself has `GetService`.
        let step = match (instance_root, index) {
            (InstanceRoot::Game, 0) => read_game_step(scan, call, written_path, suffix),
            (InstanceRoot::Script | InstanceRoot::Game, _) => {
                read_instance_step(scan, call, written_path, suffix)
            }
        };
        match step {
            Ok(step) => steps.push(step),
            Err(refusal) => return RequireCallReading::Refused(refusal),
        }
    }
    match instance_root {
        InstanceRoot::Script => read_script_route(scan, call, written_path, steps),
        InstanceRoot::Game => read_game_route(call, written_path, steps),
    }
}

/// Checks that a `game` path names a module below the `DataModel`. Whatever a Rojo project
/// places there lies outside the output folder, so the build reads the steps, places nothing,
/// and warns that it cannot check the module exists.
fn read_game_route(
    call: &RequireCall,
    written_path: &str,
    steps: Vec<RequireStep<'static>>,
) -> RequireCallReading {
    let refuse = |cause| RequireCallReading::Refused(unreadable_path(call, cause));
    match steps.first() {
        Some(RequireStep::Parent) => {
            return refuse(RequirePathRefusal::ClimbsAboveAlias {
                path: written_path.to_owned(),
            });
        }
        None => {
            return refuse(RequirePathRefusal::NamesDataModel {
                path: written_path.to_owned(),
            });
        }
        Some(RequireStep::Child(_)) => {}
    }
    match read_require_route(steps, written_path) {
        Ok(_) => RequireCallReading::Followed(NativeRequire::OutsideOutputFolder {
            written_path: written_path.to_owned(),
            place: UncheckedPlace::GameService,
        }),
        Err(cause) => refuse(cause),
    }
}

/// Resolves a `script` path's steps to the module they lead to.
fn read_script_route(
    scan: &NativeModuleScan<'_>,
    call: &RequireCall,
    written_path: &str,
    steps: Vec<RequireStep<'static>>,
) -> RequireCallReading {
    let route = match read_require_route(steps, written_path) {
        Ok(route) => route,
        Err(cause) => return RequireCallReading::Refused(unreadable_path(call, cause)),
    };
    resolve_require(
        call,
        &RelativeRequire {
            importer_module_name: scan.module_name,
            route: &route,
            written_path,
        },
    )
}

/// Reads the first step of a `game` path: `:GetService("Name")`, or any step a `script` path
/// takes.
fn read_game_step(
    scan: &NativeModuleScan<'_>,
    call: &RequireCall,
    written_path: &str,
    suffix: &Suffix,
) -> Result<RequireStep<'static>, RequireCallRefusal> {
    let Suffix::Call(Call::MethodCall(method)) = suffix else {
        return read_instance_step(scan, call, written_path, suffix);
    };
    match method
        .name()
        .token()
        .to_string()
        .parse::<ServiceLookupMethod>()
    {
        Ok(ServiceLookupMethod::GetService | ServiceLookupMethod::FindService) => {
            let literal = read_service_name(method).map_err(|reason| {
                unfollowable(
                    call,
                    &written_text(scan, suffix),
                    UnfollowableReason::ServiceName(reason),
                )
            })?;
            read_child_step(
                call,
                RequirePathName {
                    name: Cow::Owned(decode_string_literal(scan, call.line, literal)?),
                    written_path,
                },
            )
        }
        // strum's parse error carries nothing: the method is simply not `GetService`.
        Err(_) => read_instance_step(scan, call, written_path, suffix),
    }
}

/// The class name literal of a `:GetService("Name")` or `:GetService"Name"` call.
fn read_service_name(method: &MethodCall) -> Result<&TokenReference, ServiceNameUnread> {
    match read_call_arguments(method.args()) {
        CallArguments::Listed {
            first: LiteralReading::Literal(name),
            rest,
        } if rest.is_empty() => Ok(name),
        CallArguments::Listed {
            first: LiteralReading::RunTimeValue,
            rest,
        } if rest.is_empty() => Err(ServiceNameUnread::RunTimeName),
        CallArguments::Listed { .. } | CallArguments::Empty => {
            Err(ServiceNameUnread::OtherArguments)
        }
    }
}

/// Reads one `.Parent`, `["Parent"]`, `:FindFirstChild("name")` or `:WaitForChild("name")`
/// step. A lookup method always finds a child; Roblox reads any other `.name` as a property
/// wherever the instance has one, so only `Parent` is read by name.
fn read_instance_step(
    scan: &NativeModuleScan<'_>,
    call: &RequireCall,
    written_path: &str,
    suffix: &Suffix,
) -> Result<RequireStep<'static>, RequireCallRefusal> {
    let refuse = |reason| unfollowable(call, &written_text(scan, suffix), reason);
    let name = match suffix {
        Suffix::Index(Index::Dot { name, .. }) => {
            return read_property_step(&name.token().to_string()).map_err(refuse);
        }
        Suffix::Index(Index::Brackets {
            expression: bracketed,
            ..
        }) => {
            let literal = read_literal_expression(bracketed).map_err(refuse)?;
            return read_property_step(&decode_string_literal(scan, call.line, literal)?)
                .map_err(refuse);
        }
        Suffix::Call(Call::MethodCall(method)) => {
            let literal = read_child_lookup(method).map_err(refuse)?;
            decode_string_literal(scan, call.line, literal)?
        }
        Suffix::Call(_) | Suffix::Index(_) | Suffix::TypeInstantiation(_) | _ => {
            return Err(refuse(UnfollowableReason::RunTimeValue));
        }
    };
    read_child_step(
        call,
        RequirePathName {
            name: Cow::Owned(name),
            written_path,
        },
    )
}

/// Reads an indexed name, which must be the `Parent` property.
fn read_property_step(name: &str) -> Result<RequireStep<'static>, UnfollowableReason> {
    match name.parse::<InstanceProperty>() {
        Ok(InstanceProperty::Parent) => Ok(RequireStep::Parent),
        // strum's parse error carries nothing: the name is simply not `Parent`.
        Err(_) => Err(UnfollowableReason::PropertyOrChild),
    }
}

fn read_child_step(
    call: &RequireCall,
    step: RequirePathName<'static, '_>,
) -> Result<RequireStep<'static>, RequireCallRefusal> {
    read_module_name(step)
        .map(RequireStep::Child)
        .map_err(|cause| unreadable_path(call, cause))
}

/// The name literal of a `:FindFirstChild("name"[, false])` or
/// `:WaitForChild("name"[, timeout])` call, each of which looks in one fixed place.
fn read_child_lookup(method: &MethodCall) -> Result<&TokenReference, UnfollowableReason> {
    let Ok(lookup) = method
        .name()
        .token()
        .to_string()
        .parse::<ChildLookupMethod>()
    else {
        return Err(UnfollowableReason::UnknownMethod);
    };
    let (name, option) = match read_call_arguments(method.args()) {
        CallArguments::Listed { first, rest } => match rest.as_slice() {
            [] => (first, None),
            [option] => (first, Some(*option)),
            [_, _, ..] => return Err(UnfollowableReason::LookupArguments),
        },
        CallArguments::Empty => return Err(UnfollowableReason::LookupArguments),
    };
    let literal = match name {
        LiteralReading::Literal(literal) => literal,
        LiteralReading::RunTimeValue => return Err(UnfollowableReason::RunTimeValue),
    };
    match (lookup, option) {
        (ChildLookupMethod::FindFirstChild | ChildLookupMethod::WaitForChild, None)
        // A timeout changes how long the lookup waits, not where it looks.
        | (ChildLookupMethod::WaitForChild, Some(_)) => Ok(literal),
        (ChildLookupMethod::FindFirstChild, Some(recursive)) => {
            read_non_recursive_lookup(literal, recursive)
        }
    }
}

/// The name literal of a `FindFirstChild(name, recursive)` call whose `recursive` is the
/// literal `false`, so it looks only among the direct children.
fn read_non_recursive_lookup<'call>(
    name_literal: &'call TokenReference,
    recursive: &Expression,
) -> Result<&'call TokenReference, UnfollowableReason> {
    let Expression::Symbol(token) = recursive else {
        return Err(UnfollowableReason::LookupArguments);
    };
    match token.token().token_type() {
        TokenType::Symbol {
            symbol: Symbol::False,
        } => Ok(name_literal),
        TokenType::Symbol {
            symbol: Symbol::True,
        } => Err(UnfollowableReason::RecursiveSearch),
        TokenType::Symbol { .. } | _ => Err(UnfollowableReason::LookupArguments),
    }
}

fn describe_parse_errors(errors: &[full_moon::Error]) -> String {
    errors
        .iter()
        .map(|error| {
            let (start, _) = error.range();
            format!("line {}: {}", start.line(), error.error_message())
        })
        .collect::<Vec<_>>()
        .join("; ")
}

fn describe_require_call_refusals(refusals: &[RequireCallRefusal]) -> String {
    refusals
        .iter()
        .map(ToString::to_string)
        .collect::<Vec<_>>()
        .join("; ")
}

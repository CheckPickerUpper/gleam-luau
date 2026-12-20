use super::{
    Failure, dynamic, file_error, sources, structured,
    translate::{self, Finding},
};
use full_moon::{
    LuaVersion,
    ast::{
        Expression, FunctionBody, LastStmt, Parameter, Stmt, Var,
        luau::{ConditionBinding, TypeInfo},
    },
    node::Node,
    visitors::Visitor,
};
use gleam_luau::{GleamModule, compile_module};
use std::collections::{BTreeMap, BTreeSet};
use std::{
    fs,
    path::{Path, PathBuf},
};

#[derive(Debug, clap::Args)]
pub(crate) struct Conversion {
    #[arg(help = "Tree containing .lua and .luau sources")]
    input: PathBuf,
    #[arg(long, help = "New project directory outside the input tree")]
    out: PathBuf,
}

#[derive(serde::Serialize)]
#[serde(tag = "status")]
enum Outcome {
    Converted {
        module: String,
        #[serde(skip)]
        output: Output,
    },
    Adapted {
        module: String,
        #[serde(skip)]
        output: Output,
        #[serde(skip)]
        adapter: String,
        runtime_exports: BTreeSet<&'static str>,
    },
    Bridged {
        bindings: String,
        #[serde(skip)]
        output: Output,
        native_exports: std::collections::BTreeMap<String, Finding>,
        translated: Vec<String>,
    },
    Preserved {
        finding: Finding,
    },
    Blocked {
        problems: Vec<String>,
        decisions: Vec<Finding>,
    },
}

#[derive(serde::Serialize)]
struct Entry<'a> {
    file: &'a str,
    #[serde(flatten)]
    outcome: Outcome,
}

#[derive(Default)]
struct ConditionBindingProblems {
    problems: Vec<String>,
}

impl Visitor for ConditionBindingProblems {
    fn visit_condition_binding(&mut self, binding: &ConditionBinding) {
        let keyword = binding.local_token().token();
        let position = keyword.start_position();
        let variable = binding.name().token();
        self.problems.push(format!(
            "line {}, column {}: the Luau runtime does not support `{keyword} {variable}` in a condition",
            position.line(),
            position.character(),
        ));
    }
}

#[derive(Default)]
struct MissingValues {
    unresolved: Vec<Finding>,
    checked: BTreeSet<usize>,
}
fn nil_guard(body: &FunctionBody) -> Option<String> {
    let Stmt::If(branch) = body.block().stmts().next()? else {
        return None;
    };
    let Expression::BinaryOperator { lhs, binop, rhs } = branch.condition() else {
        return None;
    };
    let (Expression::Var(Var::Name(id)), Expression::Symbol(nil)) = (lhs.as_ref(), rhs.as_ref())
    else {
        return None;
    };
    if translate::name(nil) != "nil" {
        return None;
    }
    let missing = match binop.to_string().trim() {
        "==" => branch.block(),
        "~=" if branch.else_if().is_none() => branch.else_block()?,
        _ => return None,
    };
    if missing.stmts().next().is_some() {
        return None;
    }
    let Some(LastStmt::Return(ret)) = missing.last_stmt() else {
        return None;
    };
    if ret.returns().iter().any(|expr| {
        !matches!(
            expr,
            Expression::Number(_) | Expression::String(_) | Expression::Symbol(_)
        )
    }) {
        return None;
    }
    Some(translate::name(id))
}
impl Visitor for MissingValues {
    fn visit_function_body(&mut self, body: &FunctionBody) {
        if let Some(guard) = nil_guard(body) {
            for (param, spec) in body.parameters().iter().zip(body.type_specifiers()) {
                if let (Parameter::Name(id), Some(spec)) = (param, spec)
                    && translate::name(id) == guard
                    && let TypeInfo::Optional { .. } = spec.type_info()
                    && let Some(pos) = spec.type_info().start_position()
                {
                    self.checked.insert(pos.bytes());
                }
            }
        }
    }
    fn visit_type_info(&mut self, ty: &TypeInfo) {
        if matches!(ty, TypeInfo::Optional { .. })
            || matches!(ty,TypeInfo::Basic(token) if token.token().to_string()=="nil")
        {
            if ty
                .start_position()
                .is_some_and(|p| self.checked.contains(&p.bytes()))
            {
                return;
            }
            self.unresolved.push(Finding::at(
                ty,
                "review optional value and decide what missing means before conversion",
            ));
        }
    }
}

struct Output {
    gleam: String,
    luau: String,
}

fn checked(module: &str, source: String, finish: impl FnOnce(Output) -> Outcome) -> Outcome {
    let mut formatted = String::with_capacity(source.len());
    if let Err(error) = gleam_format::pretty(
        &mut formatted,
        &ecow::EcoString::from(source),
        camino::Utf8Path::new(module),
    ) {
        return Outcome::Blocked {
            problems: vec![format!("could not format {module}: {error:?}")],
            decisions: vec![],
        };
    }
    match compile_module(GleamModule {
        module_name: module,
        source: &formatted,
    })
    .output
    {
        Ok(luau) => finish(Output {
            gleam: formatted,
            luau,
        }),
        Err(error) => Outcome::Blocked {
            problems: vec![format!(
                "generated module {module}: {}",
                crate::cli::diagnostics::format_compile_error(
                    &gleam_luau::CompileProjectError::Module(error)
                )
            )],
            decisions: vec![],
        },
    }
}

fn convert(file: &str, source: &str) -> Outcome {
    let tree = match full_moon::parse_fallible(source, LuaVersion::luau()).into_result() {
        Ok(tree) => tree,
        Err(errors) => {
            return Outcome::Blocked {
                problems: errors.iter().map(ToString::to_string).collect(),
                decisions: vec![],
            };
        }
    };
    let mut bindings = ConditionBindingProblems::default();
    bindings.visit_ast(&tree);
    if !bindings.problems.is_empty() {
        return Outcome::Blocked {
            problems: bindings.problems,
            decisions: vec![],
        };
    }
    let module = file
        .strip_suffix(".luau")
        .filter(|path| path.split('/').all(translate::valid_name));
    if let Some(module) = module {
        let leaf = module.rsplit('/').next().unwrap_or(module);
        if let Some(structured::Program { gleam, adapter }) = structured::module(tree.nodes(), leaf)
        {
            let name = format!("{module}_impl");
            return checked(&name, gleam, |output| Outcome::Adapted {
                module: name.clone(),
                output,
                adapter,
                runtime_exports: BTreeSet::new(),
            });
        }
    }
    let mut missing = MissingValues::default();
    missing.visit_ast(&tree);
    if !missing.unresolved.is_empty() {
        return Outcome::Blocked {
            problems: vec![],
            decisions: missing.unresolved,
        };
    }
    let Some(module) = module else {
        return Outcome::Preserved {
            finding: Finding::at(tree.nodes(), "retain original filename and script role"),
        };
    };
    let leaf = module.rsplit('/').next().unwrap_or(module);
    let direct = translate::module(tree.nodes(), leaf);
    let finding = if matches!(&direct, Ok(translate::Module::Native { .. }) | Err(_)) {
        match dynamic::module(tree.nodes(), leaf) {
            Ok(dynamic::Program {
                code,
                adapter,
                operations,
            }) => {
                let name = format!("{module}_impl");
                return checked(&name, code, |output| Outcome::Adapted {
                    module: name.clone(),
                    output,
                    adapter,
                    runtime_exports: operations,
                });
            }
            Err(reason) => Some(reason),
        }
    } else {
        None
    };
    match direct {
        Ok(translate::Module::Gleam(code)) => checked(module, code, |output| Outcome::Converted {
            module: module.to_owned(),
            output,
        }),
        Ok(translate::Module::Aliased { code, adapter }) => {
            let name = format!("{module}_impl");
            checked(&name, code, |output| Outcome::Adapted {
                module: name.clone(),
                output,
                adapter,
                runtime_exports: BTreeSet::new(),
            })
        }
        Ok(translate::Module::Native {
            bindings,
            native_exports,
            translated,
        }) => {
            let name = format!("{module}_bindings");
            checked(&name, bindings, |output| Outcome::Bridged {
                bindings: name.clone(),
                output,
                native_exports,
                translated,
            })
        }
        Err(reason) => Outcome::Preserved {
            finding: finding.unwrap_or(reason),
        },
    }
}

fn write(path: &Path, content: &str) -> Result<(), Failure> {
    if let Some(dir) = path.parent() {
        fs::create_dir_all(dir).map_err(|cause| file_error(dir, cause))?;
    }
    let mut output = fs::File::create_new(path).map_err(|cause| file_error(path, cause))?;
    std::io::Write::write_all(&mut output, content.as_bytes())
        .map_err(|cause| file_error(path, cause))
}

fn runtime_paths(
    entries: &[Entry<'_>],
    originals: &super::Sources,
) -> Result<BTreeMap<PathBuf, BTreeSet<&'static str>>, Failure> {
    let mut runtimes = BTreeMap::<PathBuf, BTreeSet<&'static str>>::new();
    for entry in entries {
        if let Outcome::Adapted {
            runtime_exports, ..
        } = &entry.outcome
            && !runtime_exports.is_empty()
        {
            let runtime = Path::new(entry.file).with_file_name("migration_runtime.luau");
            for ext in ["lua", "luau"] {
                let path = runtime.with_extension(ext);
                if originals.contains_key(path.to_string_lossy().as_ref()) {
                    return Err(Failure::Input(format!(
                        "runtime conflicts with {}",
                        path.display()
                    )));
                }
            }
            runtimes.entry(runtime).or_default().extend(runtime_exports);
        }
        if let Outcome::Bridged { bindings: name, .. } | Outcome::Adapted { module: name, .. } =
            &entry.outcome
            && ["lua", "luau"]
                .iter()
                .any(|ext| originals.contains_key(&format!("{name}.{ext}")))
        {
            return Err(Failure::Input(format!(
                "generated module {name} conflicts with an existing module"
            )));
        }
    }

    Ok(runtimes)
}
impl Conversion {
    fn destination(&self) -> Result<PathBuf, Failure> {
        let parent = self
            .out
            .parent()
            .filter(|p| !p.as_os_str().is_empty())
            .unwrap_or(Path::new("."));
        let leaf = self
            .out
            .file_name()
            .ok_or_else(|| Failure::Input("expected new output directory".into()))?;
        let out = parent
            .canonicalize()
            .map_err(|cause| file_error(parent, cause))?
            .join(leaf);
        let input = self
            .input
            .canonicalize()
            .map_err(|cause| file_error(&self.input, cause))?;
        if out.starts_with(&input) || out.try_exists().map_err(|cause| file_error(&out, cause))? {
            return Err(Failure::Input(format!(
                "{}: choose a new directory outside the input",
                out.display()
            )));
        }
        Ok(out)
    }

    pub(in crate::cli) fn run(&self) -> Result<(), Failure> {
        let out = self.destination()?;
        let originals = sources(&self.input)?;

        let entries = originals
            .iter()
            .map(|(file, source)| Entry {
                file,
                outcome: convert(file, source),
            })
            .collect::<Vec<_>>();
        let blocked = entries
            .iter()
            .filter(|entry| matches!(entry.outcome, Outcome::Blocked { .. }))
            .count();
        let converted = entries
            .iter()
            .filter(|entry| matches!(entry.outcome, Outcome::Converted { .. }))
            .count();
        let adapted = entries
            .iter()
            .filter(|entry| matches!(entry.outcome, Outcome::Adapted { .. }))
            .count();
        let bridged = entries
            .iter()
            .filter(|entry| matches!(entry.outcome, Outcome::Bridged { .. }))
            .count();
        let preserved = entries.len() - blocked - converted - adapted - bridged;
        let runtimes = runtime_paths(&entries, &originals)?;
        let report = serde_json::to_string_pretty(&entries)
            .map_err(|cause| Failure::Input(cause.to_string()))?;
        fs::create_dir(&out).map_err(|cause| file_error(&out, cause))?;
        write(&out.join("report.json"), &report)?;
        println!(
            "{} direct, {adapted} adapted, {bridged} bridged, {preserved} preserved, {blocked} blocked. {}",
            converted,
            out.join("report.json").display()
        );
        if blocked > 0 {
            return Err(Failure::Blocked(blocked));
        }
        let partial = entries.iter().any(|entry| match &entry.outcome {
            Outcome::Bridged { translated, .. } => !translated.is_empty(),
            Outcome::Preserved { .. }
            | Outcome::Converted { .. }
            | Outcome::Adapted { .. }
            | Outcome::Blocked { .. } => false,
        });
        if converted == 0 && adapted == 0 && !partial {
            return Err(Failure::Input(
                "no modules translated; refusing an unchanged round trip".into(),
            ));
        }
        write(
            &out.join("gleam.toml"),
            "name = \"converted_game\"\nversion = \"1.0.0\"\ntarget = \"javascript\"\n",
        )?;
        write(
            &out.join("manifest.toml"),
            "packages = []\n\n[requirements]\n",
        )?;
        for (runtime, exports) in runtimes {
            let source = dynamic::runtime_for(&exports).map_err(Failure::Input)?;
            for dir in ["native", "luau"] {
                write(&out.join(dir).join(&runtime), &source)?;
            }
        }
        for entry in entries {
            if let Outcome::Converted { module, output }
            | Outcome::Adapted { module, output, .. }
            | Outcome::Bridged {
                bindings: module,
                output,
                ..
            } = &entry.outcome
            {
                write(&out.join(format!("src/{module}.gleam")), &output.gleam)?;
                write(&out.join(format!("luau/{module}.luau")), &output.luau)?;
            }
            if let Outcome::Adapted { adapter, .. } = &entry.outcome {
                for dir in ["native", "luau"] {
                    write(&out.join(dir).join(entry.file), adapter)?;
                }
            }
            if matches!(
                entry.outcome,
                Outcome::Preserved { .. } | Outcome::Bridged { .. }
            ) {
                let source = originals
                    .get(entry.file)
                    .ok_or_else(|| Failure::Input(entry.file.to_owned()))?;
                write(&out.join("native").join(entry.file), source)?;
                write(&out.join("luau").join(entry.file), source)?;
            }
        }
        Ok(())
    }
}

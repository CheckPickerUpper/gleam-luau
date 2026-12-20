use super::{Failure, Sources, benchmark, read, sources};
use mlua::{Lua, VmState, chunk::ChunkMode};
use std::{
    path::PathBuf,
    time::{Duration, Instant},
};

#[derive(Debug, clap::Args)]
pub(crate) struct Comparison {
    /// Original directory of Luau modules.
    original: PathBuf,
    /// Candidate directory of Luau modules.
    candidate: PathBuf,
    /// Trusted Luau input driver, executed once per tree.
    #[arg(long)]
    scenario: PathBuf,
    /// Identical random seed for both runs.
    #[arg(long, default_value_t = 1)]
    seed: u32,
}

struct Run {
    observations: Vec<Vec<u8>>,
    elapsed: Duration,
    bytes: usize,
    profile: Option<benchmark::Profile>,
}

fn execute(modules: &Sources, driver: &str, seed: u32) -> mlua::Result<Run> {
    let lua = Lua::new();
    lua.set_memory_limit(128 * 1024 * 1024)?;
    let started = Instant::now();
    lua.set_interrupt(move |_| {
        if started.elapsed() > Duration::from_secs(15) {
            return Err(mlua::Error::runtime("scenario exceeded 15 seconds"));
        }
        Ok(VmState::Continue)
    });
    lua.globals().raw_remove("require")?;
    lua.sandbox(true)?;
    let chunks = lua.create_table()?;
    for (file, source) in modules {
        let (name, _) = file
            .rsplit_once('.')
            .ok_or_else(|| mlua::Error::runtime(file.clone()))?;
        if chunks.contains_key(name)? {
            return Err(mlua::Error::runtime(format!("duplicate module {name}")));
        }
        let chunk = lua
            .load(source)
            .set_mode(ChunkMode::Text)
            .set_name(format!("@{file}"))
            .into_function()?;
        chunks.raw_set(name, chunk)?;
    }
    let scenario = lua
        .load(driver)
        .set_mode(ChunkMode::Text)
        .set_name("@scenario")
        .into_function()?;
    let runner = lua
        .load(include_str!("observations.luau"))
        .into_function()?;
    let before = Instant::now();
    let (trace, workload) =
        runner.call::<(mlua::Table, Option<mlua::Function>)>((chunks, scenario, seed))?;
    let elapsed = before.elapsed();
    let bytes = lua.used_memory();
    let observations = trace
        .sequence_values::<mlua::LuaString>()
        .map(|value| value.map(|s| s.as_bytes().to_vec()))
        .collect::<mlua::Result<Vec<_>>>()?;
    if observations.is_empty() {
        return Err(mlua::Error::runtime("scenario made no observations"));
    }
    Ok(Run {
        observations,
        elapsed,
        bytes,
        profile: workload
            .as_ref()
            .map(|work| benchmark::measure(&lua, work))
            .transpose()?,
    })
}

fn preview(value: Option<&Vec<u8>>) -> String {
    value.map_or_else(
        || "<missing>".to_owned(),
        |bytes| {
            String::from_utf8_lossy(bytes)
                .escape_debug()
                .take(240)
                .collect()
        },
    )
}

impl Comparison {
    pub(in crate::cli) fn run(&self) -> Result<(), Failure> {
        let driver = read(&self.scenario)?;
        let run = |side, path: &PathBuf| {
            execute(&sources(path)?, &driver, self.seed)
                .map_err(|cause| Failure::Run { side, cause })
        };
        let original = run("original", &self.original)?;
        let candidate = run("candidate", &self.candidate)?;
        let count = original
            .observations
            .len()
            .max(candidate.observations.len());
        for index in 0..count {
            let left = original.observations.get(index);
            let right = candidate.observations.get(index);
            if left != right {
                return Err(Failure::Difference {
                    index: index + 1,
                    original: preview(left),
                    candidate: preview(right),
                });
            }
        }
        match (&original.profile, &candidate.profile) {
            (Some(left), Some(right)) => {
                if let Some(index) = left
                    .results
                    .iter()
                    .zip(&right.results)
                    .position(|(a, b)| a != b)
                {
                    return Err(Failure::Input(format!(
                        "workload checksum differs at batch {}",
                        index + 1
                    )));
                }
                println!(
                    "{count} observations and {} workload results matched (seed {}).",
                    left.results.len(),
                    self.seed
                );
                left.report("Original");
                right.report("Candidate");
                return Ok(());
            }
            (None, None) => {}
            _ => {
                return Err(Failure::Input(
                    "only one scenario returned a workload".into(),
                ));
            }
        }
        println!(
            "{count} observations matched (seed {}). Original {:?}, {} bytes. Candidate {:?}, {} bytes. Times include the driver, bytes are VM memory at finish.",
            self.seed, original.elapsed, original.bytes, candidate.elapsed, candidate.bytes
        );
        Ok(())
    }
}

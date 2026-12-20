use mlua::{Error, Function, Lua, Result};
use std::time::{Duration, Instant};

const BATCHES: usize = 512;
const ALLOCATION_BATCHES: usize = 64;

#[derive(PartialEq, Eq)]
pub(super) enum Checksum {
    Integer(mlua::Integer),
    Float(u64),
}

pub(super) struct Profile {
    pub(super) results: Vec<Checksum>,
    cpu: Duration,
    elapsed: Vec<Duration>,
    baseline: f64,
    peak: f64,
    retained: f64,
    collection: Duration,
}

fn thread_time() -> Result<Duration> {
    let stats = std::fs::read_to_string("/proc/thread-self/schedstat").map_err(Error::external)?;
    let nanos = stats
        .split_whitespace()
        .next()
        .ok_or_else(|| Error::runtime("missing Linux thread CPU time"))?
        .parse::<u64>()
        .map_err(Error::external)?;
    Ok(Duration::from_nanos(nanos))
}

fn batch(work: &Function) -> Result<Checksum> {
    let result = work.call::<mlua::Value>(())?;
    if let mlua::Value::Integer(n) = result {
        return Ok(Checksum::Integer(n));
    }
    if let mlua::Value::Number(n) = result
        && n.is_finite()
    {
        return Ok(Checksum::Float(n.to_bits()));
    }
    Err(Error::runtime("expected a finite numeric workload result"))
}

pub(super) fn measure(lua: &Lua, work: &Function) -> Result<Profile> {
    let mut results = Vec::with_capacity(BATCHES + ALLOCATION_BATCHES);
    let mut elapsed = Vec::with_capacity(BATCHES);
    lua.gc_collect()?;
    let start = thread_time()?;
    for _ in 0..BATCHES {
        let before = Instant::now();
        results.push(batch(work)?);
        elapsed.push(before.elapsed());
    }
    let cpu = thread_time()?.saturating_sub(start);
    elapsed.sort_unstable();
    lua.gc_collect()?;
    let counter = lua.globals().get::<Function>("collectgarbage")?;
    let heap = || counter.call::<f64>("count").map(|kib| kib * 1024.0);
    let baseline = heap()?;
    lua.gc_stop();
    let allocations = (0..ALLOCATION_BATCHES).try_for_each(|_| {
        results.push(batch(work)?);
        Ok::<_, Error>(())
    });
    let peak = heap();
    lua.gc_restart();
    allocations?;
    let before = Instant::now();
    lua.gc_collect()?;
    let collection = before.elapsed();
    Ok(Profile {
        results,
        cpu,
        elapsed,
        baseline,
        peak: peak?,
        retained: heap()?,
        collection,
    })
}

impl Profile {
    pub(super) fn report(&self, side: &str) {
        let percentile = |p: usize| {
            self.elapsed
                .get((BATCHES * p).div_ceil(100) - 1)
                .copied()
                .unwrap_or_default()
        };
        let growth = self.peak - self.baseline;
        println!(
            "{side} {BATCHES} batches, thread CPU {:?}, elapsed median {:?}, p95 {:?}, p99 {:?}. Heap {} bytes before, +{growth} over {ALLOCATION_BATCHES} batches with GC paused, {} after full collection ({:?}).",
            self.cpu,
            percentile(50),
            percentile(95),
            percentile(99),
            self.baseline,
            self.retained,
            self.collection
        );
    }
}

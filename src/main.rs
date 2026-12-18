//! Command-line front door for compiling Gleam projects to Luau.

mod cli;

use std::{panic, process::ExitCode, thread, time::Instant};

// Upstream `gleam-core`'s recursive parser can overflow the default 8 MiB stack on deep valid expressions.
const CLI_STACK_SIZE: usize = 64 * 1024 * 1024;

fn run_cli() -> ExitCode {
    match cli::run(&Instant::now) {
        Ok(()) => ExitCode::SUCCESS,
        Err(error) => {
            cli::report_error(&error);
            ExitCode::FAILURE
        }
    }
}

fn main() -> ExitCode {
    match thread::Builder::new()
        .name("gleam-luau".to_owned())
        .stack_size(CLI_STACK_SIZE)
        .spawn(run_cli)
    {
        Ok(handle) => match handle.join() {
            Ok(exit_code) => exit_code,
            Err(payload) => panic::resume_unwind(payload),
        },
        Err(error) => {
            eprintln!("error: failed to start compiler thread: {error}");
            ExitCode::FAILURE
        }
    }
}

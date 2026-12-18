use std::collections::{BTreeMap, BTreeSet};

/// Where one module's relative `require` leads.
#[derive(Clone, Debug, PartialEq, Eq, PartialOrd, Ord)]
pub enum NativeRequire {
    /// A module inside the output folder, which the build must supply.
    Module {
        /// The slash-separated module name from the output root, without `.luau`.
        module_name: String,
    },
    /// Somewhere outside the output folder, which the build cannot see or check.
    OutsideOutputFolder {
        /// The path as written.
        written_path: String,
        /// Where outside the output folder the path leads.
        place: UncheckedPlace,
    },
}

/// Where a `require` the build cannot check leads, as the warning about it says.
#[derive(Clone, Copy, Debug, PartialEq, Eq, PartialOrd, Ord, strum::Display)]
pub enum UncheckedPlace {
    /// A relative path that climbs out of the output folder, such as to a `Packages` folder
    /// Wally installs beside it.
    #[strum(to_string = "which is above the output folder")]
    AboveOutputFolder,
    /// A `game` path, which names whatever a Rojo project places in that service.
    #[strum(to_string = "which names a place in the game that the build does not write")]
    GameService,
    /// An `@` alias, which a `.luaurc` the build does not read defines.
    #[strum(to_string = "which goes through a require alias that the build does not read")]
    Alias,
}

/// A `require` that leads outside the output folder, which the build cannot check.
#[derive(Clone, Debug, PartialEq, Eq, PartialOrd, Ord)]
pub struct UncheckedRequire {
    /// The module holding the `require`.
    pub requiring_module: String,
    /// The path as written.
    pub written_path: String,
    /// Where outside the output folder the path leads.
    pub place: UncheckedPlace,
}

/// The modules a build's relative `require`s name, each with the modules naming it, and the
/// `require`s that lead outside the output folder.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct RequiredNativeModules {
    inside_output_folder: BTreeMap<String, BTreeSet<String>>,
    outside_output_folder: BTreeSet<UncheckedRequire>,
}

impl RequiredNativeModules {
    /// Records the relative `require`s `requiring_module` holds.
    pub fn record(&mut self, requiring_module: &str, requires: BTreeSet<NativeRequire>) {
        for require in requires {
            match require {
                NativeRequire::Module { module_name } => {
                    self.inside_output_folder
                        .entry(module_name)
                        .or_default()
                        .insert(requiring_module.to_owned());
                }
                NativeRequire::OutsideOutputFolder {
                    written_path,
                    place,
                } => {
                    self.outside_output_folder.insert(UncheckedRequire {
                        requiring_module: requiring_module.to_owned(),
                        written_path,
                        place,
                    });
                }
            }
        }
    }

    /// Each required module inside the output folder, with the modules requiring it.
    pub fn modules(&self) -> impl Iterator<Item = (&String, &BTreeSet<String>)> {
        self.inside_output_folder.iter()
    }

    /// Each `require` that leads outside the output folder.
    pub fn unchecked_requires(&self) -> impl Iterator<Item = &UncheckedRequire> {
        self.outside_output_folder.iter()
    }
}

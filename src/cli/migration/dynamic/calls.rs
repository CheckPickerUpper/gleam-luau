use full_moon::{
    ast::{Call, Expression, FunctionArgs, FunctionCall, Prefix, Suffix},
    tokenizer::TokenReference,
};

use super::super::translate::{Finding, name};
use super::{CallResult, Result, Scope, can_expand, generated_name, key, string};

impl Scope {
    fn prefix(&self, prefix: &Prefix) -> Result<String> {
        match prefix {
            Prefix::Name(id) => self.lookup(id),
            Prefix::Expression(expr) => self.value(expr),
            _ => Err(Finding::at(prefix, "unknown receiver")),
        }
    }
    fn arguments(&self, args: &FunctionArgs) -> Result<String> {
        match args {
            FunctionArgs::Parentheses { arguments, .. } => self.pack(arguments.iter()),
            FunctionArgs::String(token) => Ok(format!("single({})", string(token)?)),
            FunctionArgs::TableConstructor(table) => Ok(format!("single({})", self.table(table)?)),
            _ => Err(Finding::at(args, "unknown call arguments")),
        }
    }
    fn fixed_arguments(&self, arguments: &FunctionArgs) -> Result<Option<Vec<String>>> {
        match arguments {
            FunctionArgs::Parentheses { arguments, .. } => {
                if arguments.iter().last().is_some_and(can_expand) {
                    return Ok(None);
                }
                arguments
                    .iter()
                    .map(|argument| self.value(argument))
                    .collect::<Result<Vec<_>>>()
                    .map(Some)
            }
            FunctionArgs::String(token) => Ok(Some(vec![string(token)?])),
            FunctionArgs::TableConstructor(table) => Ok(Some(vec![self.table(table)?])),
            _ => Err(Finding::at(arguments, "unknown call arguments")),
        }
    }
    fn call(&self, receiver: &str, call: &Call, result: CallResult) -> Result<String> {
        let (receiver, arguments) = match call {
            Call::AnonymousCall(arguments) => (receiver.to_owned(), arguments.as_ref()),
            Call::MethodCall(method) => (
                format!("bind_method({receiver},{})", key(method.name())),
                method.args(),
            ),
            _ => return Err(Finding::at(call, "unknown function call")),
        };
        match result {
            CallResult::All => Ok(format!("invoke({receiver},{})", self.arguments(arguments)?)),
            CallResult::First => {
                let Some(arguments) = self.fixed_arguments(arguments)? else {
                    return Ok(format!(
                        "item(invoke({receiver},{}),1.0)",
                        self.arguments(arguments)?
                    ));
                };
                let arity = arguments.len();
                let signature = vec!["Value"; arity].join(", ");
                let callable = generated_name(&format!("callable_{arity}"));
                self.declarations.borrow_mut().insert(format!(
                    "@external(javascript, \"roblox:identity\", \"identity\")\nfn {callable}(value: Value) -> fn({signature}) -> Value"
                ));
                Ok(format!("{callable}({receiver})({})", arguments.join(", ")))
            }
        }
    }
    fn required_path<'a>(&self, prefix: &Prefix, suffix: &'a Suffix) -> Option<&'a TokenReference> {
        let Prefix::Name(identifier) = prefix else {
            return None;
        };
        if name(identifier) != "require" || self.locals.contains_key("require") {
            return None;
        }
        let Suffix::Call(Call::AnonymousCall(arguments)) = suffix else {
            return None;
        };
        match arguments.as_ref() {
            FunctionArgs::String(path) => Some(path),
            FunctionArgs::Parentheses { arguments, .. } if arguments.len() == 1 => {
                let Expression::String(path) = arguments.iter().next()? else {
                    return None;
                };
                Some(path)
            }
            FunctionArgs::Parentheses { .. } | FunctionArgs::TableConstructor(_) | _ => None,
        }
    }
    fn require(&self, path: &TokenReference) -> String {
        let source = name(path);
        if let Some(loader) = self.adapter.borrow().requirements.get(&source) {
            return format!("{loader}()");
        }
        let module = source
            .trim_matches(['\'', '"'])
            .rsplit('/')
            .next()
            .map_or("", |part| part);
        let preferred = format!("load_{module}");
        let loader = self.adapter_field(
            &preferred,
            &format!("function() return require({source}) end"),
            "fn() -> Value",
        );
        self.adapter
            .borrow_mut()
            .requirements
            .insert(source, loader.clone());
        format!("{loader}()")
    }
    pub(super) fn chain(&self, prefix: &Prefix, suffixes: &[&Suffix]) -> Result<String> {
        let mut chain = suffixes.iter().copied().peekable();
        let mut receiver = match chain
            .peek()
            .and_then(|suffix| self.required_path(prefix, suffix))
        {
            Some(path) => {
                chain.next();
                self.require(path)
            }
            None => self.prefix(prefix)?,
        };
        for suffix in chain {
            receiver = match suffix {
                Suffix::Index(index) => self.read_index(&receiver, index)?,
                Suffix::Call(call) => self.call(&receiver, call, CallResult::First)?,
                Suffix::TypeInstantiation(_) | _ => {
                    return Err(Finding::at(suffix, "unsupported suffix"));
                }
            };
        }
        Ok(receiver)
    }
    pub(super) fn lower_call(&self, call: &FunctionCall, result: CallResult) -> Result<String> {
        let parts = call.suffixes().collect::<Vec<_>>();
        let Some((last_suffix @ Suffix::Call(last), rest)) = parts.split_last() else {
            return Err(Finding::at(call, "expected a call"));
        };
        if rest.is_empty()
            && let Some(path) = self.required_path(call.prefix(), last_suffix)
        {
            let required = self.require(path);
            return Ok(match result {
                CallResult::First => required,
                CallResult::All => format!("single({required})"),
            });
        }
        self.call(&self.chain(call.prefix(), rest)?, last, result)
    }
}

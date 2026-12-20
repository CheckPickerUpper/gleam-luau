use std::collections::BTreeMap;

use gleam_core::{
    ast::{
        AssignmentKind, ClauseGuard, Constant, TypedAssignment, TypedClauseGuard, TypedConstant,
        TypedExpr, TypedFunction, TypedModule,
        visit::{self, Visit},
    },
    type_::ValueConstructorVariant,
};

use super::SelfTailTarget;

pub(in crate::luau::lower) struct ModuleFunctionUses<'module> {
    module: &'module str,
    uses: BTreeMap<&'module str, usize>,
}

impl<'module> ModuleFunctionUses<'module> {
    pub(in crate::luau::lower) fn read(module: &'module TypedModule) -> Self {
        let mut visitor = Self {
            module: module.name.as_str(),
            uses: BTreeMap::new(),
        };
        visitor.visit_typed_module(module);
        visitor
    }

    pub(super) fn count(&self, function: &str) -> usize {
        match self.uses.get(function) {
            Some(&count) => count,
            None => 0,
        }
    }

    fn add(&mut self, module: &str, function: &'module str) {
        if module == self.module {
            let count = self.uses.entry(function).or_insert(0);
            *count = count.saturating_add(1);
        }
    }
}

impl<'module> Visit<'module> for ModuleFunctionUses<'module> {
    fn visit_typed_expr(&mut self, expression: &'module TypedExpr) {
        if let Some((module, function)) = expression.module_function_name() {
            self.add(module, function);
        }
        visit::visit_typed_expr(self, expression);
    }

    fn visit_typed_constant(&mut self, constant: &'module TypedConstant) {
        if let Constant::Var {
            constructor: Some(constructor),
            ..
        } = constant
            && let ValueConstructorVariant::ModuleFn { module, name, .. } = &constructor.variant
        {
            self.add(module, name);
        }
        visit::visit_typed_constant(self, constant);
    }

    fn visit_typed_assignment(&mut self, assignment: &'module TypedAssignment) {
        if let AssignmentKind::Assert {
            message: Some(message),
            ..
        } = &assignment.kind
        {
            self.visit_typed_expr(message);
        }
        visit::visit_typed_assignment(self, assignment);
    }

    fn visit_typed_clause_guard(&mut self, guard: &'module TypedClauseGuard) {
        if let ClauseGuard::ModuleSelect { literal, .. } = guard {
            self.visit_typed_constant(literal);
        }
        visit::visit_typed_clause_guard(self, guard);
    }
}

pub(super) fn count_self_uses(function: &TypedFunction, target: SelfTailTarget<'_>) -> usize {
    let mut visitor = ModuleFunctionUses {
        module: target.module_name,
        uses: BTreeMap::new(),
    };
    visitor.visit_typed_function(function);
    visitor.count(target.function_name)
}

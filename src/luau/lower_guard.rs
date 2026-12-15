use gleam_core::{
    ast::{ClauseGuard, TypedClauseGuard, TypedConstant},
    exhaustiveness::Body,
};

use super::lower_case::CaseStrings;
use super::lower_constant::ConstantValue;
use super::lower_expression::classify_binary_operator;
use super::{MemberKind, ModuleEmitter, guard_constant_slot, local_name, render_positional_field};
use crate::{CompileModuleError, LuauRefusal};

impl<'module> ModuleEmitter<'module, '_> {
    pub(super) fn lower_guard(
        &mut self,
        guard: &'module TypedClauseGuard,
        body: &Body,
        strings: &CaseStrings<'_>,
    ) -> Result<String, CompileModuleError> {
        let location = guard.location();
        match guard {
            ClauseGuard::Block { value, .. } => self.lower_guard(value, body, strings),
            ClauseGuard::BinaryOperator {
                operator,
                left,
                right,
                ..
            } => {
                let operator = classify_binary_operator(*operator, || left.type_());
                let left = self.lower_guard(left, body, strings)?;
                let right = self.lower_guard(right, body, strings)?;
                Ok(self.render_binary_operator(operator, &left, &right))
            }
            ClauseGuard::Not { expression, .. } => {
                let expression = self.lower_guard(expression, body, strings)?;
                Ok(format!("(not {expression})"))
            }
            ClauseGuard::Var { name, .. } => {
                // Read the matched value directly so the branch's binding cannot shadow the fallback.
                if let Some((_, value)) = body.bindings.iter().find(|(binding, _)| binding == name)
                {
                    return self.lower_pattern_value(value, strings, location);
                }
                Ok(local_name(name))
            }
            ClauseGuard::TupleIndex { tuple, index, .. }
            | ClauseGuard::FieldAccess {
                container: tuple,
                index: Some(index),
                ..
            } => {
                let value = self.lower_guard(tuple, body, strings)?;
                Ok(render_positional_field(&value, *index))
            }
            ClauseGuard::FieldAccess {
                label, index: None, ..
            } => Err(self.refuse(
                location,
                LuauRefusal::GuardFieldIndex {
                    label: label.to_string(),
                },
            )),
            ClauseGuard::ModuleSelect {
                module_name, label, ..
            } => Ok(self.member_reference(module_name, label, MemberKind::Constant)),
            ClauseGuard::Constant(literal) => self.lower_guard_constant(literal),
            ClauseGuard::Invalid { .. } => {
                Err(self.refuse(location, LuauRefusal::InvalidExpression))
            }
        }
    }

    fn lower_guard_constant(
        &mut self,
        constant: &'module TypedConstant,
    ) -> Result<String, CompileModuleError> {
        match self.lower_constant(constant)? {
            ConstantValue::Inline(source) => Ok(source),
            ConstantValue::Initializer(source) => {
                let index;
                if let Some(existing) = self
                    .guard_constants
                    .iter()
                    .position(|value| *value == source)
                {
                    index = existing;
                } else {
                    index = self.guard_constants.len();
                    self.guard_constants.push(source);
                }
                Ok(guard_constant_slot(self.member_name, index))
            }
        }
    }
}

use std::collections::{BTreeMap, BTreeSet};

use crate::luau::module_model::{
    LuauFunctionBody, LuauMember, LuauMemberBody, MemberKind, MemberReference,
};

pub(in crate::luau) fn reachable_module_members<'members, 'module>(
    module: &str,
    members: &'members [LuauMember<'module>],
) -> Vec<&'members LuauMember<'module>> {
    let indexed = members
        .iter()
        .map(|member| (member_identity(module, member), member))
        .collect::<BTreeMap<_, _>>();
    let mut pending = indexed
        .iter()
        .filter(|(_, member)| is_module_member_root(member))
        .map(|(&reference, _)| reference)
        .collect::<Vec<_>>();
    let mut reachable = BTreeSet::new();
    while let Some(reference) = pending.pop() {
        if !reachable.insert(reference) {
            continue;
        }
        if let Some(member) = indexed.get(&reference) {
            pending.extend(
                member
                    .references
                    .iter()
                    .copied()
                    .filter(|reference| reference.module == module),
            );
        }
    }
    members
        .iter()
        .filter(|member| reachable.contains(&member_identity(module, member)))
        .collect()
}

fn member_identity<'module>(
    module: &'module str,
    member: &LuauMember<'module>,
) -> MemberReference<'module> {
    let kind = match &member.body {
        LuauMemberBody::Function { .. } => MemberKind::Function,
        LuauMemberBody::Constant { .. } => MemberKind::Constant,
    };
    MemberReference {
        module,
        name: member.name,
        kind,
    }
}

fn is_module_member_root(member: &LuauMember<'_>) -> bool {
    if !member.publicity.is_private() {
        return true;
    }
    match &member.body {
        LuauMemberBody::Constant { .. }
        | LuauMemberBody::Function {
            body: LuauFunctionBody::ExternalModuleExport { .. },
            ..
        } => true,
        LuauMemberBody::Function {
            body: LuauFunctionBody::Statements {
                chunk_constants, ..
            },
            ..
        } => !chunk_constants.is_empty(),
    }
}

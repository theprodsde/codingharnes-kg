---
name: infrastructure-as-code
description: Change declarative infrastructure and environment definitions safely, including plan review, state handling, environment parity, drift, and destructive-change control.
---

# Infrastructure as Code

Use when changing infrastructure definitions, cluster manifests, environment provisioning, networking, or platform resources. Follow `../solid-tdd-craft/SKILL.md` and its Restrictions.

An infrastructure change is a production change in waiting: use `../deployment/SKILL.md` for rollout, `../configuration-secrets/SKILL.md` for settings and credentials, `../observability-recovery/SKILL.md` for the signals it must emit, and `../architecture-decisions/SKILL.md` when it commits the project to a platform direction. Authoring a definition does not authorize applying it.

## Before implementation

- Inspect the existing definitions, module structure, naming, tagging, regions, and environment layout. Reuse the project's established modules and conventions instead of introducing a parallel pattern or a second tool.
- Identify how state is stored, locked, and backed up, and which identity applies changes. Confirm which environments exist and which of them this change targets.
- Identify the resources the change could replace or destroy, their data, and who owns the decision to accept that. Unresolved ownership blocks the change.

## Implementation checks

1. Keep definitions declarative and version-controlled. Make the committed definition the source of truth; manual console changes must be either imported or reverted, not left as drift.
2. Parameterize by environment rather than duplicating definitions, and keep non-production and production structurally comparable so a change tested in one is meaningful in the other. Record deliberate differences such as capacity and redundancy.
3. Review the generated plan or diff before applying, resource by resource. Identify every replacement, deletion, and identity or network change; a plan that destroys or recreates a stateful resource needs explicit owner approval and a data-preservation plan.
4. Grant each resource and each applying identity only the permissions it needs. Default to private networking, encryption in transit and at rest, and no public exposure unless the requirement states it.
5. Reference secrets from the approved secret manager; never place credentials, keys, or connection strings in definitions, variable files, or state-adjacent artifacts. Treat state files as sensitive.
6. Order dependent changes explicitly, and sequence infrastructure against application and schema changes so running versions stay compatible throughout. Coordinate with `../database-production/SKILL.md` where persistence is affected.
7. Define the resources' operational properties with the change: health signals, limits, scaling behavior, backups, and retention. An unmonitored or unbacked-up stateful resource is not complete.
8. Define how to reverse the change, including what a reversal cannot restore. Destroying and recreating is not a rollback for anything holding data or external identity.

## STOP conditions

- STOP if the plan replaces or destroys a resource holding data, and no owner has approved it with a preservation plan.
- STOP before applying, destroying, importing, or unlocking state in any environment without explicit authorization for that environment.
- STOP if the change would widen network exposure, relax encryption, or broaden an IAM permission.
- STOP if it would disable deletion protection, backups, or audit logging.
- STOP if a secret would be placed in a definition, a variable file, or an output.
- STOP if drift was found and reconciling it would overwrite real resources based on an assumption.

## Restrictions

- Do not apply, destroy, import, taint, unlock, or otherwise mutate real infrastructure or state without explicit authorization for that environment. Plan output is not permission to apply.
- Do not hand-edit or delete state files, disable locking, or reconcile drift by forcing state to match an assumption.
- Do not broaden network exposure, relax encryption, widen IAM permissions, or disable deletion protection, backups, or audit logging as an incidental fix.
- Do not add a new provider, platform, region, or paid managed service without approval, and do not introduce speculative infrastructure the requirement does not need.
- Do not use production data or live credentials to test a definition, and do not assume a non-production apply proves production safety.

## Verification gates

- Run the project's validation, formatting, policy, and security checks for the definitions, and generate a plan against the intended environment. Report the exact commands and the plan's destructive actions.
- Confirm no secret is present in definitions, variables, or outputs, and that permissions and exposure are no broader than before unless the requirement approved it.
- Where risk requires it, rehearse the change and its reversal in an authorized non-production environment, and say plainly which environments were and were not exercised.
- Report applied versus planned state, owner approvals obtained, irreversible actions, and drift found. Missing owner approval for a destructive or stateful change remains a blocker.

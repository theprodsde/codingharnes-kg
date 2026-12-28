# Delivery and Reporting Policy

Load this when the entry skill's routing table does not settle a case, or when a report needs more than the completion template. The entry skill's `Procedure`, `STOP conditions`, and `Restrictions` are authoritative and are not repeated here.

## Delivery rules

These qualify the Procedure; they do not change its order.

- Reuse an existing path before introducing a parallel implementation.
- For each criterion, identify the real entry point, the affected callers or consumers, the observable result, and the smallest test that proves it.
- Include registration, dependency injection, route mounting, and feature-flag states where relevant. A reference or import alone is not execution evidence.
- Deliver a complete usable path within the approved scope.
- Do not leave placeholder responses, hard-coded sample data, disconnected components, or unused replacement code in a delivered feature.
- Explicitly requested scaffolding is allowed, but label it incomplete and name the missing integration.
- Apply risk-specific checks only where affected. Do not demand an unrelated recovery rehearsal for a local UI fix, or omit required recovery evidence for a migration.
- Identify the requested outcome, supported environments, existing implementation, and project-required checks before planning against them.

## Nuanced routing

The entry skill's table covers the common cases. These need judgment:

| Work | Required guidance |
|---|---|
| Performance investigation or optimization | The affected frontend, backend, or database companion, plus production readiness's performance evidence protocol |
| Architecture change | The existing architecture's skill; compare alternatives only when boundaries actually change |
| Persistent data through an ORM | Database production still applies; an ORM does not remove the migration or query concern |
| Full-stack change | Every affected layer together, verifying the real integrated path |
| A companion selected directly by the user | That companion, plus the entry skill's core rules and Restrictions |
| Documentation-only change | No invented behavioral test; explain why a behavioral test is not applicable |

Revisit the selection when scope changes mid-task. A UI fix that turns out to change an API contract acquires the contract gate at that moment.

## Reporting rules

- Report the behavior changed, the affected integration paths, the exact checks and their results, and the remaining risks or blockers.
- Use **verified**, **failed**, **not run** (with reason), **blocked** (with owner), or **not applicable** (with reason). Never leave a criterion unlabeled.
- Connect each requested outcome to the implemented entry point and its verification result.
- Distinguish mocked checks from real integration evidence, and a planned procedure from a rehearsed one.
- Report pre-existing failures separately from failures this change introduced. Do not claim a green suite when the baseline was already failing.
- Keep the report proportional to the change, and use the existing task or report format rather than adding tracking files.
- Update related contract, configuration, and operator documentation when behavior or operations change.
- Use measurable project acceptance criteria rather than an unsupported claim of "production quality". A checklist is not proof of readiness, and "no review findings" is not release approval.
- Mark native skill activation "not verified" when it could not be observed. A claimed skill name is not loading evidence.

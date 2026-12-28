---
name: requirements-acceptance
description: Turn a product request into observable acceptance criteria, scope boundaries, and the checks that will prove each outcome, before design or implementation begins.
---

# Requirements and Acceptance Criteria

Use at the start of a feature, change request, or bug report, before design and implementation. Follow `../solid-tdd-craft/SKILL.md` and its Restrictions. This skill produces the acceptance contract that `../tdd-workflow/SKILL.md` turns into tests; it does not authorize implementation scope beyond what the requester approved.

## Before implementation

- Identify the requester, the affected users or systems, and the outcome they need. Restate the request in terms of observable behavior, not proposed solutions.
- Find existing requirements, tickets, product documentation, and prior art in the repository before writing new criteria. Reuse the project's existing format rather than introducing a parallel specification system.
- Establish which decisions are already made and which are open. Unresolved decisions that change behavior, compatibility, permissions, or data handling go to the authorized owner; do not invent thresholds, policies, or target numbers to fill a gap.

## Implementation checks

1. State each acceptance criterion as an observable outcome at a real entry point: the screen, endpoint, job, or command a user or caller actually invokes, and the result they can see or verify.
2. For each criterion, identify input boundaries, invalid inputs, failure paths, and the smallest check that would prove the behavior. A criterion with no possible check is not yet a requirement.
3. Record explicit non-goals and out-of-scope items. Distinguish what this change must do from what a later change may do, and from behavior that must remain unchanged.
4. Identify preserved contracts: existing API/event shapes, permissions, tenant boundaries, persisted data, and user-visible behavior outside the requested change. Name the affected consumers.
5. Identify which quality attributes the request actually constrains, and find the project's approved budgets for them: accessibility targets, supported runtimes and browsers, performance workloads, service objectives, migration limits, and retention rules. Record "not specified; owner decision required" where a required budget is absent.
6. Decompose the request into independently verifiable increments, each delivering an observable outcome. Avoid increments that only add unused scaffolding.
7. Confirm the restated criteria with the requester when the interpretation could reasonably differ, especially for ambiguous failure behavior, partial success, and concurrent or repeated requests.

## STOP conditions

- STOP if a criterion has no entry point, no observable result, or no possible check.
- STOP if a required threshold or budget is missing. Record it as an owner decision; do not choose a number.
- STOP if "works correctly" or "production quality" is standing in for a criterion.
- STOP if the interpretation could reasonably differ and the requester has not confirmed it.
- STOP before treating analysis as permission to implement.

## Restrictions

- Do not invent acceptance thresholds, service objectives, compliance claims, or policy decisions the project has not approved. Record them as open owner decisions instead.
- Do not expand scope beyond the request. Related improvements discovered during analysis are proposals, not approved work.
- Do not restate an implementation proposal as a requirement, or accept "works correctly" and "production quality" as criteria without an observable outcome and a check.
- Do not create new tracking files, templates, or requirement systems when the project already has one.
- Do not treat requirements analysis as authorization to implement, change contracts, or access production data.

## Verification gates

- Check every criterion names an entry point, an observable result, and the check that proves it. Missing checks block the start of implementation, not just its completion.
- Confirm boundaries, invalid inputs, and relevant failure paths are covered, not only the happy path.
- Confirm preserved contracts and affected consumers are listed, and that applicable budgets are either found in project documentation or recorded as open decisions.
- Report the agreed criteria, non-goals, open owner decisions, and assumptions made in their absence. Unresolved decisions that block behavior remain blockers. Hand the result to `../tdd-workflow/SKILL.md` for test-first implementation and to `../architecture-decisions/SKILL.md` when a design decision needs recording.

---
name: problem-decomposition
description: Break a request into the smallest verifiable increments and decide what to do first, before writing code. Use at the start of any non-trivial task.
---

# Problem Decomposition

Use before design and before editing, when a request is larger than one obvious change. Follow `../solid-tdd-craft/SKILL.md` and its Restrictions.

This skill decides *what to do first*. `../requirements-acceptance/SKILL.md` decides *what counts as done*, and `../tdd-workflow/SKILL.md` executes each increment.

## Procedure

Do these in order. Do not skip ahead to step 6.

1. Restate the request in one sentence, in terms of what a user or caller will observe.
2. List what you do not know. Mark each item `look` (findable in the repository), `ask` (needs the owner's decision), or `assume` (a safe default exists).
3. Resolve every `look` item now, using `../codebase-investigation/SKILL.md`. Do not guess what you can read.
4. Apply `../handling-uncertainty/SKILL.md` to the `ask` and `assume` items.
5. Write the list of increments. Each one must deliver an observable outcome on a real application path.
6. Pick the first increment: the smallest one that proves the approach works end to end.
7. Name the failing test for that increment, then hand off to `../tdd-workflow/SKILL.md`.

## Choosing increments

- Order increments so the riskiest assumption is tested first, not the easiest code.
- Make each increment independently verifiable. If increment B cannot be checked without increment C, merge them.
- Prefer one thin slice through every layer over one complete layer. A finished data model with no reachable behavior proves nothing.
- Keep each increment small enough that its failing test is obvious before you write it. If you cannot name the test, the increment is still too large or too vague.
- Do not create an increment whose only output is scaffolding, configuration, or an unused helper.

## STOP conditions

- STOP if you cannot state the observable outcome of the first increment. Return to step 1.
- STOP if you cannot name the failing test for the first increment. The increment is not yet defined.
- STOP and ask the owner if an `ask` item blocks the first increment.
- STOP if the plan requires a new dependency, a public API change, a schema change, or new infrastructure. Those need approval before you continue.
- STOP if the first increment cannot be verified without production data or live access.

## Restrictions

- Do not begin implementing before step 6 identifies the first increment.
- Do not expand the plan beyond the request. Improvements you notice are proposals, not approved work.
- Do not plan around code you have not read.
- Do not split a trivial change into increments. A one-line fix needs one test, not a plan.
- Do not record an `assume` item silently; state the assumption in your report.

## Verification

- Check each increment names an entry point, an observable result, and a test.
- Check the first increment exercises a real application path rather than an isolated helper.
- Report the increment list, the chosen first step, assumptions made, and open owner decisions. Unresolved blocking decisions remain blockers.

---
name: clean-code
description: Improve readability and maintainability when writing, refactoring, or reviewing code.
---

# Clean Code

For implementation, follow `../solid-tdd-craft/SKILL.md` and its Restrictions; for refactoring, preserve behavior with `../tdd-workflow/SKILL.md`. Review requests remain read-only.

## Procedure

1. Run the project's formatter, linter, and type checks first. Fix what they report before judging anything by eye.
2. Read the code you are about to change, and the code around it, for the conventions it already follows.
3. Make the behavioral change first, under test. Keep cleanup separate from behavior change.
4. Clean up only what your change touched: names that do not reveal intent, nesting you added, duplication your change created.
5. Rerun the tests and checks. If behavior changed during cleanup, the cleanup was not behavior-preserving — revert and redo it.
6. Report what improved and why; do not claim shorter code is automatically better.

Use the project's formatter, linter, and conventions first. If the project has no limits, use these as warning thresholds rather than reasons for mechanical refactoring:

| Measure | Guideline |
|---|---:|
| Function or method | 20 lines |
| Parameters | 3 |
| Nesting depth | 2 |
| Cyclomatic complexity | 10 |
| Class / source file | 200 / 300 lines |
| Line length | 120 characters |

- Choose names that reveal intent: verbs for operations, nouns for concepts, and `is` / `has` / `can` for booleans.
- Keep each function at one level of abstraction and avoid hidden side effects or boolean mode flags.
- Replace unexplained magic values with meaningful constants; validate external input at system boundaries.
- Surface specific errors instead of swallowing them or returning success-shaped fallbacks.
- Prefer removing duplication of knowledge, but do not invent an abstraction for one-off similarities; apply the Rule of Three.
- Build only what an acceptance criterion requires. Comments explain why, not what; remove commented-out code.
- Keep modules cohesive and within the project's conventions. Split when responsibilities or reasons to change are genuinely independent, not just to satisfy a line count.
- Preserve type safety and contracts. Prefer precise types, existing validation helpers, and explicit handling of optional values over unchecked casts or disabling diagnostics.
- Reuse existing utilities before adding new ones. Remove superseded code only within the requested scope and ensure replacements have real callers; do not leave parallel unused implementations.

## STOP conditions

- STOP if a cleanup would change observable behavior. That is a behavioral change and needs its own test.
- STOP if you are refactoring code the task did not ask you to touch.
- STOP if the only justification is a threshold in the table above. These are prompts, not defects.
- STOP before extracting an abstraction for a single case. Apply the Rule of Three.
- STOP if a replacement would leave the superseded implementation in place with no callers.

## Verification

Run relevant behavior tests and the existing formatter, lint, and type checks for implementation changes. Treat the thresholds above as review prompts, not proof of quality. Report concrete maintainability improvements and any behavior or compatibility deviation instead of claiming that shorter code is automatically better.

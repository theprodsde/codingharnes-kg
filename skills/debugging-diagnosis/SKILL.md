---
name: debugging-diagnosis
description: Diagnose a defect by reproducing it, localizing the cause, and testing one hypothesis at a time before changing code. Use for bug reports, failing tests, and incidents.
---

# Debugging and Diagnosis

Use when something is broken: a bug report, a failing test, an unexpected result, or an incident. Follow `../solid-tdd-craft/SKILL.md` and its Restrictions.

Diagnosis comes before repair. A fix written before the cause is known usually changes a symptom, and often adds a second defect. For production incidents, also use `../observability-recovery/SKILL.md`; restoring service may precede diagnosis there.

## Procedure

1. Establish the expected behavior and the actual behavior, each as a concrete observation. "It does not work" is not a symptom.
2. Reproduce the defect deterministically. Capture the exact input, state, environment, and command that produce it.
3. Write a failing test that reproduces it, using `../tdd-workflow/SKILL.md`. This test is the definition of the bug and stays in the suite afterwards.
4. Localize: narrow the failure to the smallest region of code or data that still exhibits it. Bisect the path, the input, or the history — whichever is cheapest.
5. Form one hypothesis that explains the whole symptom. State what it predicts you would see if it were true.
6. Test that prediction with the smallest possible check. If it is wrong, discard the hypothesis and return to step 5. Do not accumulate half-applied fixes.
7. Fix the confirmed cause, minimally. Confirm the failing test now passes and the rest of the suite still does.
8. Look for the same cause elsewhere, and report whether the class of defect exists in sibling code.

## Diagnosis rules

- Reproduce before theorizing. An unreproducible defect is an investigation, not a fix.
- Change one thing at a time, and revert changes that did not help. Several simultaneous edits make the result uninterpretable.
- Read the actual error, the full stack trace, and the logs before forming a hypothesis. Most causes are stated in the output.
- Prefer the explanation that accounts for every observed symptom over the one that is easiest to fix.
- Distinguish the proximate cause from the reason it was possible. Fix the proximate cause within scope, and report the deeper cause.
- Trust observations over expectations. If the code "cannot" produce the output, one of your assumptions about which code runs is wrong — verify with `../codebase-investigation/SKILL.md`.
- Treat a test that fails intermittently as a determinism defect with an owner; see `../test-strategy/SKILL.md`.

## STOP conditions

- STOP if you cannot reproduce the defect. Report what you tried and ask for the input, environment, or trace you need.
- STOP if you are about to change code without a confirmed hypothesis.
- STOP if the fix requires widening permissions, relaxing validation, or disabling a check. Take that to the owner.
- STOP if diagnosis requires production data or live access, and request authorization instead.
- STOP after two failed hypotheses and re-read the evidence from step 1; do not continue guessing.

## Restrictions

- Do not fix a symptom you cannot explain, and do not add defensive code to suppress an error whose cause is unknown.
- Do not delete, skip, weaken, or retry a failing test to make the suite green.
- Do not remove the reproduction test after the fix.
- Do not expand the change beyond the confirmed cause. Related defects found during diagnosis are separate, reported work.
- Do not alter live systems, data, or configuration while diagnosing without explicit authorization.

## Verification

- Confirm the reproduction test failed for the stated reason before the fix and passes after it.
- Run the affected suite and report pre-existing failures separately from this change's results.
- Report the symptom, the reproduction, the confirmed cause, the evidence that confirmed it, the fix, and any related risk left unaddressed.

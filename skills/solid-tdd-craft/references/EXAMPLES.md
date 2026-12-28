# Worked Examples

Load this when a rule in a skill is clear but its application is not. Each example contrasts output that satisfies the rule with output that looks similar and does not.

These are illustrations of form, not templates to copy literally. Use the project's own stack, naming, and commands.

## Acceptance criteria

**Weak — no entry point, no observable result, no possible check:**

> Users can manage their profile. Error handling works correctly. The code is production quality.

**Strong — each line names where, what is observed, and what proves it:**

> 1. `PATCH /users/me` with a valid `displayName` returns 200 and the new name is returned by a subsequent `GET /users/me`. Check: integration test against the mounted route.
> 2. `PATCH /users/me` with a `displayName` over 80 characters returns 422 with `field: displayName` and the stored name is unchanged. Check: integration test asserting the response and a re-read.
> 3. `PATCH /users/me` without a session returns 401 and does not write. Check: integration test on the deny path.
> 4. Non-goal: changing email, which still requires the existing verification flow.
> 5. Open owner decision: whether display names must be unique. Proceeding on "not unique", matching current behavior.

Why: every line names a real endpoint, a result someone can see, and the check that proves it. "Error handling works" names nothing, so nothing can fail.

## Red step

**Not a red step — the test fails before reaching the behavior:**

```text
ImportError: cannot import name 'updateProfile' from 'app.users'
```

That is a setup failure. It proves the module does not exist, not that the behavior is missing. Fix the wiring, then get a real assertion failure.

**A red step — the behavior is reached and the assertion fails:**

```text
AssertionError: expected status 422, got 200
  at test_rejects_display_name_over_80_chars
```

Why: the route ran, the input was accepted, and the test says exactly which expectation the code does not yet meet. Only this kind of failure licenses writing the production code.

## Unknowns

A task says: *"Cache the dashboard query. It's slow."*

| Unknown | Class | Action |
|---|---|---|
| Which query the dashboard runs | Look | Read the handler and its callers; do not guess the query |
| Whether a cache utility already exists | Look | Search the repository before adding a dependency |
| How long entries may be stale | Ask | A staleness window is a product decision; do not invent 5 minutes |
| Whether cached data is per-user | Ask | Wrong answer leaks one user's data to another |
| Naming of the new cache key | Assume | Follow the existing key convention; cheap to change |

Why: "how long may it be stale" looks like a technical detail and is not — a wrong answer is visible to users. Inventing `ttl = 300` to keep moving is the failure this classification prevents.

## Scope

**Out of scope, even though it is an improvement:** the task is to fix a date-formatting bug; the surrounding function also has an unrelated N+1 query. Fix the formatting, report the N+1.

**In scope:** the same fix requires a new helper. Wiring that helper into the real caller is part of delivering the fix, not a separate task.

Why: an unrequested refactor shipped alongside a fix makes the change hard to review and hard to revert.

## Completion report

**Unsupported — claims results without evidence:**

> Done! All tests pass and the feature is production-ready.

**Supported — every claim has a command and a result:**

```text
Skills: solid-tdd-craft, tdd-workflow, backend-development (native activation observed)
Criteria: PATCH /users/me rejects names over 80 chars -> test_rejects_display_name_over_80_chars
Verification: pytest tests/api/test_profile.py -> verified (7 passed)
Verification: npm run lint -> not run (no frontend files changed)
Assumptions: display names are not unique, matching current behavior
Blockers: uniqueness decision still open with the product owner
```

Why: a reader can rerun each command and get the same answer. "All tests pass" names no command, so it cannot be checked — and if the suite was already failing before the change, it is also untrue in a way nobody can see.

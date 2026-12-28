---
name: test-strategy
description: Choose test levels, contract and end-to-end coverage, test data, and flake handling across a change or a whole product, above the unit-level red-green-refactor loop.
---

# Test Strategy

Use when deciding what to test at which level, introducing or changing a test suite, adding contract or end-to-end coverage, managing test data, or triaging unreliable tests. Follow `../solid-tdd-craft/SKILL.md` and its Restrictions.

`../tdd-workflow/SKILL.md` governs the per-behavior red-green-refactor loop and remains authoritative for it; this skill decides which levels that loop runs at and what covers the gaps between components.

## Before implementation

- Find the project's existing test levels, frameworks, naming, fixtures, runners, and canonical commands. Reuse them; do not add a parallel framework or runner without approval.
- Identify the acceptance criteria and the real entry points they name, from `../requirements-acceptance/SKILL.md` or the task itself. Strategy follows the criteria, not file layout.
- Find the project's coverage policy, required checks, and any agreed budget for suite runtime. Where a policy is absent, record it as an owner decision rather than setting a target.

## Implementation checks

1. Assign each acceptance criterion to the cheapest level that can actually prove it: unit tests for domain decisions and branching, integration tests for real boundaries the change touches, end-to-end tests for critical changed journeys. Do not duplicate the same assertion at three levels.
2. Keep end-to-end coverage scarce and journey-shaped. Each end-to-end test must justify its runtime and flake risk by covering a journey no cheaper level can.
3. Cover boundaries between components explicitly. Where a producer and consumer are tested separately against each other's doubles, add contract or schema verification so the doubles cannot drift from the real contract; coordinate with `../api-contracts/SKILL.md`.
4. Define test data deliberately: builders or factories over shared mutable fixtures, isolated per-test resources, and synthetic or approved anonymized records only. Never copy production data into tests.
5. Keep the suite deterministic. Control clocks, randomness, ordering, concurrency, and external services through the project's existing seams. Isolate state between tests and clean up what a test creates.
6. Treat an unreliable test as a defect with an owner: quarantine it visibly with a tracked follow-up, or fix the determinism problem. Automatic retries hide the defect and are not a fix.
7. Verify the suite can fail. A new or changed test must be observed failing for the expected reason; a test that cannot distinguish correct from incorrect behavior is not coverage.
8. Use coverage measurements to find untested risk, not as a goal. Exercised lines are not verified behavior, and tests written to raise a number are waste.

## STOP conditions

- STOP if a test is being retried, skipped, or weakened to get a green result.
- STOP if a producer and a consumer are each tested against doubles with nothing verifying the real contract.
- STOP if a fixture implements the behavior under test, or bypasses the boundary the criterion depends on.
- STOP if a coverage number is about to become the goal instead of a diagnostic.
- STOP before adding a test framework, runner, or external service dependency without approval.

## Restrictions

- Do not delete, skip, or weaken a failing test to produce a green result.
- Do not retry a failing test to produce a green result.
- Do not lower a required check or coverage gate to pass.
- Quarantine must be visible, owned, and tracked.
- Do not add a testing framework, runner, or external service dependency without approval.
- Do not use production data, live credentials, or shared mutable environments as test fixtures.
- Do not claim a suite is green when the baseline already failed; report pre-existing failures separately.
- Do not let fixtures or doubles implement the behavior under test or bypass the registration, routing, or boundary the criterion depends on.

## Verification gates

- Run the project's canonical test commands at each affected level and report exact commands and results. Identify levels that could not run and why.
- Confirm each acceptance criterion maps to a check that exercises the real application path, and that mocked evidence is distinguished from real integration evidence.
- Confirm changed boundaries have contract or integration coverage, not only matching doubles on both sides.
- Report flaky, quarantined, and unrunnable tests with owners. Missing required integration or journey evidence remains a blocker even when unit tests pass. Use `../production-readiness/SKILL.md` for the release decision.

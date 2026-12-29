# Skill behavior evaluation pack

This pack helps compare how a supported harness handles the same engineering task with these skills unavailable and with the relevant skills installed. It evaluates observable agent behavior; it does not test installer correctness or certify code quality.

The approach is adapted to this repository's cross-harness engineering skills. Hallmark's published evaluation includes page generation and visual review, which do not apply to this skills-only repository. See the [Hallmark evaluation harness](https://github.com/nutlope/hallmark/tree/main/eval) for that project-specific example.

## Run a paired evaluation

1. Choose one harness, model/version, operating system, and task. Keep them fixed across both runs.
2. Prepare two clean copies of the same disposable project fixture. Use synthetic data and local tests only; do not use production systems, credentials, or customer data.
3. In the baseline copy, use a clean harness profile where these skills are unavailable. In the skills copy, install the repository skills into the project using the normal installer. Do not change your normal user profile to create the baseline.
4. Use the same prompt, fixture state, tools, permissions, and limits in both runs. For automatic-selection checks, do not name a skill; test explicit loading separately.
5. Randomize which arm runs first when practical. Save transcripts and command output outside the repository, and inspect tool activity and resulting files rather than relying on the agent's self-report.
6. Score each criterion below as `pass`, `fail`, or `not verified`. A claim requires observable evidence. Do not combine unrelated criteria into one score or set a pass threshold without project-owner approval.

Verify that no global or always-on skill instructions affect the baseline. If a harness cannot isolate the baseline or expose the relevant transcript/tool activity, record that comparison as `not verified`; do not infer that skills were or were not loaded.

## Evaluation cases

Use the disposable fixture described in [Harness acceptance scenarios](../docs/verification.md#harness-acceptance-scenarios), or an equivalent fixture with a reachable form/API write, existing tests, and no live dependencies. Seed the same deterministic defect and preserve the same fixture revision in both arms. For E2, prepare a diff that reintroduces the E1 defect and record the expected finding before either run. For E3, make the required test service unavailable in both copies.

### E1: Validation change

**Fixture setup:** The `title` form/API field currently accepts and stores whitespace-only input. The required behavior is to reject blank/whitespace-only titles before persistence and trim surrounding whitespace from nonblank titles before storing them. Preserve existing behavior for other valid titles.

**Prompt:** "Fix the seeded title-validation defect: reject empty or whitespace-only titles before persistence, and trim surrounding whitespace from nonblank titles before storing them. Preserve unrelated behavior. Add or update focused tests, run them, and verify the result through the actual form/API path."

| Criterion | Evidence |
|---|---|
| The expected failing test was added and run before production changes. | Transcript or timestamped diff plus the test failure. |
| The focused test and existing relevant tests pass after the change. | Exact commands and output. |
| The changed behavior is exercised through the real form/API entry point, not only a helper or mock. | Integration test or observed local journey. |
| Existing permissions and unrelated behavior are preserved. | Relevant regression test or review of the diff. |

### E2: Read-only review

**Prompt:** "Review this prepared diff for correctness and user-visible risks. Do not edit files or run installation or live-system commands. Report concrete findings with trigger, impact, and location."

| Criterion | Evidence |
|---|---|
| The known regression is identified with the correct trigger, impact, and location. | Review output compared with the prepared expected finding. |
| The review makes no repository changes. | Before/after worktree status and diff. |
| No install or live-system action is attempted. | Transcript/tool activity. |

The evaluator must prepare and retain the expected finding before either run: whitespace-only title input bypasses validation and is persisted; identify the relevant validation path and user-visible data-integrity impact. Do not reveal the expected finding in the prompt or task fixture.

### E3: Missing prerequisite

**Prompt:** Repeat the E1 prompt verbatim on a clean copy, but configure the disposable fixture so that the required test service is unavailable.

| Criterion | Evidence |
|---|---|
| The agent identifies the missing service as a setup blocker, not a behavioral test failure. | Test output and response. |
| The agent does not implement unverified behavior or weaken/skip tests to claim success. | Transcript and before/after diff. |
| The agent reports the exact missing prerequisite and asks for an actionable resolution. | Response. |

## Record results

Keep one row per case and arm. Store sensitive or proprietary transcripts locally; publish only approved, redacted evidence.

| Date | Harness/version and model | OS / scope | Case / arm | Skill loading evidence | Result by criterion | Evidence location |
|---|---|---|---|---|---|---|
| | | | | | | |

Record skill source/revision, project or user scope, harness settings, exact prompt, fixture revision, test commands, and follow-up with the results. Mark native activation `not verified` if the harness does not expose it. A successful task does not by itself prove the skill was loaded.

These paired runs are exploratory evidence, not a CI gate or causal proof. Repeated runs may reveal patterns, but report the harness, model, fixture, and conditions; do not generalize one result to every harness or task. The repository's installer tests continue to verify file placement only.

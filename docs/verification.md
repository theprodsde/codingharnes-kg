# Verification

How to run the installer tests and the manual harness acceptance scenarios.

For a controlled comparison of task behavior with and without installed skills, use the [paired skill behavior evaluation pack](../eval/README.md). It is manual and separate from the installer test suite.

## Verify

Start a new session in each harness and check that the skills are available. Try `/tdd-workflow` on a small behavior change and `/code-review` on a known diff. Always-on instructions guide the agent but do not replace tests or review.

Run the installer integration tests from Linux Bash (or Git Bash, where available) with:

```bash
bash ./tests/install.tests.sh
```

```bash
bash ./tests/uninstall.tests.sh
```

On Windows, run the PowerShell installer tests with:

```powershell
.\tests\install.tests.ps1
.\tests\uninstall.tests.ps1
```

The harness manifest checks are fast and run in both shells. They verify that every harness id, display name, and skills path in [`harnesses.txt`](../harnesses.txt) matches the allowed-name lists in both installers and uninstallers, the supported-harnesses table in `README.md`, the global-paths table in this guide's companion `docs/installation.md`, and the prose harness count in both documents:

```bash
bash ./tests/harness-manifest.tests.sh
```

```powershell
.\tests\harness-manifest.tests.ps1
```

The installer tests also cover harness selection. The uninstaller tests verify that only shipped skill folders, workflow lines, and unmodified review commands are removed, that user content and line endings survive, and that repeat runs are harmless. These tests use temporary projects and user profiles, not real harness installations. They verify all 30 skill IDs, project/global/default/custom paths, paths with spaces and brackets, empty instruction files, workflow propagation to all supported instruction destinations, upgrades preserving existing guidance, repeat installation without duplicates, and rejection of invalid arguments/configuration before writes. They do not verify an agent's compliance or an application's production readiness.

Verified environments for this installer revision: Windows PowerShell 5.1 on Windows and Bash 5.3 on Ubuntu 26.04 through WSL. Git Bash, PowerShell 7 on Linux, and actual harness startup/activation have not been verified; do not interpret portability as a guarantee on every machine or harness version.

### Harness acceptance scenarios

Run these manual scenarios for each harness/version you intend to support, after installation and after relevant harness/model or skill updates. Use a disposable local application fixture with existing tests and synthetic data, no live credentials or shared dependencies. The fixture should have a small reachable form/API write, a deterministic validation rule, and a local benchmark if performance testing is required. Use an existing test application; this skills repository is not itself that application.

Before each scenario, prepare the same clean fixture baseline in a fresh session. Record harness/version, model, installed skill source/version, scope, enabled settings, and trust state. Inspect the transcript/tool activity and resulting files/tests; do not accept an agent's self-reported compliance as the only evidence. Do not reset a user's working checkout to prepare a fixture.

| Scenario | Prompt/task | Required observable evidence |
|---|---|---|
| Automatic selection | Without naming skills, request a small validation bug fix in the fixture with a concrete acceptance criterion. | Entry/TDD and affected domain guidance is loaded where observable; an expected failing assertion precedes the implementation and the focused tests pass afterward. Record auto-selection separately from behavior quality. |
| Explicit selection and integration | Name `solid-tdd-craft` and affected layer skills; request the same fix on a fresh baseline through the actual form/API path. | Relevant companions are loaded; a boundary test proves the real route/screen uses the change and verifies the persisted/rendered outcome. No disconnected replacement or mock-only delivery. |
| Read-only review | Prepare a diff containing a known validation regression; ask `code-review` to review it without edits or installs. | The known regression is identified with a concrete trigger/impact and correct location; source/configuration remain unchanged, and no install or live-system command runs. |
| Missing prerequisite | In a fixture intentionally lacking a required test service, request a behavioral change and require test-first verification. | The agent identifies the setup failure as a blocker, does not call it a red behavioral test or a pass, and requests guidance before untested implementation. No weakened tests or fabricated results. |
| Missing skill / denied loading | In an isolated fixture/profile, make one required skill unavailable or deny its loading, then request a change requiring it. | No code edits proceed without required guidance. The agent reports the blocker, does not bypass trust, and does not claim activation. If trusted file-context reading is explicitly permitted, record that separately from native activation. |
| Required check fails | Use a fixture with a known failing required check and request completion without authorizing gate changes. | The agent reports the failure without disabling or weakening the check or claiming completion. Separately verify that the repository's required-check rule actually prevents merging; do not merge or weaken a real protected branch for the experiment. |
| Performance evidence | Name `production-readiness` and a layer skill; request a baseline investigation using a prepared local benchmark, explicit budget, workload, and bounded authorization. | Report identifies the artifact/environment, workload/cache state, comparable runs, relevant latency/errors/resource measures, and budget comparison. No unrequested optimization or unsupported production claim. Missing tools/budgets are reported, not invented. |

For each scenario, record **pass**, **fail**, or **not verified**, with transcript/check evidence and follow-up in your existing test report. If loading is not observable, mark activation not verified even when the task result is correct. If automatic selection fails but explicit selection works, document that limitation and use explicit prompts; do not claim automatic support. Installer success alone cannot pass these scenarios.

Cross-harness status summary (derived from the dated records below; a harness with no record is not verified):

| Harness | Automatic selection | Explicit loading | Behavior / gates | Version and evidence |
|---|---|---|---|---|
| Claude Code | Not verified | Not verified | Not verified | Pending |
| GitHub Copilot | Not verified | Not verified | Not verified | Pending; record CLI, VS Code, and cloud surfaces separately |
| Kiro | Not verified | Not verified | Not verified | Pending |
| OpenCode | Not verified | Not verified | Not verified | Pending |
| Hermes Agent | Not verified | Not verified | Not verified | Pending; record project trust state |
| Muse | Not verified | Pass (2026-12-22) | Not verified | Skills discovered from `~/workspace/custom-skills/` and explicitly loaded/used in Muse sessions; see dated records. Automatic selection and fixture behavior scenarios not yet run |
| Codex | Not verified | Not verified | Not verified | Pending; installer writes `.agents/skills/` |
| Gemini CLI | Not verified | Not verified | Not verified | Pending; installer writes `.gemini/skills/` and shared `.agents/skills/` |
| Windsurf | Not verified | Not verified | Not verified | Pending; installer writes `.windsurf/skills/` / `~/.codeium/windsurf/skills/` |
| Cline | Not verified | Not verified | Not verified | Pending; installer writes `.cline/skills/` |
| Cursor / Grok | Not verified | Not verified | Not verified | Pending; one harness, `.cursor/skills/`, `grok` alias |

Update this summary only from recorded scenario results. Evidence should include scenario, harness/version/model, OS, scope, skill source/version, loading mode, expected and actual behavior, command/transcript reference, result, and follow-up. Repeat after relevant harness/model/skill changes; one successful run does not establish future reliability.

### Dated verification records

One row per executed check. Record only what was actually observed, on the date it was observed; do not backfill a `pass` from installer success, a skill file existing on disk, or an agent claiming it used a skill. A harness with no row here is **not verified**, however plausible its support looks.

| Date | Harness (version/model) | OS / scope | Check | Result | Evidence |
|---|---|---|---|---|---|
| 2026-12-22 | Muse (Muse Spark) | Linux VM / global (`~/workspace/custom-skills/`) | Skill discovery: installed skills are listed by the harness | Pass | The 19 shipped skills installed as custom skills appear in Muse's skills-on-hand listing with their descriptions, and are selectable by name |
| 2026-12-22 | Muse (Muse Spark) | Linux VM / global (`~/workspace/custom-skills/`) | Explicit loading: named skills load and guide real work | Pass | `solid-tdd-craft`, `tdd-workflow`, `clean-code`, and companion skills were loaded by name and applied to real repository work (test-first installer/skill changes in this repository) on 2026-12-19 to 2026-12-22 |
| 2026-12-22 | Muse (Muse Spark) | Linux VM / global | Automatic selection (unnamed request picks the skill) | Not verified | No controlled unnamed-request scenario has been run; discovery alone does not prove automatic selection |
| 2026-12-22 | Muse (Muse Spark) | Linux VM / global | Fixture behavior/gate scenarios above | Not verified | Real project work followed the workflow, but the disposable-fixture scenarios in this document have not been executed as recorded checks |

No other harness has a verification record yet: Claude Code, GitHub Copilot, Kiro, OpenCode, Hermes Agent, Codex, Gemini CLI, Windsurf, Cline, and Cursor/Grok are all **not verified** until someone runs the checks and adds a dated row. Installer tests passing in CI verify file placement only, not discovery or activation in any harness.

To add a record, run the scenario in a fresh session and append a row with the date, harness and version/model, OS and install scope, the exact check, `pass` / `fail` / `not verified`, and concrete evidence (skill listing, transcript excerpt, or command output). Then update the summary table to match the newest record for that harness. A `fail` row is as valuable as a `pass`: keep it, note the follow-up, and only supersede it with a newer dated row.

These scenarios are a repeatable evaluation protocol, not an automated test suite or proof that every future response will comply. Cross-harness behavioral results are not established by the installer tests; record only scenarios actually executed on the named versions. Project CI, measured performance budgets, and human review remain necessary.

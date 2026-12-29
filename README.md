# SOLID · TDD · Clean Code Craft

[![Validate skills](https://github.com/theprodsde/codingharnes-kg/actions/workflows/validate.yml/badge.svg)](https://github.com/theprodsde/codingharnes-kg/actions/workflows/validate.yml)
[![Latest release](https://img.shields.io/github/v/release/theprodsde/codingharnes-kg)](https://github.com/theprodsde/codingharnes-kg/releases/latest)
[![good first issues](https://img.shields.io/github/issues/theprodsde/codingharnes-kg/good%20first%20issue)](https://github.com/theprodsde/codingharnes-kg/labels/good%20first%20issue)
[![License: Apache 2.0](https://img.shields.io/badge/License-Apache%202.0-blue.svg)](LICENSE)

Portable Agent Skills for test-first engineering, architecture, frontend and backend development, code review, deployment, and production readiness. Install them per project or across your user profile for Claude Code, GitHub Copilot, Kiro, OpenCode, Hermes Agent, Muse, Codex, Gemini CLI, Windsurf, Cline, and Cursor/Grok.

## Quick start

Clone this repository, then run an installer from its root. Keep the installer beside the skills/ and commands/ directories.

On Windows use the PowerShell installer. **Git Bash works but is not in the verified test matrix** — if you use it, pass POSIX paths such as `/c/Users/name/project`, and for Windows-native harnesses prefer PowerShell. Under WSL, a global install targets the Linux home, not your Windows harness profiles. See [Installer prerequisites](docs/installation.md#installer-prerequisites).

**Install into a project** (skills, always-on instructions, and review commands):

```powershell
.\skill-install.ps1 -Target "C:\work\my-project"
```

```bash
bash ./skill-install.sh --project /path/to/my-project
```

**Install for your user account** (all supported harnesses at once):

```powershell
.\skill-install.ps1 -Scope Global
```

```bash
bash ./skill-install.sh --global
```

Prefer a download? Get the `.zip` or `.tar.gz` from the [latest release](https://github.com/theprodsde/codingharnes-kg/releases/latest), extract it, and run the same commands from the extracted folder.

Then start a new session in your harness. Matching skill and review-command files are overwritten, so review existing files first. See [Installation](docs/installation.md) for prerequisites, paths, and overrides.

**Installed copies are snapshots and do not synchronize** — rerun the installer after pulling this repository or changing a skill. See [Keeping installed copies up to date](docs/installation.md#keeping-installed-copies-up-to-date).

Check it worked: [Confirm the install worked](docs/installation.md#confirm-the-install-worked). Skills not showing up? See [Troubleshooting](docs/usage.md#troubleshooting).

**Choose harnesses.** By default the installers cover all eleven harnesses. To limit a run, name them with --harness (Bash, comma-separated or repeated) or -Harness (PowerShell): `claude`, `copilot`, `kiro`, `opencode`, `hermes`, `muse`, `codex`, `gemini`, `windsurf`, `cline`, `cursor` (`grok` is an alias for `cursor`).

```powershell
.\skill-install.ps1 -Target . -Harness kiro, claude
```

**Uninstall.** `skill-uninstall.ps1` and `skill-uninstall.sh` take the same scope, target, and harness options and remove what the installers added. See [Installation](docs/installation.md#uninstall).

```powershell
.\skill-uninstall.ps1 -Target "C:\work\my-project"
.\skill-uninstall.ps1 -Scope Global -Harness kiro
```

## Supported harnesses

| Harness | Project skills | User-level skills |
|---|---|---|
| Claude Code | .claude/skills/ | ~/.claude/skills/ |
| GitHub Copilot | .github/skills/ | ~/.copilot/skills/ |
| Kiro | .kiro/skills/ | ~/.kiro/skills/ |
| OpenCode | .opencode/skills/ | ~/.config/opencode/skills/ |
| Hermes Agent | .hermes/skills/ (requires hermes skills trust) | ~/.hermes/skills/ |
| Muse | .muse/skills/ | ~/workspace/custom-skills/ |
| Codex | .agents/skills/ | ~/.agents/skills/ |
| Gemini CLI | .gemini/skills/ and .agents/skills/ | ~/.gemini/skills/ and ~/.agents/skills/ |
| Windsurf | .windsurf/skills/ | ~/.codeium/windsurf/skills/ |
| Cline | .cline/skills/ | ~/.cline/skills/ |
| Cursor / Grok | .cursor/skills/ | ~/.cursor/skills/ |

**"Supported" means the installers write that harness's files, and the installer tests prove they land in the right place. It does not mean skill discovery or activation has been confirmed in that tool.** Only Muse has a verification record so far (discovery and explicit loading, 2026-12-22); every other harness in this table is explicitly **not verified**, however plausible its support looks. See [Verification](docs/verification.md#dated-verification-records) for the dated records, and please add one for your harness — a `fail` row is as useful as a `pass`.

Want to help verify a harness? [Choose an open verification task](https://github.com/theprodsde/codingharnes-kg/labels/verification) for your tool.

Harness names and paths in this table are checked against [harnesses.txt](harnesses.txt) by `tests/harness-manifest.tests.*`, which is the single source of truth for them.

## How the skills connect

You invoke one skill: **`solid-tdd-craft`**. It is the entry point, and its [routing table](skills/solid-tdd-craft/SKILL.md) selects the companions for the work in front of you. The rest are loaded on demand — never all at once, and never by file extension alone.

Three groups:

- **Always in play.** `solid-tdd-craft` for the shared rules and Restrictions, plus `tdd-workflow`, `solid-design`, and `clean-code` for any behavioral code change.
- **Reasoning support, used at any phase.** `problem-decomposition` (what to do first), `codebase-investigation` (verify before you call it), `handling-uncertainty` (look it up, ask, or assume), and `debugging-diagnosis` (find the cause before fixing).
- **Routed by layer.** `frontend-development`, `backend-development`, `database-production` — select every layer the change actually touches, not just the one you are editing.
- **Routed by risk.** The specialized gates (`api-contracts`, `authentication-authorization`, `dependency-supply-chain`, `configuration-secrets`, `observability-recovery`, `data-privacy-retention`, `infrastructure-as-code`) load only when their area changes, and each defines its own Restrictions and evidence gates.

Across a product's lifecycle, the skills hand off in this order:

| Phase | Skills | Hands off with |
|---|---|---|
| **Define** | `requirements-acceptance` | Observable criteria, non-goals, open owner decisions |
| **Design** | `architecture-decisions`, `monolithic-architecture` or `microservices-architecture`, `solid-design` | A recorded decision and its boundaries |
| **Build** | `tdd-workflow`, `clean-code` + the affected layer skills | A test-first change on a real application path |
| **Verify** | `test-strategy`, `code-review`, `security-review` | Exact commands, results, and residual risk |
| **Ship** | `ci-cd-pipeline` → `release-versioning` → `production-readiness` → `deployment` | An identified artifact, its version, and a rollout with stop criteria |
| **Operate** | `observability-recovery` | Signals, alert ownership, runbooks, recovery evidence |
| **Evolve** | `api-contracts`, `dependency-supply-chain`, `data-privacy-retention` | Compatibility windows and migration evidence |

`requirements-acceptance` produces the acceptance contract that `tdd-workflow` turns into failing tests; `test-strategy` decides which levels that loop runs at without replacing it. On the ship path, `ci-cd-pipeline` produces and gates the artifact, `release-versioning` names it, `production-readiness` decides whether it is allowed to go, and `deployment` rolls it out. No skill grants permission to commit, publish, deploy, or touch production data — see the note at the end of this file.

## Skills
| Skill | What it covers / when to use it |
|---|---|
| `solid-tdd-craft` | Entry point; shared engineering rules and links to focused skills. |
| `requirements-acceptance` | Turn a request into observable acceptance criteria, non-goals, and the checks that prove them. |
| `problem-decomposition` | Break a request into verifiable increments and choose which one to do first. |
| `codebase-investigation` | Ground a change in the real code; verify an API exists before calling it. |
| `handling-uncertainty` | Decide whether to look it up, ask the owner, or proceed on a stated assumption. |
| `debugging-diagnosis` | Reproduce and localize a defect, and confirm the cause before fixing it. |
| `tdd-workflow` | Turn requirements into acceptance tests; use red-green-refactor and verify results. |
| `test-strategy` | Choose test levels, contract and journey coverage, test data, and flake handling above the unit loop. |
| `solid-design` | Design responsibilities, dependencies, interfaces, and SOLID boundaries. |
| `clean-code` | Improve names, reduce complexity, and keep changes maintainable. |
| `code-review` | Read-only review for correctness, regressions, tests, and maintainability. |
| `security-review` | Read-only security assessment of trust boundaries, data handling, and exposed operations. |
| `production-readiness` | Assess compatibility, production impact, release gates, operations, and recovery. |
| `ci-cd-pipeline` | Design build stages, reproducible artifacts, required checks, and artifact promotion. |
| `deployment` | Plan safe rollouts, runtime configuration, health checks, monitoring, and rollback/recovery. |
| `release-versioning` | Choose versions, write release notes, run deprecation timelines, and retire feature flags. |
| `infrastructure-as-code` | Change infrastructure definitions, environments, and provisioning with plan review and drift control. |
| `architecture-decisions` | Record a costly-to-reverse decision's drivers, alternatives, consequences, and revisit criteria. |
| `microservices-architecture` | Assess service boundaries, contracts, data ownership, resilience, and distributed-systems tradeoffs. |
| `monolithic-architecture` | Design modular monoliths and decide when evidence justifies service extraction. |
| `frontend-development` | Build UI with accessibility, responsive behavior, safe client-side patterns, performance, and tests. |
| `backend-development` | Build APIs, server logic, workers, and integrations with explicit contracts, authorization, concurrency safety, reliability, and tests. |
| `database-production` | Develop and change production databases: schemas, queries, migrations, backups, security, and operations. |
| `api-contracts` | Preserve API/event compatibility, validate transport contracts, and verify affected consumers. |
| `authentication-authorization` | Enforce identity, session, object/tenant permissions, and verified allow/deny behavior. |
| `dependency-supply-chain` | Control packages, lockfiles, build sources, permissions, advisories, and license/provenance gates. |
| `configuration-secrets` | Validate configuration, prevent secret exposure, and plan safe rotation and mixed-version rollout. |
| `observability-recovery` | Verify telemetry, alert ownership, health signals, runbooks, and operational recovery evidence. |
| `data-privacy-retention` | Minimize sensitive data and verify approved access, sharing, retention, deletion, and restore reconciliation. |
| `commit-messages` | Write clear Git commit messages; use when committing, squashing, or reviewing history. |

Every source skill lives at `skills/<skill-id>/SKILL.md`, and its folder name matches the `name` field in its frontmatter. The installers copy only this canonical tree. `.versions/` contains historical snapshots and is not installed.

## Documentation

- [Installation](docs/installation.md): prerequisites, project and global install, path overrides, GitHub-hosted Copilot agents.
- [Using the skills](docs/usage.md): invoking skills in each harness and prompt templates.
- [Quality controls and production workflow](docs/quality-controls.md): acceptance criteria, external enforcement, release workflow.
- [Verification](docs/verification.md): installer tests and manual harness acceptance scenarios.
- [Skill behavior evaluation](eval/README.md): paired skills-off/skills-on tasks and evidence-based scoring.
- [Creating a skill](docs/creating-skills.md): write your own skill and test it in your harness.
- [Adding a harness](docs/adding-a-harness.md): add installer support for another agent tool.
- [Changelog](CHANGELOG.md): what changed in each release.
- [Required engineering workflow](skills/solid-tdd-craft/references/WORKFLOW.md): the shared rules installed into always-on instruction files.

## Open question: does this actually work?

Two claims in this repository are **unverified**, and we cannot test either from inside it:

1. **These skills improve the quality of agent-written code.** The CI here proves the installers copy files correctly. It proves nothing about whether the guidance changes what an agent produces.
2. **The procedures, stop conditions, and worked examples help smaller models decide better.** This is the reasoning behind `Procedure` blocks, `STOP conditions`, one-rule-per-bullet restrictions, and [references/EXAMPLES.md](skills/solid-tdd-craft/references/EXAMPLES.md) — but it is a hypothesis, not a measurement. There is no automated evaluation harness in this repository; the manual paired pack is a protocol, not measured results.

The repository now includes a [manual paired evaluation pack](eval/README.md), but no controlled cross-harness results have been recorded from it yet. If you use these skills on real work, please tell us what happened — **including when they made no difference or got in the way.** A negative result is more useful than silence, and changes what we remove.

- Open a [field report](https://github.com/theprodsde/codingharnes-kg/issues/new?template=field_report.yml) for one task.
- Use [Discussions](https://github.com/theprodsde/codingharnes-kg/discussions) for broader experience, comparisons, and which skills never get selected.

The most useful evidence is a comparison: the same task run with and without the skills, a rule the agent visibly followed or ignored, a stop condition that fired correctly, or an invented API that `codebase-investigation` did or did not prevent. Please do not include proprietary code, secrets, or customer data.

## Contributing and security

See [CONTRIBUTING.md](CONTRIBUTING.md) for how to change a skill and run the tests. Report vulnerabilities as described in [SECURITY.md](SECURITY.md).

## License

[Apache License 2.0](LICENSE). You may use, modify, redistribute, and relicense your own modifications, including commercially, provided you keep the license and attribution notices and state significant changes — see [NOTICE](NOTICE). The licence includes an express patent grant and is compatible with relicensing under later terms if this project changes direction.

Installing these skills copies `SKILL.md` files into your project or profile. Those copies carry this licence; keeping `LICENSE` and `NOTICE` alongside a redistributed copy satisfies the attribution requirement. The installers do not add a licence header to each skill file.

These skills are engineering guidance. They do not enforce behavior, grant permissions, or guarantee production quality. Keep your own CI and human review in place.
# Changelog

All notable changes to this project are documented here. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and versions follow [Semantic Versioning](https://semver.org/).

## [Unreleased]

### Added

- An opt-in, manual paired evaluation pack in `eval/` with repeatable validation-change, read-only review, and missing-prerequisite cases. It records observable evidence across skills-off and skills-on runs without adding API clients, dependencies, CI gates, or unsupported quality thresholds.
- A 1280x640 social-preview image asset and a README link to open per-harness verification tasks.
- `LICENSE` (Apache License 2.0) and `NOTICE`. The project had no licence at all, which left it under default copyright and legally unusable by anyone wanting to copy the skills into their own repository — the project's entire purpose. Apache-2.0 adds an express patent grant and permits relicensing of downstream modifications. Release archives now always include both files, as redistribution requires.
- A licence section and badge in the README covering what installing a copy means, and an inbound-equals-outbound licensing statement in CONTRIBUTING.
- Setup guide sections closing the five remaining gaps: "Confirm the install worked" (a three-step check with a per-harness discovery/loading table, and an explicit statement of what passing it does and does not establish), "Harness versions" (no minimum version is recorded for any harness; how to establish and contribute one), "Project and user-level scope together" (the two scopes are independent, and which one wins is harness-specific and unverified here), and "Keeping installed copies up to date" (installed copies are snapshots that never synchronize, with a count comparison to detect a stale one).
- A Git Bash and WSL caveat in the README quick start: Git Bash works but is outside the verified test matrix, and a WSL global install targets the Linux home rather than Windows harness profiles.
- Two troubleshooting rows for unsupported harness versions and stale installs, and a bug report that now asks how far the confirm steps got and which scopes are installed, so reports arrive diagnosable.
- `harnesses.txt`, a single source of truth for harness ids, display names, and skills paths, with `tests/harness-manifest.tests.sh` and `tests/harness-manifest.tests.ps1` checking it against the allowed-name lists in both installers and uninstallers, the README table, the global-paths table in `docs/installation.md`, and the prose harness count in both. Both checks run in CI ahead of the installer suites. Harness facts were previously repeated in nine places with nothing keeping them in step, which is how one mislabel survived in eight files.
- A caveat on the README's supported-harnesses table: "supported" means the installers place files correctly, not that discovery or activation has been confirmed. Only Muse has a verification record; every other harness is explicitly not verified.
- An explicit acceptance loop in the entry skill: criteria are tracked as `unverified`, `verified`, or `blocked`, the loop exits only when none remain `unverified`, and the completion template carries one line per criterion. This connects `requirements-acceptance` to the completion report, which previously had no mechanism between them.
- `skills/solid-tdd-craft/references/POLICY.md` for delivery rules, nuanced routing, and reporting rules, loaded only when needed. The entry skill's duplicated companion list and trigger index were merged into one routing table, cutting the always-loaded file from ~4,000 to ~2,700 tokens and a typical change from ~7,400 to ~6,100.
- Four reasoning skills aimed at helping smaller models decide better: `problem-decomposition` (which increment first), `codebase-investigation` (verify an API exists before calling it), `handling-uncertainty` (look it up, ask the owner, or state the assumption), and `debugging-diagnosis` (confirm the cause before fixing) — 30 skills total.
- Format changes for weaker models across all skills: `STOP conditions` sections naming the blockers, compound restriction bullets split to one rule each, `Procedure` blocks for the entry skill and the three skills that lacked ordered steps, a keyword trigger index and a minimum-load rule in the entry skill, a copy-paste completion-report template, and worked examples in `skills/solid-tdd-craft/references/EXAMPLES.md`.
- A field-report issue template, a discussion category template, and a README section stating plainly that the code-quality and small-model claims are unverified, with an invitation to report negative results.
- Six lifecycle skills closing the gaps before design and after merge: `requirements-acceptance` (observable criteria before design), `architecture-decisions` (decision records with drivers, alternatives, consequences, revisit criteria), `test-strategy` (test levels, contract/journey coverage, test data, flake handling), `ci-cd-pipeline` (build stages, reproducible artifacts, required checks, promotion), `infrastructure-as-code` (plan review, state, environment parity, drift), and `release-versioning` (versions, release notes, deprecation timelines, feature-flag lifecycle) — 26 skills total.
- A "How the skills connect" section in the README: the entry-point rule, the always-on/by-layer/by-risk grouping, and a Define → Design → Build → Verify → Ship → Operate → Evolve handoff table.
- Dated verification records in `docs/verification.md`, seeded with the only verified harness so far (Muse discovery and explicit loading, 2026-12-22); every other harness remains explicitly not verified.
- Installer/uninstaller support for Codex (`.agents/skills/`), Gemini CLI (`.gemini/skills/` + shared `.agents/skills/`, `GEMINI.md`), Windsurf (`.windsurf/skills/`, global `~/.codeium/windsurf/skills/`), Cline (`.cline/skills/`), and Cursor/Grok (one harness, `.cursor/skills/`, `grok` alias). Shared `.agents/skills/` owner markers keep uninstalling one of Codex/Gemini from deleting skills the other still uses.
- `commit-messages` skill: imperative subjects under 72 characters, why-focused bodies, project-convention and breaking-change guidance.
- Muse as a supported harness (`muse`): project skills in `.muse/skills/` with the workflow in `AGENTS.md`; global skills in `${MUSE_WORKSPACE:-~/workspace}/custom-skills/` with the workflow in `~/AGENTS.md`.

### Fixed

- Harness setup guide: Codex was labelled "Muse" in the global-paths table, the per-harness file list, and the official-guides links in `docs/installation.md`; in the cross-harness status table in `docs/verification.md`; and in that file's "no other harness has a record" sentence, which wrongly implied Muse had no record while four Muse rows sat directly above it. The same mislabel was fixed in `README.md`, `CHANGELOG.md`, `docs/usage.md`, and `docs/creating-skills.md`.
- A literal backspace byte broke the uninstaller-test code fence in `docs/verification.md`, and four Quick start code fences in `README.md` used single backticks.

## [0.1.1] - 2026-11-23

### Added

- `skill-uninstall.ps1` and `skill-uninstall.sh`: remove the skills, workflow instructions, and review commands the installers add, for project or global scope.
- `--harness` (Bash) and `-Harness` (PowerShell) on the installers and uninstallers to act on selected harnesses (`claude`, `copilot`, `kiro`, `opencode`, `hermes`). Without it, all harnesses are used as before.
- Uninstaller tests for both shells, run in CI and the release workflow.

## [0.1.0] - 2026-11-23

First public release.

### Added

- 19 Agent Skills under `skills/`, with `solid-tdd-craft` as the entry point and a shared required engineering workflow.
- Installers for Windows PowerShell (`skill-install.ps1`) and Bash (`skill-install.sh`), with project and global scope, for Claude Code, GitHub Copilot, Kiro, OpenCode, and Hermes Agent.
- Review commands for Claude Code, GitHub Copilot, Kiro, and OpenCode.
- Installer integration tests and a GitHub Actions workflow running them on Windows and Linux.
- Release workflow that packages the skills and installers as `.zip` and `.tar.gz` archives.
- Documentation: installation, usage, quality controls, verification, creating a skill, and adding a harness.
- Contributing guide, security policy, code of conduct, and issue and pull request templates.

[Unreleased]: https://github.com/theprodsde/codingharnes-kg/compare/v0.1.1...HEAD
[0.1.1]: https://github.com/theprodsde/codingharnes-kg/compare/v0.1.0...v0.1.1
[0.1.0]: https://github.com/theprodsde/codingharnes-kg/releases/tag/v0.1.0

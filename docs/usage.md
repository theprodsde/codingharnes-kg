# Using the skills

How to invoke skills in each harness and write prompts that give useful results.

## Use the skills in each harness

Skills are discovered from their descriptions and may activate automatically. To choose one explicitly, use the harness's skill picker/slash command when available, or name the skill in your request. Start a new chat after a global install if the harness does not discover the new skills.

**Automatic selection is possible, not guaranteed.** The harness must support skills, discover the installed directory, enable the feature, and satisfy its trust/permission requirements. Normally descriptions help the agent select a skill and its full instructions are loaded when needed; installation does not mean every skill is loaded on every prompt. The installed always-on guidance directs code changes to `solid-tdd-craft` on surfaces that load that instruction file; it does not override host rules or prove compliance.

**For predictable use, name the entry skill and the task.** Ask it to select only relevant companions; there is no need to list all 30. For high-risk work, name the affected domain skills too. Natural-language skill names are more portable than slash syntax, which depends on the harness/version. Neither naming a skill nor an agent saying it used one proves activation: check the harness's skill/tool activity when available and the resulting verification evidence.

| Harness | How to use a skill |
|---|---|
| Claude Code | Type `/` plus the skill ID, for example `/tdd-workflow`, or ask Claude to use that skill. Skills may also activate automatically when relevant. |
| GitHub Copilot | In Copilot Chat, ask `Use the frontend-development skill ...` or use the skill picker if available. In Copilot CLI, use `/skills list` to check discovery and `/skills info SKILL-ID` for details when supported by the installed version. |
| Kiro | Type `/` and select a skill, such as `/database-production`; Kiro can also activate skills automatically from the request. |
| OpenCode | Skills are advertised to the agent and loaded when relevant. Ask directly, for example: `Use the deployment skill to review this rollout plan.` |
| Hermes Agent | Ask Hermes to use a named skill, for example: `Use database-production to review this migration.` Project skills require the [trust step](installation.md#install-for-a-project). |
| Codex | Skills are discovered from `.agents/skills/` (project) or `~/.agents/skills/` (global); name one explicitly, for example: `Use the tdd-workflow skill ...`. Project `AGENTS.md` carries the always-on workflow. |
| Gemini CLI | Skills are discovered from `.gemini/skills/` and the shared `.agents/skills/` (project), or `~/.gemini/skills/` and `~/.agents/skills/` (global); `GEMINI.md` carries the always-on workflow. Name a skill explicitly to force selection. |
| Windsurf | Skills are discovered from `.windsurf/skills/` (project) or `~/.codeium/windsurf/skills/` (global); name a skill explicitly, for example: `Use the code-review skill ...`. |
| Cline | Skills are discovered from `.cline/skills/` (project) or `~/.cline/skills/` (global); name a skill explicitly to force selection. |
| Cursor / Grok | Skills are discovered from `.cursor/skills/` (project) or `~/.cursor/skills/` (global) for both Cursor and Grok; project `AGENTS.md` carries the always-on workflow. Name a skill explicitly to force selection. |
| Muse | Skills are discovered from `~/workspace/custom-skills/` and may activate when relevant; name one explicitly, for example: `Use the clean-code skill to review this module.` `~/AGENTS.md` and project `AGENTS.md` are always-on instructions. There is no separate commands directory; ask for a review by naming `code-review`. |

Example request that works across harnesses:

```text
Use the database-production skill to review this migration for compatibility,
locking, query impact, and recovery. Do not run production commands.
```

### Prompting for useful results

Include the desired behavior, scope, acceptance criteria, constraints, and known verification commands or their documentation location. Specify **implement**, **investigate**, or **review only**. Replace bracketed placeholders below; do not leave the agent to invent product policy or performance targets.

**Feature or bug fix:**

```text
Use solid-tdd-craft and select the relevant companion skills.
Implement [behavior] in [existing screen/API/job].
Acceptance criteria: [observable success, boundary, and failure outcomes].
Preserve [existing contracts/permissions]; reuse the project's patterns.
Find the canonical checks in [project documentation/CI]. Use test-first
changes and verify the real application path, not just an isolated helper.
Report skills used, changed behavior, exact checks/results, and blockers.
Do not deploy or access production data.
```

For full-stack work, explicitly add `frontend-development`, `backend-development`, and `database-production` when all three layers are affected. Add specialized skills only for affected contracts, access, configuration, dependencies, telemetry, or data lifecycle.

**Performance investigation before optimization:**

```text
Use solid-tdd-craft, production-readiness, and the relevant layer skills.
Investigate [slow journey/query/operation]. Do not change code yet.
The approved budget and workload are [criteria or documentation location].
Use existing profiling/benchmark tools. Establish a comparable baseline,
identify the bottleneck, and propose the smallest evidence-backed change.
Load testing is permitted only against [isolated target] within [rate,
concurrency, duration, and stop limits]; if unspecified, do not run load tests.
Report measurements, limitations, and any missing acceptance decisions.
```

**Read-only review:**

```text
Use code-review and relevant domain companions. Review [diff/base/scope]
against [intended behavior]. Do not edit files or install dependencies.
Report verified issues with locations and impact; list evidence gaps
separately. No findings does not mean production approval.
```

## Troubleshooting

Work through [Confirm the install worked](installation.md#confirm-the-install-worked) first: it separates "files were written" from "the harness found them", which determines which row below applies.

| Problem | Check / fix |
|---|---|
| Not sure the harness supports skills at all | Skill support is version-dependent and no minimum version is recorded here. Establish your harness version and whether it supports `SKILL.md` folders from the harness's own documentation before troubleshooting further. See [Harness versions](installation.md#harness-versions). |
| A skill is missing that other skills reference | The install predates it. Installed copies are snapshots and do not synchronize; rerun the installer, then start a new session. Compare `ls <skills dir> \| wc -l` with `ls ./skills \| wc -l`. See [Keeping installed copies up to date](installation.md#keeping-installed-copies-up-to-date). |
| Skill not listed after installing | Start a new session/chat — harnesses may not discover newly installed skills in a running session. Then check the harness's discovery listing/settings and that the files landed in the effective project or profile path for that harness (see the paths in [Installation](installation.md#install-on-this-machine) and the README's supported-harnesses table). Keep the full folder structure (`<skill-id>/SKILL.md`); a lone `SKILL.md` without its folder is not discovered. If you installed globally with a profile override (`KIRO_HOME`, `HERMES_HOME`, `XDG_CONFIG_HOME`, `MUSE_WORKSPACE`), start the harness with the same environment. See [Installer prerequisites](installation.md#installer-prerequisites). |
| Installer ran but nothing was copied where you expected | Keep the installer beside the complete `skills/` and `commands/` directories — it resolves sources relative to itself, so download/extract the complete repository, not just the installer. With no target, project mode installs into the current working directory, not the installer's directory. On Linux use `bash skill-install.sh`, not `sh`. In WSL, a global install targets the Linux user's home, not Windows harness profiles — use PowerShell for Windows-native harnesses. See [Installer prerequisites](installation.md#installer-prerequisites) and [Install for a project](installation.md#install-for-a-project). |
| Old version still loading | Check for stale or duplicate project/user installations and the harness's precedence rules; do not assume they merge, and note that which scope wins is not verified here — see [Project and user-level scope together](installation.md#project-and-user-level-scope-together). Reinstall only the intended scope (matching skill files are overwritten; unrelated files and previously customized instruction text are not removed, so review conflicting older guidance yourself), then start a new session. To remove an installation cleanly first, see [Uninstall](installation.md#uninstall). |
| Hermes ignores project skills | Project skills in `.hermes/skills/` are not loaded until trusted. Review the files, then from the project root run `hermes skills trust`. This step is intentionally not automated. See [Install for a project](installation.md#install-for-a-project). |
| PowerShell blocks the installer script | A device policy may block unsigned PowerShell scripts. Use the Bash installer from Git Bash if available, or follow your administrator's approved script-signing policy; do not change the machine's execution policy just to run the installer. See [GitHub Copilot and GitHub-hosted agents](installation.md#github-copilot-and-github-hosted-agents). |
| Skills missing for GitHub-hosted Copilot agents | A local home-directory install is not available to GitHub-hosted cloud agents. Run the project installer from the repository root and commit `.github/skills/` and `.github/copilot-instructions.md`. See [GitHub Copilot and GitHub-hosted agents](installation.md#github-copilot-and-github-hosted-agents). |
| Muse does not see project skills | Muse discovers user-level skills from `~/workspace/custom-skills/` (or `$MUSE_WORKSPACE/custom-skills`). A project install copies skills to `.muse/skills/`, a project-local copy Muse can be pointed at or synced into its user-level custom skills; it is not discovered automatically from there. See [Install for a project](installation.md#install-for-a-project). |

If discovery is still unavailable after these checks, report that limitation; reading a trusted skill file as context is not proof of native skill activation. Do not bypass host trust or permission controls.

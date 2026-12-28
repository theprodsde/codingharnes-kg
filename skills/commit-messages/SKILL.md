---
name: commit-messages
description: Write clear Git commit messages. Use when committing changes, drafting a commit subject/body, squashing, or reviewing commit history.
---

# Commit Messages

Follow `../solid-tdd-craft/SKILL.md` and its Restrictions. This skill covers message wording only; it does not authorize committing, pushing, or rewriting history.

## Procedure

1. Read the staged diff. The message describes what is actually staged, not what you intended to do.
2. Check whether the diff is one logical change. If it is not, split it before writing a message.
3. Read the recent history for the project's convention: prefixes, ticket references, trailers.
4. Write the imperative subject, under 72 characters, no trailing period.
5. Add a body when the reason, migration impact, or a rejected alternative is not obvious.
6. Check for secrets, personal data, and internal URLs before the message is committed.

## Rules

- One logical change per commit. If the subject needs "and" to cover unrelated work, split the commit instead of widening the message.
- Start the subject with an imperative verb ("Add", "Fix", "Remove"), keep it under 72 characters, and do not end it with a period.
- Say what changed and, where it is not obvious, why. The diff already shows how; the message records intent, context, and trade-offs.
- Follow the project's existing convention first (for example Conventional Commits `feat:`/`fix:` prefixes, ticket references, or trailers) when the recent history uses one consistently; do not invent a new format.
- Add a body, separated by a blank line, when the reason, migration impact, or a rejected alternative is not obvious from the subject. Wrap body lines at about 72 characters.
- Call out breaking changes, data migrations, and required follow-up actions explicitly in the body or a `BREAKING CHANGE:` trailer, matching project convention.
- Reference issues or pull requests the way the project does (for example `Fixes #123`) only when the change actually resolves them.
- Never put secrets, credentials, personal data, or internal URLs in a commit message; history is hard to scrub.
- Avoid vague subjects ("update", "fix stuff", "WIP") in commits meant to land; squash or reword them before merging.

## Examples

```text
Fix retry storm when the queue is empty

The poller retried immediately on an empty response, saturating
the API. Back off exponentially and cap at 30 seconds.

Fixes #123
```

```text
Add commit-messages skill

Installers copy the whole canonical tree, so the new skill reaches
every supported harness; test skill lists updated to match.
```

## STOP conditions

- STOP if the subject needs "and" to describe the change. Split the commit.
- STOP if the message mentions work that is not in the staged diff.
- STOP if a secret, credential, personal datum, or internal URL would enter the message.
- STOP before committing, pushing, or rewriting history unless the user asked for it. This skill covers wording only.
- STOP before referencing an issue as fixed when the change does not resolve it.

## Verification

- Run `git log -1 --format=%B` (or inspect the draft before committing) and check the subject against the rules above: imperative, under 72 characters, one logical change.
- Run `git show --stat HEAD` and confirm the message matches the files actually changed; reword if the scope drifted.
- Confirm no secret or personal data appears in the message before pushing.

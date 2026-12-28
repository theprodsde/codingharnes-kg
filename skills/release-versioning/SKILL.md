---
name: release-versioning
description: Version, document, and sequence releases, including compatibility windows, release notes, deprecation timelines, and feature-flag lifecycle and cleanup.
---

# Release and Versioning

Use when cutting a release, choosing a version number, publishing release notes, deprecating behavior, or introducing and retiring a feature flag. Follow `../solid-tdd-craft/SKILL.md` and its Restrictions.

Use `../api-contracts/SKILL.md` for the compatibility of a specific interface, `../ci-cd-pipeline/SKILL.md` for how the artifact is built and gated, `../deployment/SKILL.md` for the rollout itself, and `../commit-messages/SKILL.md` for the history the notes are derived from. A version decision does not authorize publishing.

## Before implementation

- Find the project's versioning scheme, release cadence, changelog format, supported-version policy, and distribution channels. Follow them; do not introduce a second scheme or changelog.
- Identify what consumers depend on this artifact and which versions remain supported. For libraries and public APIs, the consumers decide what counts as breaking, not the author.
- Determine whether the change is additive, behavior-preserving, or breaking, using observable behavior rather than the size of the diff.

## Implementation checks

1. Choose the version from the change's compatibility impact under the project's scheme. A breaking change needs a breaking version, an approved migration path, and an overlap window; a version bump alone does not make a change safe.
2. Derive release notes from what actually changed for a reader: new behavior, fixed behavior, breaking changes with migration steps, deprecations with dates, and known limitations. Write them for the consumer, not as a commit dump.
3. Keep the version, changelog, tag, published artifact, and any embedded build identity consistent. The version a running system reports must match the artifact it was built from.
4. Sequence a release against its dependencies: schema, configuration, infrastructure, and consumer updates. State which versions are allowed to run concurrently and what must be deployed first.
5. Run deprecations as a process with an announced timeline: continued support during the overlap, warnings on the deprecated path, usage monitoring to confirm consumers migrated, and removal only after the window closes with evidence.
6. Give every feature flag an owner, a default, and a removal condition when it is introduced. Verify both states behave correctly, and keep the number of interacting flags small.
7. Retire flags after rollout completes: remove the dead branch, its tests, and its configuration. A permanent flag is an operational setting and belongs in `../configuration-secrets/SKILL.md`, not in the release's temporary flags.
8. Record what the release contains and how to identify it later: commit, artifact digest, configuration version, and migration ordering, so an incident can be traced to a specific release.

## STOP conditions

- STOP before publishing, tagging, or changing a distribution channel without explicit authorization.
- STOP if a breaking change would ship under a compatible version number.
- STOP before reusing, moving, or overwriting an already published version or tag.
- STOP if removing a deprecated path and the announced window has not closed, or consumers' migration is unproven.
- STOP if a versioning policy, support window, or deprecation period would have to be invented. Ask the owner.

## Restrictions

- Do not publish, tag, push a release, or change a distribution channel without explicit authorization.
- Do not reuse, move, or overwrite a published version or tag; publish a new version instead.
- Do not release a breaking change under a compatible version number, remove a deprecated path before its announced window closes, or shorten a published timeline without the owner's decision.
- Do not claim consumers migrated without usage evidence, and do not remove a flag's fallback path while the rollout still depends on it.
- Do not invent a versioning policy, support window, or deprecation period the project has not approved; take it to the owner.

## Verification gates

- Confirm the version, changelog entry, tag, and built artifact agree, and that the notes state breaking changes and migrations accurately.
- Confirm supported old-and-new version combinations were exercised, including the concurrent-running window the sequence requires.
- Confirm each flag introduced or changed has an owner, verified behavior in both states, and a removal condition; confirm retired flags left no dead configuration behind.
- Report the exact version, artifact identity, approvals obtained, deprecation timelines announced, and outstanding consumer migrations. Missing migration or compatibility evidence blocks a release-readiness claim; use `../production-readiness/SKILL.md` for that decision.

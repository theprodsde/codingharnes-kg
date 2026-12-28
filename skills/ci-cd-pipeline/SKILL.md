---
name: ci-cd-pipeline
description: Design and change continuous integration and delivery pipelines, build reproducibility, stages, required checks, and artifact promotion, up to the point of release.
---

# CI/CD Pipeline

Use when adding or changing pipeline definitions, build stages, required checks, caching, artifact publication, or the branching and merge process. Follow `../solid-tdd-craft/SKILL.md` and its Restrictions.

This skill covers producing and gating a trustworthy artifact. `../deployment/SKILL.md` covers rolling that artifact out, `../dependency-supply-chain/SKILL.md` covers the trust of its inputs and build actions, and `../release-versioning/SKILL.md` covers how it is versioned and announced.

## Before implementation

- Inspect the existing pipeline, runners, permissions, secrets usage, cache keys, and the checks that are actually required for merge. Confirm check names from a real run, not from a workflow file.
- Identify who owns the pipeline and which protections or approvals are configured outside it. A pipeline file does not itself enforce a merge gate.
- Find the project's canonical build, type, lint, and test commands, and use the same commands locally and in the pipeline. Divergence between them is a defect.

## Implementation checks

1. Build the deployable artifact once, identify it immutably, and promote that same artifact across environments. Where the platform genuinely requires per-environment builds, verify each artifact separately rather than claiming the tested one was shipped.
2. Make builds reproducible: pinned toolchain and action versions, a committed lockfile, no reliance on mutable tags or ambient machine state, and no network access the build does not declare.
3. Order stages so cheap, high-signal checks fail first, and make every stage's failure attributable to a specific cause. Parallelize independent stages rather than collapsing distinct failures into one opaque job.
4. Run the checks that match the change's risk: build, type, lint, unit, integration, and the project's security, accessibility, migration, and performance gates where they apply. Use `../test-strategy/SKILL.md` to decide which levels run where.
5. Scope credentials and tokens to the minimum each job needs, prefer short-lived or federated identities over long-lived secrets, and never expose secrets to jobs that build or run untrusted contributor code. Never print secrets to logs or artifacts.
6. Treat caches as a performance optimization that must not change results: key them on their real inputs, and ensure a cold cache produces the same artifact as a warm one. A cache must never be able to inject state into a build.
7. Make pipeline results legible: surface the failing command and its output, retain the logs and artifacts needed to diagnose a failure, and keep required check names stable so protections keep matching them.
8. Verify the pipeline's own changes the same way as application changes. Run the workflow on a branch and inspect a real run before relying on it.

## STOP conditions

- STOP if a required check would be disabled, skipped, or made optional to get a pass.
- STOP before changing branch protections, rulesets, required reviewers, or bypass permissions. Those belong to the repository owner.
- STOP if a secret would become readable by a job that builds or runs untrusted contributor code.
- STOP if the pipeline has never actually run. A workflow file is not evidence.
- STOP before publishing, tagging, releasing, or deploying from a pipeline change without authorization.

## Restrictions

- Do not disable, skip, weaken, or make-optional a required check.
- Do not add retry or `continue-on-error` to mask a failing check.
- A flaky pipeline stage is a defect with an owner, not a candidate for a retry.
- Do not change branch protections, rulesets, required reviewers, or bypass permissions. Those are the repository owner's configuration, and an agent cannot grant its own exception.
- Do not add unpinned actions, new registries, or new external build inputs without approval; apply the supply-chain skill's gates.
- Do not publish, tag, release, or deploy from a pipeline change without explicit authorization. Passing checks do not imply deployment permission.
- Do not grant broader job permissions or expose secrets to pull-request-triggered jobs to make a workflow succeed.

## Verification gates

- Validate the pipeline definition with the platform's own tooling and inspect an actual run; report the run's outcome, not the file's intent. An uncommitted or never-executed workflow is unverified.
- Confirm the artifact is identifiable and reproducible, and that the promoted artifact is the tested one.
- Confirm required checks still emit their expected names, and that protections referencing them were configured by the owner independently.
- Report exact stages, commands, results, and which gates are verified, failed, not run, or not applicable. Missing evidence of a real pipeline run blocks a readiness claim.

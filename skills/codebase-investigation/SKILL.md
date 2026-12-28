---
name: codebase-investigation
description: Ground a change in the real codebase before writing it: locate the entry point, verify that APIs exist in the installed versions, and copy local conventions instead of inventing them.
---

# Codebase Investigation

Use before writing or changing code, and whenever you are about to call something you have not read. Follow `../solid-tdd-craft/SKILL.md` and its Restrictions. Investigation is read-only.

Inventing a plausible API, file path, command, or configuration key is the most common and most expensive failure in agent-written code. Every step below exists to prevent it.

## Procedure

1. Find the real entry point for the behavior: the route, screen, command, handler, or job a user or caller actually reaches. Start from how it is invoked, not from a file name that sounds right.
2. Read that entry point and follow it to where the change belongs. Read the whole path, not a keyword match in isolation.
3. Find the existing tests for that path. They state the current contract more reliably than the implementation does.
4. For every external symbol you intend to call, confirm it exists in the version this repository installs. Check the lockfile or manifest for the version, then the installed package, generated types, or repository usage.
5. Find two or three existing examples of the pattern you are about to follow, and copy their conventions: naming, error handling, dependency injection, logging, and test structure.
6. Find the project's canonical commands for build, type check, lint, and test. Use those exact commands.
7. Note what you could not establish, and carry it into `../handling-uncertainty/SKILL.md`.

## Grounding rules

- Verify a symbol before calling it. A name that looks idiomatic for the framework is not evidence it exists in the installed version.
- Prefer the lockfile and the installed package over documentation and memory. Documentation describes some version; the lockfile describes this one.
- Treat an existing caller as the authority on how a function is used, and an existing test as the authority on what it guarantees.
- When two patterns exist in the repository, follow the one used by the code you are changing, not the newer or cleaner one, unless the task is to migrate it.
- Read the failure paths, not only the happy path. Error handling conventions are usually implicit.
- Re-read a file before editing it if your plan assumed something about its contents.

## STOP conditions

- STOP if you cannot find the entry point. Ask where the behavior is reached rather than guessing a location.
- STOP if a symbol you need does not exist in the installed version. Do not write the call and hope; choose a verified alternative or ask.
- STOP if the repository has no example of what you are about to introduce. That is a design decision, not a detail — take it to `../architecture-decisions/SKILL.md` or the owner.
- STOP if the canonical test or build command cannot be found or cannot run. Report the blocker instead of inventing a command.

## Restrictions

- Do not modify anything during investigation. This skill is read-only.
- Do not assert that an API, flag, path, or command exists unless you read it in this session.
- Do not infer a file's contents from its name, or a function's behavior from its name.
- Do not copy a pattern from outside the repository when a local one exists.
- Do not send repository contents to external services to identify an API.

## Verification

- Confirm the entry point, the affected callers, and the existing tests are identified by path.
- Confirm every external symbol the change uses was verified against the installed version, and say how.
- Report what was verified by reading, what remains assumed, and what could not be found. An unverified API call is a blocker, not a detail.

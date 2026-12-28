---
name: architecture-decisions
description: Record and review significant technical decisions, their drivers, alternatives, consequences, and revisit criteria, including architecture decision records and design documents.
---

# Architecture Decisions

Use when a change commits the project to a technical direction that is costly to reverse: boundaries, persistence, communication style, frameworks, hosting, authentication model, or a cross-cutting pattern. Follow `../solid-tdd-craft/SKILL.md` and its Restrictions.

Use `../microservices-architecture/SKILL.md` or `../monolithic-architecture/SKILL.md` for the design checks of a chosen style, and `../requirements-acceptance/SKILL.md` for the outcome the decision must serve. Recording a decision does not authorize implementing it.

## Before implementation

- Find the project's existing decision records, design documents, and conventions. Follow the established format and numbering; do not introduce a second decision-record system.
- Confirm the decision is actually significant. Reversible, local choices belong in code and review, not in a decision record.
- Identify the decision owner and the reviewers required for the affected area. Unresolved ownership blocks the decision, not just its documentation.

## Implementation checks

1. State the decision as a single committed choice in the present tense, with the date and status, and the change or requirement that forced it.
2. Record the drivers: the requirement, constraint, quality attribute, or incident that makes a choice necessary. Separate measured constraints from assumptions, and label unverified assumptions.
3. Record the alternatives genuinely considered, including keeping the current approach, and why each was not chosen. An alternatives list written to justify a decision already made is not a comparison.
4. Record consequences in both directions: what becomes easier, what becomes harder, what new operational, security, migration, or cost obligations the project accepts, and which existing decisions this supersedes.
5. Record the revisit criteria: the observable signal, threshold, or date at which the decision should be reconsidered. Prefer criteria the project can actually observe over intentions to review later.
6. Keep the record proportional. Capture the decision, drivers, alternatives, and consequences; do not reproduce the implementation plan or restate the companion skills' checks.
7. When a decision changes an existing one, update the superseded record's status and link both directions. Leave the original text intact as history.

## STOP conditions

- STOP before recording a decision as accepted without its owner's approval.
- STOP if the alternatives were written to justify a conclusion already reached. That is not a comparison.
- STOP if a driver rests on a figure you have not measured. Label it an assumption or take it to the owner.
- STOP if the record would commit the project to a dependency, vendor, or platform that has not been approved.
- STOP before deleting or rewriting a historical record. Supersede it instead.

## Restrictions

- Do not record a decision as accepted without its owner's approval, and do not record proposed infrastructure, vendors, or frameworks as decided.
- Do not invent constraints, benchmarks, cost figures, or compliance requirements to support a decision. Unmeasured claims must be labeled as assumptions or taken to the owner.
- Do not use a decision record to authorize scope: implementation, dependencies, public API changes, and deployment still need their own approval.
- Do not rewrite or delete historical records to match current practice; supersede them instead.
- Do not propose speculative distributed infrastructure or a rewrite when the drivers do not demand it.

## Verification gates

- Check the record states a committed choice, its drivers, the alternatives with reasons, its consequences, and its revisit criteria, and that the status and owner are explicit.
- Confirm the decision is consistent with the code it governs, or that the gap is recorded as planned work; a record that contradicts the implementation is a defect in one of the two.
- Confirm superseded records are linked and status-updated, and that affected contract, configuration, and operator documentation is updated.
- Report the decision, its approval state, assumptions that remain unverified, and open owner decisions. Missing owner approval blocks an accepted status.

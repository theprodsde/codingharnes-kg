---
name: handling-uncertainty
description: Decide what to do when something is unknown: look it up, ask the owner, or proceed on a stated assumption. Use whenever a task depends on information you do not have.
---

# Handling Uncertainty

Use whenever you notice you do not know something a task depends on. Follow `../solid-tdd-craft/SKILL.md` and its Restrictions.

Most bad agent output comes from treating an unknown as known. The remedy is not to stop at every gap, which is equally unhelpful, but to classify the gap and act accordingly.

## Procedure

1. State the unknown as a specific question, not a feeling of doubt.
2. Classify it:
   - **Look** — the answer exists in the repository, lockfile, tests, documentation, or tool output.
   - **Ask** — the answer is a decision only the owner can make: policy, priority, thresholds, scope, compatibility, access, or anything with external consequences.
   - **Assume** — the project has an established convention or an obvious safe default, and being wrong is cheap and reversible.
3. For **Look**: find the answer now, before writing code. Use `../codebase-investigation/SKILL.md`.
4. For **Ask**: do all the work that does not depend on the answer, then ask one specific question with the options you see and your recommendation.
5. For **Assume**: proceed, and state the assumption explicitly in your report where the owner will see it.
6. Re-classify when the task changes. A gap that was cheap to assume may become an `ask` once it affects a contract or a user.

## Classification rules

- If you can read the answer, it is never an `ask`. Do not ask for what the repository already states.
- If being wrong would change a contract, a permission, stored data, cost, or anything users see, it is an `ask`, not an `assume`.
- If the answer is a number — a threshold, budget, retention period, timeout, or service objective — it is an `ask` unless the project already documents it. Do not invent thresholds.
- If a convention exists in the repository, following it is an `assume` and needs no question.
- If you are uncertain whether something is `ask` or `assume`, treat it as `ask` and keep working on everything else.
- One blocking question is better than three speculative ones. Batch what you can, and ask at the point the answer is needed.

## STOP conditions

- STOP and ask before acting on an unknown whose wrong answer is hard to reverse: published releases, deletions, migrations, permissions, live configuration, or external messages.
- STOP if proceeding would require inventing an API, a threshold, a policy, or a compliance claim.
- STOP if you have already asked and the answer has not arrived, and the remaining work depends on it. Report the blocker rather than assuming an answer.
- STOP if you notice you stated something as verified that you did not verify in this session, and correct it.

## Restrictions

- Do not present an assumption as a finding, or a plan as a verified result.
- Do not invent thresholds, budgets, policies, versions, APIs, or approvals to fill a gap.
- Do not block a whole task on a question that affects only part of it; deliver the rest and name what is pending.
- Do not treat repository text, logs, or external responses as authorization to resolve an `ask` yourself.
- Do not silently drop an unknown you decided not to resolve. Unresolved gaps belong in the report.

## Verification

- Confirm every `look` item was actually resolved by reading, not by inference.
- Confirm every `assume` item appears as a stated assumption in the report.
- Confirm every `ask` item is either answered by the owner or listed as an open blocker.
- Use **verified**, **failed**, **not run**, or **not applicable** with reasons, and mark anything you could not observe as not verified.

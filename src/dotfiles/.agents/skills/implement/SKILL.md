---
name: implement
description: "Implement a feature or fix a bug end-to-end from a work item (tracker issue, in-repo TODO, or plain description): understand, spec-check, plan, implement test-first, validate, commit"
---

Implement a work item end-to-end: understand it, agree on a plan, prove bugs with a failing test
before fixing them, validate with the repo's own machinery, commit, and stop.

## 1. Understand the work item

Resolve the argument to a spec; it will not always be a tracker item.

- **Tracker reference** (a Jira key, an issue number, `#N`, a URL): infer the tracker and any
  missing pieces (like a Jira project prefix) from remotes, branch names, recent commits, and
  standing guidance. Fetch the item with whatever tooling the client provides, plus its comments,
  and its parent epic or linked pages when they carry the broader goal.
- **In-repo reference**: a feature, TODO, or roadmap entry in the repo; find and read it.
- **Prose description**: that is the spec. Restate it in a line so a wrong reading surfaces early.
- **No argument**: take the reference from the branch name; otherwise ask what to implement.
- A reference you cannot fetch or find stops the work: ask rather than invent a spec.

Classify it as a bug fix, feature, refactor, or chore; a bug changes the order in step 4.

**Spec-check before coding**, from first principles: test the item against governing docs and the
code, and ask whether it is worth doing at all. A conflict between spec and code, or a spec not
worth building as written, is a question for the user before any code, never a silent call.

## 2. Research

- Read the existing code in the affected areas for patterns and precedent before writing any.
- Read the repo's agent guidance for the touched areas; its domain rules override this skill.
- Use repo-provided research machinery where it exists.

## 3. Plan

While the user is still asking questions or settling the spec, answer and discuss; don't produce a
plan yet, and don't use plan mode unless asked. Once the open questions are settled, give a short
plan and wait for the go: what the change is, the key decisions, and how it will be tested. For a
bug, include the repro (exact commands or inputs, expected vs actual) so the user can confirm it.

## 4. Implement

- **Branching**: follow standing and repo guidance. With none, branch when the change will need
  review, named from the work item.
- **Bug fix: prove it before fixing it.** Predict the exact wrong behavior, then write a test on
  unmodified code asserting the _correct_ value from the spec, never from what the code does now.
  If it fails differently than predicted, your model of the bug is wrong: re-investigate. Then
  fix, rerun green, and keep the test. A repo proof or verification skill takes precedence.
- **Feature**: test the new code paths per repo norms, with real dependencies where mandated.
- **Adjacent problems**: fix the ones that are clearly good and cheap in this change. Raise only
  the ones whose fix is unclear or costly.
- Update documentation, help output, and agent guidance made stale by the change.

## 5. Validate

Use the repo's validation machinery (a validate command or skill, a make target, a CI-mirroring
script); otherwise run what CI would for the touched code. Fix failures and rerun until clean.
Never push or open a PR with a failing check; report anything that cannot run.

## 6. Commit and report

- Commit per repo convention, referencing the work item when one exists. Stop there: push or open a
  PR only when asked.
- Report per the `terse` skill (no skill loader: read `../terse/SKILL.md`), dropping nothing the
  user must act on: no decision they did not make, nothing left or unverified.

---
name: review
description: Review a branch, a PR, or a supplied diff before merging: grounded in the work item or the commits, dispatches whatever reviewers the repo and the client provide, verifies every finding, reports one line each
---

Load the `terse` skill first (no skill loader: read its SKILL.md from the sibling directory). Its
`findings.md` is the shape of every finding line.

## 1. Scope

- Default branch: `git default`, else `git symbolic-ref --short refs/remotes/origin/HEAD`. Files:
  `git diff <default>...HEAD --name-only`; commits: `git log <default>..HEAD --oneline`. Empty
  diff: say so and stop.
- A named PR or branch is reviewed in a worktree (global PR rules), never by switching the
  checkout. A supplied diff or uncommitted work skips the branch machinery.
- For a PR, also read its CI status and its stack: the PR it is based on, and PRs based on it.

## 2. Intent

- Find a work-item key (`[A-Z]+-\d+` or `#N`) in the branch name, last commit subject, or PR title
  and body, and fetch it when a tracker tool exists. A key you could not fetch is one line to the
  requester; a repo with no tracker is not a gap, since the commits are the intent.
- The item is context, not the bar. Its criteria and "done when" checks are often machine-drafted
  claims: review from first principles, test them against the code, and never let one set the
  verdict.

## 3. Reviewers

Invoking this skill is the request to dispatch reviewers, so don't ask. Use only what your client
lists, in order: the repo's own review machinery (its dispatch rules win), then the client's
general reviewers picked by what the diff touches, then yourself for the rest. Never dispatch
anything that edits code. Read the repo's agent guidance for the touched areas.

Brief each reviewer with the intent, the changed-file list, step 4's doors verbatim, and "a defect
is a defect wherever the diff put it; a sound change outside the ticket is not a finding". Their
findings and severities are input. You write the one report.

## 4. Admit, label, rank

Read the source for every candidate: the cited line holds the code named, nothing else in the diff
already fixes it, and any ticket claim matches the ticket. Then it enters through one door or is
dropped, never demoted to a lower tier:

- **Defect:** the inputs or state that reach the line, and the wrong result that follows.
  `unverified:` marks a mechanism you established but could not run, never a hedge.
- **Indisputable fact:** a false comment, a doc contradicting code, a value contradicting its own
  schema, an untested route. Preference (naming, ordering, structure, a test that could exist)
  never enters.

Cite a line the diff changes. When the damage lands in untouched code, cite the changed line that
causes it and name the untouched spot in the text. No causal changed line means pre-existing: one
line to the requester at most.

Labels are the decision they drive: **P1** breaks something if it ships · **P2** a fix worth making
before merge: a real defect with contained damage, or a cheap change the diff should carry ·
**P3** nit: wording, a misplaced or slightly off comment, nothing a reader or runtime trips on.
P1 and P2 both hold the merge; the split only ranks them. A P1 or P2 names a change to this diff,
never a process step, and never rests on a guess about how the project deploys or releases. Label
by how the change lands: a defect that a stacked PR fixes before anything ships, or that planned
work makes moot, holds nothing, and its line names that context. A clean branch is a valid result.

One finding per cause: merge duplicates, and report a shared cause once instead of its instances.
Rank by severity, then impact. When a label is challenged later, re-derive it from this rubric, not
from the tone, and say whether it holds or was wrong.

## 5. Report

One pasteable block:

    ## Review: <PR number first, else whatever identifies the diff>
    <verdict>[; what the list cannot show]

    1. P1 `file:line` - ...

- The verdict answers "would I merge this as is?" and names what it takes to get there:
    - `merge as is`: P3s or nothing. Posts with `--approve`.
    - `merge after 1, 3`: the P2s, by number. Posts with `--request-changes`.
    - `don't merge: 2`: the P1s, by number, with any P2s after them as `then 1, 3`. Posts with
      `--request-changes`.
    - `can't judge: <gap>`: a gap that leaves a would-be P1 or P2 unjudgeable. Posts with `--comment`.

  A stack gets one verdict line per PR. When posting through `gh pr review`, drop the verdict line,
  since the flag carries it.
- Verification is yours to unblock: install, build, start the services the repo expects, seed the
  data. What still cannot run, judge with what you have, and weigh what the check would actually
  catch. An unrunnable check never by itself withholds a verdict.
- The rest of the topline is earned only by what the list cannot show: where the risk concentrates,
  red CI and whether this diff caused it, a diff far heavier than what it delivers. Never summarize
  the change, preview or count findings, or judge the work's character, praise included.
- Anything else earns a plain sentence after the list only when it would change what the author or
  requester does next. Never a section, a summary of the change, or what you checked and found
  sound. An unmet criterion is a finding only through a step-4 door.
- Work beyond the ticket is judged on its merits like any other line, never for being extra. Never
  suggest deferring a fix to a follow-up or splitting the PR: what is worth doing is worth doing
  here, within reason.

Read-only throughout; removing the review worktree is cleanup.

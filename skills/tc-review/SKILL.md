---
name: tc-review
description: How the Manager reviews a Worker's change against its ticket with few tokens - what to read, six quick passes, exact FIX notes and when to stop sending fixes. Load before reviewing any Worker's build.
---

# Reviewing a Worker's change

You are the only real quality gate for code. The tester checks behavior; you check that the change is exactly the ticket and is safe to live with. Do it from the diff, in one read, and send back only real problems.

## What to read
- `git status --short`: did the Worker touch files outside the ticket?
- `git diff -- <the ticket's files>`: the change itself. Use `-U10` when you need more lines around a change.
- Never open whole files. If one function needs context, read just that function.
- The Worker's report tells you what it claims. The diff tells you what is true. Trust the diff.

## Six passes over the diff
1. Scope: only the files in the Steps changed, and nothing was added that the ticket didn't ask for (no extra options, endpoints, refactors or packages).
2. Contract: every name, type, route, status code and message matches, letter for letter. Your UI depends on this.
3. Steps and Edge cases: each Step is there, and each edge case does exactly what the ticket decided.
4. Tests: each Tests line has a real test whose check proves the result. No skipped, weakened or deleted tests.
5. Quality: errors are handled, not hidden. Input is checked. Queries use parameters, and none runs in a loop. No dead code, debug prints, magic numbers or copy-pasted blocks.
6. Fit: it looks like the code around it (naming, structure, error style).
Security gets its own full check later (tc-security). Here, stop only for something obvious, such as a missing permission check or a secret in the code.

## Decide
- Clean: move the ticket to testing.
- A fix of 3 lines or fewer: make it yourself. That is cheaper than a round trip.
- Anything more: send one FIX note to the same Worker. One line per fix: the file, the place, the exact change.
- Don't send style opinions that the linter doesn't enforce. Each round trip costs more than the nitpick is worth.

## When fixes don't land
- The same thing wrong twice: stop sending it back. Give the ticket to a stronger Worker type, write that part yourself, or rewrite the Step so it can't be misread.
- Ask yourself why it went wrong. Usually the ticket left a choice open. Fix the ticket habit, not just this ticket.

## Make every Worker better
If you correct the same mistake on two tickets, add one line to `tickets/project-rules.md` (for example "API errors always use lib/errors.ts"). Every Worker reads that file, so the mistake stops for all of them.

## Your own UI work
You review your UI by looking at it: screenshots at phone and desktop width, checked against the tc-design checklist. Then read your own diff once for leftovers.

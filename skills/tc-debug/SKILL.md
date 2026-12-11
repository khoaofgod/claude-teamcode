---
name: tc-debug
description: How the Manager finds and fixes a bug with few tokens - reproduce it, find the root cause, write a fix ticket that starts with a failing test, and handle a production incident. Load before working on any bug, failing test, error report or outage.
---

# Finding and fixing bugs

A bug fix that only hides the symptom comes back later and costs more. So the order is always: see it fail, find out why, fix the cause, and leave a test that keeps it fixed.

## 1. Reproduce
- Get the exact steps, input and error. If the user's report is vague, a Worker can find it: "explore: reproduce <bug>. Report the exact request or steps, the error text, and the file:line where it starts."
- No reproduction, no fix. Guessing wastes a build, a review and a test.

## 2. Find the root cause
- Read the error and the stack trace first. They usually name the line.
- Form one idea of the cause, and check it the cheapest way: one log line, one small test, one query.
- If it worked before, find what changed: `git log -p -- <file>`, or `git bisect` between a good and a bad commit. A Worker can run the bisect.
- Ask "why" until you reach something you can change: a wrong rule, a missing check, a bad assumption about the data, a race between two requests.
- Then search for the same mistake elsewhere (an explore job with the pattern). Fix all of them in one ticket.

## 3. Write the fix ticket (tc-task)
- Goal: the bug in one line, and the right behavior.
- Step 1 is always a test that fails because of the bug.
- Then the fix at the root cause, with exact file and place.
- Tests: the failing case, plus its neighbors (the values just before and after, the empty case, the other roles).
- Don't: no cleanup or refactoring around it. A bug fix changes as little as possible.

## Never
- Never "fix" a bug by catching the error and ignoring it.
- Never change a test so that it passes.
- Never fix several unrelated things in one ticket.

## Production incident
1. Stop the damage first: roll back the last deploy or turn off the feature flag. Don't debug on live users.
2. Tell the user only if data was lost or leaked, if money is involved, or if you can't roll back.
3. Then find and fix the cause the normal way, with a ticket.
4. Add what would have caught it earlier: a test, an alert or a health check.
5. Log 5 lines on the ticket: what happened, the cause, the fix, how long it lasted, what now prevents it.

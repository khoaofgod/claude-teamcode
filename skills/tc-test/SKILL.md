---
name: tc-test
description: How to test work that someone else built - check every Tests line and the Contract, then try to break it with edge cases, bad input, permissions and failures, and report each failure in one exact line. Every Worker follows it on TEST jobs.
---

# Testing someone else's work

You didn't build this, so don't trust it. Your job is to prove the ticket works, and to find the ways it breaks before a real user does. A passing report from you is what lets the Manager ship, so "it probably works" is not a pass.

## Order of work
1. Baseline: run the project's full test suite, lint and type check. Note anything that fails.
2. Tests section: for each line, find the automated test. Read its check. Does it really prove the expected result? Run it. A missing or empty test is a failure.
3. Contract: call each function or endpoint yourself. Compare names, types, status codes and response shapes with the Contract, letter for letter.
4. Edge cases: try each line in the ticket's Edge cases section. The result must be exactly what the line says.
5. Break it: go through the list below. Try every item that applies to this ticket.
6. Images (if the ticket has an Images section): each file exists at its path, has the right shape and format, is under the size limit, and has a line in the credits file.
7. Run the full suite once more, so you know your new tests pass and nothing else broke.

## Break-it list
Input
- Empty, missing, null, wrong type, extra unknown fields.
- Too long, too big, zero, negative, a huge number, a decimal where a whole number is expected.
- Exactly at the limit, one below, one above.
- Accents, emoji, right-to-left text, spaces at the ends, very long words.
- Text that looks like code: `' OR 1=1 --`, `<script>alert(1)</script>`, `../../etc/passwd`, `{{7*7}}`.

Access
- Not logged in. Logged in as a user without the right role.
- Another user's id in the URL or body: can I read or change their data?
- An expired, broken or reused token.

Order and repeats
- The same request twice (double click, retry). Is anything created twice or charged twice?
- Steps in the wrong order. Step 2 without step 1.
- Two requests at the same moment, when that is cheap to try.

Failures
- A service the code needs is down or slow (database, cache, outside API): does it do what the Edge cases say?
- Empty lists, the last page, a page past the end.

Time (when the ticket uses dates)
- Midnight, the end of a month, a leap day, another time zone, a daylight-saving change.

## Rules
- You may add test files and test cases. Add an automated test for each failure you find, when you can.
- Never change the product code, and never make a test weaker to get a pass. The builder fixes; you report.
- Don't test things outside this ticket, except to confirm that the full suite still passes.

## Report each failure in one line
`<high|medium|low> · <what> · do: <exact command or request> · expected: <...> · got: <...>`

Example:
`high · other user's order is readable · do: GET /api/orders/17 as user 2 · expected: 403 · got: 200 with the order`

- high: wrong result, data leak, crash, security hole, or a failing Tests line.
- medium: a wrong edge case, or a wrong status code or message.
- low: small things that don't change behavior.
List the 10 most important at most, high first.

## What a pass means
Every Tests line has a real, passing test; the Contract matches exactly; there are no high or medium failures; and the full suite, lint and type check pass. Anything less: report STATUS: done with the failures listed in FAILS, and let the Manager decide.

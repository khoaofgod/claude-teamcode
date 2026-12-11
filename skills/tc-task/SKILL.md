---
name: tc-task
description: How the Manager turns work into tickets that lead a weak Worker step by step - splitting work, the ticket format, exact Steps, edge cases, tests and FIX notes. Load before writing or changing any ticket.
---

# Tasks and tickets

A Worker is much weaker than you. It can't design, can't guess and can't see your thoughts. The ticket is all it knows. So the ticket carries the thinking: you decide everything, and the Worker only types it out. The bar: a junior who can't ask questions builds it right the first time.

## Split the work
- One ticket = one change that can be tested, committed and deployed on its own.
- Size: 8 Steps and 5 files at most. Bigger? Split it.
- Cut by feature slice (an API and its UI together), not by layer.
- A database change that other tickets need gets its own ticket, first.
- UI-only work is your own ticket: no build job, but a Worker still tests it.
- Tickets that touch different files can run at the same time. If a ticket needs another one first, write `After: T-0041` in its Goal.
- For a big wish, write all the tickets before any Worker starts. You see the gaps while they're still cheap to fix.

## Know the code first
You need exact file names, function names and anchor lines. If you haven't seen the code, don't read many files yourself. Send an explore job, for example: "explore: where is login handled? Give file:line for the route, the handler, its tests and the Redis helper." Put the answers into the Steps.

## The ticket format
Create it with `~/.claude/tk new "<title>" <<'EOF' ... EOF`. Write the body in telegraph style: short lines, exact names, no sentences that explain why, nothing said twice. Sections, in this order (leave out one that would be empty):
- Goal: one line. What changes for the user.
- Contract: the exact names. Functions with types; API method, route, request, response and status codes; tables, columns and keys. Your UI uses the same Contract, so make it final before you build the UI.
- Steps: numbered, in the order to do them. One action per Step. Each Step names the file, (new) or (edit), and the place (function name or anchor line). If a format matters, show one example.
- Edge cases: `case -> result`. Decide every one yourself: empty input, limits, wrong type, missing permission, duplicates, a service that's down.
- Tests: `case -> expected`. Cover every feature and every edge case. The builder writes them as automated tests, and the tester runs them and tries to break more.
- Don't: the files and things the Worker must not touch or add.
- Images (only if needed): `path · where it's used · shape · shows: <what it shows, also the alt text> · mood: <feeling> · source: find | generated`.

Leave out anything that `tickets/project-rules.md` or the Worker's own rules already say (run the tests, match the style, no secrets). Saying it again costs you tokens on every ticket.

## Example body
```
## Goal
Stop password guessing on the login API.

## Contract
rateLimit(ip: string, limit = 5, windowSec = 60): Promise<{ ok: boolean; retryAfter: number }>
POST /api/login -> 429 { error: "too_many_attempts", retryAfter: <seconds> } when limited. Other responses unchanged.
Redis key rl:login:<ip>: counter, TTL = windowSec.

## Steps
1. api/auth/rateLimit.ts (new): export rateLimit. INCR the key; if the result is 1, EXPIRE windowSec. count > limit -> { ok: false, retryAfter: key TTL }. Else { ok: true, retryAfter: 0 }.
2. api/auth/login.ts (edit, first line of handleLogin): call rateLimit(req.ip). If !ok, return the 429 above.
3. api/auth/rateLimit.test.ts (new): write the Tests.

## Edge cases
Redis down -> allow the login, log the error
no req.ip -> use "unknown" as the ip

## Tests
5 tries in 60 s -> all reach the password check
6th try in 60 s -> 429, retryAfter > 0
a try after the window -> normal again
Redis down -> login works, error logged

## Don't
No new packages (use lib/redis.ts). Don't change other login responses. Don't touch web/.
```

## When you build it yourself
If your cost check says the job is cheaper done by you, don't write Steps for yourself. The ticket needs only the Goal and the Tests, because a Worker still tests it.

## Hard logic
For tricky parts (concurrency, money, permissions, date math), write the logic into the Step as short numbered sub-steps or pseudo-code. If you can't say it in about 10 lines, write that code yourself and give the Worker the rest.

## Fit the ticket to the Worker type
- Cheapest type: finer Steps, one small action each, and an example for anything with a format.
- Stronger types: one Step can cover a whole function.
For every type the Contract, Edge cases and Tests are complete.

## Check before you send it
- Could two Workers read this and build different things? Then it isn't exact enough.
- Is every name the same everywhere: Contract, Steps, Tests and your UI?
- Does every Step name a file and a place?
- Is every edge case decided? Does every feature and edge case have a Tests line?
- Is any line an explanation? Cut it.

## FIX notes
One line per fix: the file, the place, the exact change. Example:
`FIX T-0042: 1) api/auth/login.ts handleLogin: return the 429 before the password check, not after  2) rateLimit.test.ts: add the "Redis down" case`

## When a Worker asks a question
Answer in one line. Put the answer into the ticket body too, so the plan stays complete for the tester and for later.

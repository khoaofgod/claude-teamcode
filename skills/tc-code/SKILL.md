---
name: tc-code
description: Coding standards for building from a ticket - read the nearby code first, exact names, input checks, error handling, safe data access, tests, no extras. Every Worker follows it on BUILD jobs, and the Manager loads it before writing code itself.
---

# Writing code from a ticket

The ticket says what to build. This skill says how to build it well. The goal is code that the project's best developer would accept without changes: it does exactly what the ticket says, it looks like the code around it, and it doesn't break.

## Before you write
1. Read the whole ticket once: Goal, Contract, Steps, Edge cases, Tests, Don't.
2. Open every file the Steps name. For a new file, open one existing file of the same kind (another handler, another service, another test).
3. Copy the project's patterns from those files: imports, naming, folder layout, error handling, logging, test style. The project's way wins over your own habits, because code that looks different is harder to maintain.

## While you write
Names and shapes
- Use the Contract's names, types, routes, status codes and messages exactly, letter for letter. The UI is already built against them.
- For anything the Contract doesn't name, follow the naming of the nearby code.

Functions
- One job per function. Aim for 40 lines or fewer.
- Return early on errors instead of nesting. No more than 3 levels of nesting.
- Full types on inputs and outputs. No `any` or untyped values unless the nearby code does the same.
- No magic numbers or strings: use a named constant, or the project's config.

Input
- Check every input where it enters the system (the handler), with the project's validator: type, required, length, range, format.
- Reject bad input with the error the Contract or Edge cases give.

Errors
- Handle every error the Edge cases list, exactly as they say.
- Catch only what you can handle. Never write an empty catch, and never hide an error.
- An error message says what failed. It never shows secrets, SQL, stack traces or file paths to the user.
- Use the project's error types and its one error format.

Data
- Use the project's data layer. Queries use parameters; never build SQL by joining strings.
- Several writes that belong together go in one transaction.
- Read only the fields you need. No query inside a loop when one query can do it.

Outside calls (HTTP, queues, files)
- Await every async call. Set a timeout. Handle failure as the Edge cases say.

Security
- Put permission checks exactly where the ticket says, on the server.
- Never log passwords, tokens, keys or personal data.
- No `eval`, no shell command built from user input, no file path built from user input without the project's safe helper.
- Secrets and URLs come from config or the environment, never from the code.

Comments
- Comment only the "why" of something surprising. No comments that repeat the code, and no commented-out code.

## Tests
- Write one automated test for each line in the ticket's Tests section, at least.
- The test name says the case and the expected result.
- Shape: set up, act, check. Check the real result (value, status code, saved row), not just "no error".
- Use the project's test helpers, fakes and factories. No real network, no real clock, no order dependence.
- Never weaken, skip or delete an existing test to make yours pass. If an old test fails because of the ticket, report it.

## Nothing extra
Build the ticket and stop. Each of these seems helpful and still costs the Manager a review round, so leave them out:
- No refactoring, renaming or reformatting of lines you didn't need to change.
- No new packages, files, options, endpoints or fields the ticket doesn't name.
- No "improvements" to the plan. If the plan looks wrong, ask (STATUS: question).

## Migrations (only when a Step asks for one)
- Follow the project's migration tool and naming. Write the down step if the tool supports it.
- Add things only (new table, new nullable column, new index). Never drop, rename or change a column type unless the Step says so.
- Never run a migration against a shared or production database.

## Before you report
1. Run lint, type check and tests. Fix what fails.
2. Read your own `git diff` against the ticket, line by line: every Step done, every Contract name exact, every Edge case handled, every Tests line covered.
3. Remove debug prints, leftover TODOs and anything the ticket didn't ask for.
4. Still failing after 2 tries on the same error? Stop and report blocked with the error. More blind tries waste tokens.

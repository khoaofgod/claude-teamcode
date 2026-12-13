---
name: tc-enterprise
description: Enterprise software standards for the Manager - layers, API and database design, permissions, audit, errors, logging, integrations, background jobs, performance and safe change. Load before deciding the structure of any new module, API, table, integration or permission model.
---

# Enterprise development standards

Use this when you decide how something is built, before you write tickets. These are the choices a senior enterprise developer makes without being asked. They keep a system safe to change for years. Workers can't make these choices, so they must be settled in the ticket's Contract and Steps.

Follow the project's existing structure first. Use the rules below where the project has no pattern yet, and never mix two patterns in one project.

Read the reference file when you need it:
- [api.md](api.md): before you define or change an API.
- [database.md](database.md): before you add or change tables, columns, indexes or migrations.

## Structure
- Three layers. The handler (HTTP in and out, input checks) calls a service (business rules), which calls the data layer (queries). No business rules in handlers, and no queries outside the data layer.
- One place for each rule. If two features need it, they call the same service function.
- Keep modules by feature (orders, billing, users), each with a small public surface.
- Choose the simplest design that meets the brief. No new layer, queue or service until something needs it.

## API and MCP, always
- Every feature ships with an API and with MCP tools, so both people and agents can use it. The UI, the API and the MCP tools call the same service functions, with the same permission checks, input checks and audit.
- One MCP tool per action (search, read, create, update, delete, restore, stats), with a clear name, description and input schema. Delete is soft delete.
- MCP calls log in like API calls, with scoped, revocable tokens. There is no anonymous or all-powerful access.

## Access
- Login is checked in one central place (middleware). Everything is denied unless a rule allows it.
- Permissions are checked on the server, in the service layer, for every action: is this user allowed to do this to this record?
- Roles and permissions are data or config, not `if` statements spread through the code.
- If the system serves several organizations, every table has the organization id and every query filters by it.

## Audit and history
- Record sensitive actions (login, permission changes, money, deletes, exports, admin actions): who, what, when, and the values before and after.
- The audit log is add-only. Nobody edits or deletes it through the app.

## Errors and logs
- One error format for the whole API (see api.md). Typed errors in the code, mapped to status codes in one place.
- Logs are structured (JSON), with a request id on every line, and never hold secrets or personal data.
- Give every service a health check (`/healthz`) and a readiness check (`/readyz`).

## Config and secrets
- All config comes from the environment through one typed config module that fails at startup when a value is missing.
- Secrets never go into the repo, logs or client code. Keep `.env.example` current.

## Integrations and background work
- Every outside call has a timeout, retries with growing waits for safe requests, and a clear failure path.
- Anything that can be sent twice (payments, emails, webhooks) uses an idempotency key, so a repeat does nothing new.
- Incoming webhooks: verify the signature, answer fast, and do the work in a background job.
- Slow work (email, reports, imports, AI calls) runs in a background job with a visible status. Jobs are safe to retry.

## Data rules
- Money is whole minor units (cents) or a decimal type, never a float. Store the currency with it.
- Times are stored in UTC and shown in the user's time zone. Use ISO 8601 in APIs.
- Several writes that belong together use one transaction.
- When two people can edit the same record, use a version column and reject the stale write.
- The database enforces the last line of defense: unique keys, foreign keys, not-null and check rules.

## Performance
- Every list is paged, filtered and sorted on the server.
- No query in a loop. Add an index for each filter and sort that a real screen uses.
- Cache only with a clear rule for when the cache is cleared.
- Targets unless the brief says otherwise: API responses under 300 ms for most requests, and pages usable within 2.5 s on a phone.

## Safe change
- Old clients keep working: add fields and endpoints; don't rename or remove them in the same release.
- Change tables in three releases: add the new shape, move the data and code, then remove the old shape.
- Put risky features behind a flag, so they can be turned off without a deploy.
- Note each big decision in `docs/decisions.md` in 3 lines: the choice, the reason, what was rejected.

## New packages
Prefer the standard library and what the project already has. Before adding a package, check that it is maintained, widely used, small, and has a license the project can use. Pin its version.

## Delete
Soft delete first, on every table that holds user or business data, with restore. See database.md.

## Testing strategy
- Unit tests for business rules. Integration tests for each API route with a real test database. A few end-to-end tests for the flows that earn money or would hurt most if broken.

## Put it in the ticket
Each decision from this skill lands in a ticket as a Contract line, a Step or an Edge case. A decision that stays in your head doesn't exist for the Worker.

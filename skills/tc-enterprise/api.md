# API design rules

Follow the project's existing API style first. Use these rules where it has none.

## Routes
- Nouns in the plural, lower-case with hyphens: `/api/v1/orders`, `/api/v1/orders/{id}/line-items`.
- Methods: GET reads, POST creates, PATCH changes some fields, PUT replaces, DELETE removes.
- An action that isn't a plain change gets a verb at the end: `POST /api/v1/orders/{id}/cancel`.
- Version in the path (`/v1`). A breaking change means a new version; adding fields doesn't.

## Status codes
| Code | Use |
|---|---|
| 200 | OK, with a body |
| 201 | Created, with the new record |
| 204 | OK, no body (delete) |
| 400 | The request can't be read (bad JSON, wrong type) |
| 401 | Not logged in |
| 403 | Logged in, not allowed |
| 404 | Not found (also when the record belongs to someone else, if hiding it is safer) |
| 409 | Conflict (duplicate, stale version) |
| 422 | Valid JSON, but a field breaks a rule |
| 429 | Too many requests, with `Retry-After` |
| 500 | Our fault. Never show internals |

## One error format
```json
{ "error": { "code": "validation_failed", "message": "Email is not valid.", "fields": { "email": "invalid_format" } } }
```
- `code` is stable and for programs. `message` is for people. `fields` only for 422.

## Lists
- Page every list: `?limit=20&cursor=<opaque>` (or `?page=1&limit=20` if the project uses pages). Cap `limit` at 100.
- Response: `{ "items": [...], "nextCursor": "..." }` (or `total` and `page`).
- Filter with named params (`?status=paid&from=2026-01-01`). Sort with `?sort=-createdAt`.

## Fields
- One casing for the whole API (follow the project; camelCase for JSON otherwise).
- Ids are opaque strings. Dates are ISO 8601 in UTC (`2026-01-31T17:00:00Z`). Money is `{ "amount": 1999, "currency": "USD" }` in minor units.
- Never return secrets, password hashes or internal flags. Return only what the screen needs.

## Safety
- Check input against a schema at the door. Reject unknown fields on writes.
- Check login and permission on every route, on the server.
- POST requests that must not run twice accept an `Idempotency-Key` header.
- Rate-limit login, password reset, sign-up and anything costly.
- CORS allows a list of known origins, never `*` together with credentials.

## Chart and report endpoints
- Do the math on the server. Return ready-to-draw points, plus the previous period for the comparison:
  `GET /api/v1/admin/stats/signups?from=&to=&interval=day -> { "points": [{ "t": "2026-01-01", "value": 42 }], "total": 910, "previousTotal": 780 }`
- Take the time zone as a param when days must match the user's calendar.

## In the ticket
The Contract lists, for each endpoint: method, route, who may call it, request fields with types and rules, the success response, and each error code with its status.

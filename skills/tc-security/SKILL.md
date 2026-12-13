---
name: tc-security
description: The Manager's security check for every ticket before commit, plus rules for login, permissions, secrets, uploads, personal data and servers. Load before the security-check step, and before any work that touches login, permissions, payments, uploads, secrets or servers.
---

# Security check

Only you run this check, never a Worker. A weaker model misses the quiet problems: the route that forgets to ask "is this your record?", the token that never expires. Check every ticket before its commit, because a hole is cheapest to close before it ships.

For servers, networks, containers and secrets storage, read [system.md](system.md).

## Step 1: run the scanners (short output only)
Use the ones that fit the project and are installed. Ask for high and critical findings only.
- Packages: `npm audit --audit-level=high` · `pnpm audit --audit-level high` · `pip-audit` · `composer audit` · `cargo audit` · `govulncheck ./...`
- Secrets: `gitleaks detect --no-banner --redact`, or at least `git diff --cached | grep -inE "secret|token|api[_-]?key|password|BEGIN .*PRIVATE"`
- Code: `semgrep --config auto --severity ERROR --quiet`
- Containers: `trivy image --severity HIGH,CRITICAL <image>`
A scanner isn't installed? Note it with `tk log` and continue. Don't install paid tools.

## Step 2: review the diff
Read `git diff -- <the ticket's files>` once with this list. Skip the parts the ticket doesn't touch.

Access
- Every new route checks login.
- Every action checks permission on the server for this record: can this user do this to this id? Changing the id in the URL must not open someone else's data.
- The server never trusts a role, price, user id or owner id sent by the client.
- Admin pages and admin APIs check the admin role on the server.

- MCP tools run the same login, permission, input, rate-limit and audit checks as the API.
- Delete is soft. Restore and purge have their own permission checks.

Input and output
- All input is checked on the server: type, length, range, format.
- Database queries use parameters. No SQL, shell command, file path or template built from user input.
- User text is escaped when shown. Raw HTML from users is cleaned with a trusted library.
- Redirect targets and URLs the server fetches come from an allow-list.

Login and sessions
- Passwords are hashed with argon2id or bcrypt. Never stored or logged in plain text.
- Login, sign-up, password reset and one-time codes are rate-limited.
- Reset and invite tokens are random, short-lived and work once.
- Sessions change on login and end on logout and password change. Cookies are HttpOnly, Secure and SameSite.
- JWTs: the signature, algorithm and expiry are checked; lifetimes are short; nothing secret is inside.
- State-changing requests with cookie login have CSRF protection.

Secrets and personal data
- No secret in code, logs, tickets, error messages or anything sent to the browser.
- Personal data: collect only what's needed, never put it in URLs or logs, and send it only over TLS.
- Exports and admin views of personal data are logged.

Uploads
- Check the real file type and the size. Store uploads outside the code folders, under random names. Never run or include an uploaded file.

Business rules
- Limits, prices, totals and quotas are enforced on the server.
- Things that must happen once (a payment, a coupon, the last item in stock) are safe against two requests at the same moment.

AI features (if the ticket calls a language model)
- Treat model output and fetched content as untrusted input: check it and escape it like user input.
- No secrets in prompts. The model can't trigger actions the user isn't allowed to do. Cost and rate limits per user.

Config
- New packages are well known, maintained and pinned. Check the exact name for look-alikes.
- Debug mode off, no default passwords, CORS limited to known origins.
- Security headers are set: Content-Security-Policy, Strict-Transport-Security, X-Content-Type-Options, frame protection.

## Step 3: decide
- High (someone can read or change data they shouldn't, run code, or get a secret): send a FIX. No commit until it's closed.
- Medium (a missing limit or header, a weak check): fix now if it's small, else write a ticket and do it next.
- Low: write a ticket.
- Log the result: `tk log <id> "security: pass"`, or the findings in one line each.

## A leaked secret
If a real secret reached the repo or a log: stop, tell the user at once, and prepare the steps to rotate it. Changing secrets is the user's decision. Removing it from the code isn't enough, because it stays in the history.

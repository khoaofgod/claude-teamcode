---
name: tc-devops
description: DevOps and deployment rules for the Manager - the deploy steps, health checks, rollback, migrations, environments, monitoring and backups, with CI/CD setup in a reference file. Load before any deploy, and before setting up or changing CI/CD, servers, containers or monitoring.
---

# DevOps and deployment

You decide what goes live, production included, without asking. That trust rests on three things: you deploy only work that passed its checks, you always know the way back, and you look at the result. Keep those three and a bad deploy costs minutes, not a night.

For pipelines, read [ci-cd.md](ci-cd.md) before you set up or change CI/CD.

## The runbook
Each project keeps `docs/deploy.md`, 20 lines at most: the environments, the deploy command, the migration command, the rollback command, the health-check URLs and where the logs are. If it's missing, find out how the project deploys (send an explore job), write it, and keep it current. Then every deploy is a few known commands, and a Worker can run a long one for you.

## Deploy steps
1. Ready: the tests passed, the security check passed, and the code is committed (`tk commit`).
2. Look at what's going out: the commits, any migration, any new config value. Set new config values first. A new secret is the user's decision.
3. Know the way back: the last good commit or release, and the rollback command. Check that the migration is safe with the old code (see below).
4. Risky migration? Take a database backup or snapshot first.
5. Staging first, if the project has one: deploy, then run a quick smoke test.
6. Production: run the migration, deploy the code.
7. Health check:
   - the health URL and the main page answer 200;
   - the key API routes answer correctly;
   - one real user flow works (log in, open the main screen);
   - the error log is quiet for a few minutes.
8. Healthy: `tk done <id>` and push. Not healthy: roll back at once, set the ticket back to in-progress and log what happened. Tell the user only if the rollback fails.

In a team, you don't run these commands. Send a release job with "GO: yes" to a chore Worker (a complicated deploy, as your team rules define it: a Sonnet Worker), with the exact deploy, health-check and rollback commands from the runbook. Read only its short report. Steps 2 to 4 (what goes out, the way back, the backup decision) stay yours. Solo, you do it all.

## Migrations that can roll back
- The database change must work with both the old and the new code, so the code can be rolled back alone: add things first, remove them in a later release.
- Never drop or rename something in the same release that stops using it.
- A migration that destroys data needs the user's yes.

## No downtime
- Start the new version, check that it's healthy, then move traffic to it (rolling or blue-green), and let the old one finish its requests.
- The app shuts down gracefully: it stops taking new requests and finishes the open ones.

## Environments and config
- Development, staging and production run the same code and the same kind of services. They differ only in config.
- Config comes from environment variables. `.env` files are never committed; `.env.example` lists every name.
- Build once per commit, and deploy the same build to each environment.

## Containers (when the project uses them)
- A multi-stage Dockerfile, a small pinned base image, a non-root user, a health check.
- Only what the app needs at run time goes into the final image. No secrets in it.

## Monitoring
- An outside uptime check on the health URL.
- Error tracking for the back end and the front end.
- Logs in one place, with the request id.
- Charts for the basics: request rate, error rate, response time, CPU, memory, disk.
- Alerts only for things a person must act on. Too many alerts teach people to ignore them.

## Backups
- Automatic database backups, kept in a second place, with a tested restore.
- After a restore test, note the date in the runbook.

## Speed and cost
- Long cache times for static files with hashed names; compression on; a CDN for images and static files when the product has one.
- Anything that adds cost (a bigger server, a new paid service) is the user's decision. So are DNS changes.

## Git
- Never force-push to main. Never rewrite published history.
- Optional but useful: tag each production release (`git tag release-YYYYMMDD-N`), so rollback targets are easy to find.

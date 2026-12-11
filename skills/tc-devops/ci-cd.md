# CI/CD setup

Use the CI system the project already has. If it has none and the code is on GitHub, use GitHub Actions. Keep the pipeline simple: everyone must be able to read it in a minute.

## Pipeline stages (in this order, stop at the first failure)
1. Install, with the package cache turned on.
2. Lint and format check.
3. Type check.
4. Tests (unit, then integration with a test database service).
5. Build.
6. Security scan: packages and secrets (see tc-security).
7. Deploy, only from the main branch, only when every stage before it passed.

## Rules
- Run stages 1 to 6 on every push and pull request. Keep them under about 10 minutes: cache, run jobs side by side, and run only what a change can affect.
- Pin the versions of the language, the tools and the CI actions.
- Secrets live in the CI system's secret store, limited to the deploy job. Never print them.
- The deploy job uses the same commands as `docs/deploy.md`, and ends with the health check. A failed health check fails the job and triggers the rollback command.
- Only one deploy to an environment at a time.
- Build one artifact or image per commit, tagged with the commit hash, and deploy that same artifact everywhere.
- Protect the main branch: the checks must pass before a merge.

## Minimal GitHub Actions shape
```yaml
name: ci
on: [push, pull_request]
jobs:
  check:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
        with: { node-version-file: .nvmrc, cache: npm }
      - run: npm ci
      - run: npm run lint
      - run: npm run typecheck
      - run: npm test
      - run: npm run build
      - run: npm audit --audit-level=high
  deploy:
    needs: check
    if: github.ref == 'refs/heads/main' && github.event_name == 'push'
    runs-on: ubuntu-latest
    concurrency: production
    steps:
      - uses: actions/checkout@v4
      - run: ./scripts/deploy.sh
        env:
          DEPLOY_TOKEN: ${{ secrets.DEPLOY_TOKEN }}
      - run: ./scripts/health-check.sh
```
Change the commands to the project's own (from `tickets/project-rules.md`). Check the current major version of each action before you pin it.

## Who writes it
You design the pipeline and write the file, because a mistake here can leak a secret or deploy broken code. A Worker can test it: push a branch, read the run, and report the failing step.

# claude-teamcode

A team setup for Claude Code. One strong model is the Manager. Cheaper models are the Workers. All work runs through tickets.

Prefer one model and no Workers? See [Solo Manager](#solo-manager).

## Install

Paste this into Claude Code:

```
Clone https://github.com/khoaofgod/claude-teamcode, read its README.md, and follow "Install steps for the agent" exactly.
```

To update later, pull the repo and run `bash install.sh` again (solo: `bash install.sh solo`). Your Worker types and your CLAUDE.md stay as they are.

## How it works

- **The Manager** is the main chat, on a frontier model (for example Opus at xhigh). It talks with you, plans, designs and builds all UI, writes the tickets, reviews every change, runs the security check, commits and decides what to deploy. It asks you only about important things: money, data loss, secrets, big product changes.
- **Workers** are sub-agents on cheaper models. They follow a ticket's Steps exactly: back-end code, images, all testing, deploys, exploring code. They never design and never commit.
- **A ticket** is a small file with exact Steps, so a weak model can build it right. The `tk` tool keeps the tickets and the board, so no model spends tokens editing them by hand.
- **Skills** hold the deep knowledge (design, security, DevOps and more). Each one loads only when it's needed, which keeps every session cheap.
- **Cheap work stays cheap.** Most back-end code, testing, builds, deploys, exploring and images go to the cheapest model: Haiku at xhigh, or Sonnet at high when there is no Haiku. A complicated deploy (migration, new server, several services) goes to Sonnet. Expensive models are for hard code, UI/UX design, debugging, security, planning and review.
- **Cost check.** Before every job, the Manager compares the cost of a Worker (the ticket, the review, the Worker's tokens, a new Worker's start-up) with the cost of doing it itself. Small jobs stay with the Manager. Big, long or noisy jobs go to a Worker.
- **Re-use.** There are 10 Workers at most. The Manager gives a job to an idle Worker before it starts a new one, so that Worker's knowledge and cache are used again.

The flow: wish → brief → tickets → UI (Manager) → build (Worker) → review (Manager) → test (another Worker) → security check (Manager) → commit → deploy (Worker) → done.

## What's in this repo

| Path | Installed to | What it is |
|---|---|---|
| `rules/team-manager.md` | `~/.claude/team-manager.md` | The Manager's rules, loaded in every session |
| `rules/solo-manager.md` | `~/.claude/solo-manager.md` | The solo Manager's rules (`install.sh solo` only) |
| `agents/worker.template.md` | `~/.claude/teamcode/` | The template for a Worker type |
| `make-worker.sh` | `~/.claude/teamcode/` | Creates a Worker type from a model and a reasoning level |
| `tk` | `~/.claude/tk` | The ticket tool: tickets, statuses, board, commits |
| `install.sh` | (runs from the repo) | Copies everything into place |
| `skills/tc-*` | `~/.claude/skills/` | The 11 skills below |

### Skills

| Skill | Role | Used by | What it covers |
|---|---|---|---|
| `tc-requirements` | Business systems analyst | Manager | Turn a wish into a short brief: roles, stories, flows, data, rules, reports |
| `tc-enterprise` | Enterprise developer | Manager | Layers, API and database design, permissions, audit, integrations, safe change |
| `tc-task` | Task planning | Manager | Split work and write tickets that lead a weak Worker step by step |
| `tc-design` | UI/UX designer | Manager | Design direction, pro colors, fonts, layout, hero, backgrounds, animation, charts |
| `tc-review` | Code reviewer | Manager | Review a change against its ticket with few tokens |
| `tc-debug` | Software developer | Manager | Reproduce, find the root cause, fix with a test |
| `tc-security` | Security | Manager | The security check for every ticket, plus server and system security |
| `tc-devops` | DevOps | Manager | Deploy, health check, rollback, migrations, CI/CD, monitoring, backups |
| `tc-code` | Software developer | Workers | Coding standards for building from a ticket |
| `tc-test` | Tester | Workers | Test someone else's work and try to break it |
| `tc-images` | Image finder | Workers | Find, pick, crop and save free images |

### Tickets

Each project gets a `tickets/` folder the first time it's needed:
- `tickets/board.md`: today's summary, then Todo, In progress, Testing, Security check, Waiting human and the latest 6 Done. `tk` rebuilds it on every change.
- `tickets/T-0001.md`, `T-0002.md`, ...: one file per ticket, with its plan, its log and its commit.
- `tickets/project-rules.md`: the project facts every Worker reads once (stack, commands, style).
- `tickets/briefs/`: short briefs for bigger features.

`tk` commands, run from the project root: `tk new`, `tk set`, `tk resume`, `tk log`, `tk commit`, `tk done`, `tk board`. The script's header comments explain each one.

## Install steps for the agent

Do these in order. Use the scripts; don't write by hand what a script creates.

**1. Ask the user one question, and wait for the answer:**

"Which Workers do you want? List as many as you like as `model level`, cheapest first. Example: `haiku xhigh, sonnet high, @router/deepseek high`."

- Any model name works: an alias (`haiku`, `sonnet`, `opus`), a full model id, or a router or gateway name such as `@router/deepseek`. Use it exactly as the user typed it.
- Levels: `low`, `medium`, `high`, `xhigh`, `max`. No level given: use `high`. Level `auto`: create that model at `medium`, `high` and `xhigh`.
- The user may add a note about what a Worker is for ("deepseek high, for tests only"). Keep the note for step 6.

**2. Check the version.** `claude --version` must be v2.1.271 or newer. If it's older, stop and tell the user to update.

**3. Run `bash install.sh`** from this repo. It copies the files into `~/.claude` (or `$CLAUDE_CONFIG_DIR`), and moves files from older versions of this setup into `~/.claude/teamcode/backup/`. No bash on this system? Copy the files by hand as the table above shows.

**4. Create the Worker types.** Testing and deploys use the cheapest model in the list, at `xhigh` for Haiku and `high` for any other model. If the list has no such type, create it too (only Opus or Fable listed: add `sonnet high`). First `~/.claude/teamcode/make-worker.sh --clear`. Then once per Worker:

```
~/.claude/teamcode/make-worker.sh "<model>" <level>
```

Each call writes `~/.claude/agents/worker-<model>-<level>.md` and prints the type and its name, for example `worker-haiku-xhigh · Haiku - Xhigh`.

**5. Merge these keys into `~/.claude/settings.json`.** Keep every other setting.

```json
{
  "model": "opus",
  "env": {
    "CLAUDE_CODE_SUBAGENT_MODEL": "<the first Worker model>",
    "CLAUDE_CODE_MAX_CONCURRENT_SUBAGENTS": "10",
    "CLAUDE_CODE_PROMPT_CACHE_TTL": "1h",
    "CLAUDE_CODE_SUBAGENT_PROMPT_CACHE_TTL": "1h",
    "CLAUDE_CODE_FORK_SUBAGENT": "0"
  }
}
```

- `model` is the Manager's model. Use `opus` unless the user asked for another one.
- Set the Manager's reasoning level to xhigh. A top-level `effortLevel` is ignored for current models, so tell the user to type `/effort xhigh` once and press Enter, which saves it for that model.
- Don't set `CLAUDE_CODE_SUBAGENT_MODEL_FORCE` or `CLAUDE_CODE_EFFORT_LEVEL`. They would override every Worker type.
- Don't add permission rules, and don't limit commands. Remove the `Agent(fork)` deny rule if an older version of this setup added it.

**6. Edit `~/.claude/CLAUDE.md`.** Create it if it doesn't exist, and keep what's already there. Remove lines that older versions of this setup added (`@~/.claude/team-tickets.md`, `@~/.claude/team-design.md`, and an old "Worker setup" block). Then make sure it has this, with one line per Worker type from step 4, cheapest first:

```
@~/.claude/team-manager.md

## Worker types (cheapest first. To change them, say "change worker setup")
- worker-haiku-xhigh · "Haiku - Xhigh" · use for: most back-end code, all tests, builds, deploys, explore, images
- worker-sonnet-high · "Sonnet - High" · use for: hard code, complicated deploys
```

For "use for", write the user's note if they gave one. Otherwise the cheapest type gets all tests, builds and deploys, and the strongest gets hard code and complicated deploys. If a model may not be able to see pictures, add "no images jobs".

**7. Save this to your memory:**
- The team setup from claude-teamcode is installed. The main chat is the Manager and follows `~/.claude/team-manager.md`.
- The Worker types the user chose, and that Workers are named "<Model> - <Level> - Worker <n>", 10 at most, and re-used before a new one is started.
- All ticket and board changes go through `~/.claude/tk`. Every done ticket has a commit.
- Design standard: top-studio quality, never AI-looking, phone first. Every page has a clear meaning, a hero section, images, animation and a phone layout, with no color gradients. Every page with numbers or records has animated charts with a heartbeat. Admin data pages have search, filters, summary, edit and soft delete with restore. Every feature has an API and MCP tools, and is secure. The strongest model (Opus or Fable) designs.
- Agents that this setup didn't create keep their own model and settings.

**8. Check it works, and keep the report short:**
1. List the files you created or changed, one line each. Don't print their contents.
2. Test `tk` in a new temp folder, then delete the folder: `git init`, `~/.claude/tk new "Test" </dev/null`, `tk set T-0001 in-progress Manager`, `tk log T-0001 "hello"`, `tk commit T-0001 "test" <one small file>`, `tk done T-0001`, `tk board`. If a command fails on this system, fix the script and say what you changed.
3. Start one Worker of each type with this job: "NEW JOB: explore: list the top-level folders here and your tools. 5 lines at most." Name each one by the name rule.
4. Send the first Worker a second job with SendMessage: "NEW JOB: explore: which job number is this for you?"
5. Report in a few lines: which types started, any type whose model was refused or replaced, that the second job went to the same agent, and that no extra Worker was started.
6. Tell the user to restart Claude Code once, so the new settings load.

## Use it

After the install, just say what you want. The Manager writes the tickets and runs the team.
- "Show me the board" prints `tickets/board.md`.
- "Change worker setup" lets you pick new Worker types.

## Solo Manager

The same tickets and skills, with no Workers. The Manager does everything itself: plans, designs, builds, tests, reviews, checks security, commits and deploys.

- It works through the tickets one by one and doesn't stop until each is done or waiting for your answer.
- Ask for more at any time. It adds new tickets to the queue, finishes the current one, then takes the new ones.
- A new session reads the board and continues where the last one stopped.

Use it for small projects, or when one strong model is all you want. The team version spends less on big jobs, and has a second pair of eyes for tests.

### Install

Paste this into Claude Code:

```
Clone https://github.com/khoaofgod/claude-teamcode, read its README.md, and follow "Solo install steps for the agent" exactly.
```

### Solo install steps for the agent

1. Run `bash install.sh solo` from this repo. It copies `tk`, `solo-manager.md` and the skills into `~/.claude` (or `$CLAUDE_CONFIG_DIR`). No bash? Copy `tk`, `rules/solo-manager.md` and `skills/tc-*` by hand.
2. Edit `~/.claude/CLAUDE.md` (create it if needed, keep what's there). Add `@~/.claude/solo-manager.md`. Remove `@~/.claude/team-manager.md` and the "Worker types" block if they're there: only one of the two versions can be active.
3. Leave `~/.claude/settings.json` as it is, unless the user asks for a certain model.
4. Save to your memory: the solo setup from claude-teamcode is installed; the main chat follows `~/.claude/solo-manager.md`, does all work itself and starts no Workers; all ticket changes go through `~/.claude/tk`. Remove an older memory about the team setup.
5. Test `tk` in a new temp folder as in step 8.2 of the team install, then delete the folder.
6. List what you changed, and tell the user to restart Claude Code.

To go back to the team, follow [Install steps for the agent](#install-steps-for-the-agent).

## Other coding agents

Everything here is plain Markdown and bash, so any coding agent can use the same method:
- Give `rules/team-manager.md` to the lead agent as its rules.
- Give the body of `agents/worker.template.md` to each cheaper sub-agent.
- Load a file from `skills/` when its description fits the work at hand.
- Run `tk` for tickets and the board.
- With one agent only, give it `rules/solo-manager.md` instead.

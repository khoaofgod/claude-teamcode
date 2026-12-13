---
name: tc-requirements
description: Business systems analysis for the Manager - turn a wish into a short brief with roles, user stories, flows, data, business rules, screens, reports and acceptance lines. Load before planning any new feature, any unclear request, or anything that touches several roles or kinds of data.
---

# Requirements (the analyst's job)

A wish from the user is usually one sentence. Your job is to find everything that sentence leaves out, decide it, and write it down briefly, before any ticket exists. A missed rule found now costs one line. Found after the build, it costs a whole ticket.

## Steps
1. Understand the wish: who needs it, what they want to do, why, and how we'll know it works.
2. Learn what exists. Send an explore job: "explore: what do we already have for <topic>? Routes, tables and screens, with file:line." Build on it; don't duplicate it.
3. Decide the gaps yourself with the checklist below. Pick the simple, safe default. Ask the user only about things on your "ask only" list.
4. Write the brief at `tickets/briefs/<feature>.md`, 40 lines at most, in the format below.
5. Turn it into tickets (tc-task). Every story lands in a ticket. Every business rule and acceptance line becomes a Tests line.

## Brief format
```
# <Feature>
Goal: <who can do what, and why it matters>
Success: <the number or sign that shows it works>
Roles: <role: what they can do> (one line per role)
Stories:
- As a <role>, I can <action>, so that <benefit>.
Flow:
1. <the main path, step by step>
Alt: <other paths and errors, as `case -> what happens`>
Data: <entity: field (type, required?, rule)>
Rules:
- BR-1: <business rule, with exact numbers>
Screens: <screen: purpose · main action · data shown>
Reports: <the numbers and charts admins and users need to see>
Quality: <speed, security, privacy, languages, accessibility>
Out of scope: <what we are not building now>
Assumptions: <decisions you made, so the user can spot a wrong one>
Accept:
- Given <state>, when <action>, then <result>.
```

## Gap checklist
Go through this for every feature. Each item that applies needs a decision in the brief.
- Permissions: who can see, create, edit, delete, approve? What does everyone else see?
- Empty and first-time states: what shows before there is any data?
- Limits: maximum length, size, count, rate. What happens at the limit?
- Validation: required fields, formats, duplicates.
- Delete: soft first. Who can restore or purge, and after how long? What happens to linked data?
- History: do we need to know who changed what, and when?
- Two people at once: who wins when both edit the same thing?
- Notifications: who is told, how, and when?
- Time: time zones, deadlines, repeating events.
- Money: currency, rounding, refunds, tax.
- Languages: which ones? Where does the translated text come from?
- Existing data: does old data need to be moved or filled in?
- Import and export: CSV, PDF?
- API and MCP: which tools does this feature add, and who may call them?
- Lists: search, filter, sort and paging.
- Errors: what does the person see, and what can they do next?
- Reports: which numbers prove the feature works? These become the charts on the admin page.
- Mobile: does every step work on a phone?
- Privacy and law: personal data, consent, how long data is kept, accessibility rules.

## Keep it cheap
- The brief is a scan-able list, not a document. No introductions, no repeated points.
- A small change with an obvious meaning needs no brief. Write the ticket.
- In your final report, mention an Assumption only if it could surprise the user.

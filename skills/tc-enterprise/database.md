# Database design rules

Follow the project's existing schema style first. Use these rules where it has none.

## Tables and columns
- One naming style for the whole schema (follow the project; snake_case, plural table names otherwise).
- Every table has a primary key (`id`), `created_at` and `updated_at`.
- Columns are NOT NULL unless empty has a real meaning. Give a default where one makes sense.
- Use the right type: timestamps with time zone, decimals or whole minor units for money, booleans for yes/no, an enum or a lookup table for a fixed list.
- Every link between tables is a foreign key with a chosen delete rule (restrict, cascade or set null). Write the choice in the ticket.
- Add unique keys for things that must be unique (email per organization, one active plan per account). The app check alone isn't enough when two requests arrive together.
- If the system serves several organizations, every table has the organization id, and it is the first column of the main indexes.

## Deleting
- Soft delete first: `deleted_at` and `deleted_by`, plus a restore action. Every query filters deleted rows out, and unique keys must still work.
- Hard delete only for throwaway data (sessions, cache, temp files), for legal erasure, or as a confirmed, audited purge of rows already soft-deleted.
- Deleting real user data in bulk is the user's decision. Ask first.

## Indexes
- Index every foreign key, and every column set that a real screen filters or sorts by.
- For a filter plus a sort, one combined index in that order.
- Don't add indexes "just in case". Each one slows down writes.

## Queries
- Always use parameters. Never join user input into SQL.
- Select only the columns you need. Page every list.
- No query in a loop: use a join, an `IN (...)` or a batch.
- Put writes that belong together in one transaction, and keep transactions short.

## Migrations
- One migration per ticket, made with the project's tool, with a down step when the tool supports it.
- A migration must be safe while the old code is still running. So:
  1. Release 1: add the new table or column (nullable or with a default). Old code ignores it.
  2. Release 2: the code writes and reads the new shape. Fill old rows in small batches.
  3. Release 3: remove the old column, once nothing reads it.
- Never rename or drop a column and change the code in the same release.
- On a big table, build indexes without locking writes (for example `CREATE INDEX CONCURRENTLY` in PostgreSQL).
- Take a backup or snapshot before a risky migration.
- A migration that destroys data (drop, delete, type change that loses values) needs the user's yes.

## In the ticket
The Contract lists each table and column with its type, null rule, default, keys and indexes. A Step names the migration file. An Edge case says what happens to existing rows.

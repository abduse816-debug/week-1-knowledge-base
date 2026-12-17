# Week 1 Knowledge Base API Database

PostgreSQL database foundation for a Knowledge Base / Support Docs API. This project covers relational design, SQL, sample data, query analysis, and a Python connection script.

## Project structure

- `database/schema.sql` — five-table PostgreSQL schema and constraints
- `database/seed.sql` — sample data (5 users, 5 categories, 10 tags, 20 documents)
- `database/queries.sql` — five analytical queries
- `database/indexes.sql` — category lookup index
- `docs/erd.mmd` — Mermaid ERD source
- `scripts/connect_db.py` — Python database connection example

## Requirements

- PostgreSQL 19 (or a compatible PostgreSQL release)
- Python 3.10 or newer

## Setup on Windows (PowerShell)

From the project root, create and activate a virtual environment and install dependencies:

```powershell
py -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install -r requirements.txt
```

Copy `.env.example` to `.env` and set your local PostgreSQL values. Keep `.env` private; it is excluded by `.gitignore`.

```text
DB_HOST=localhost
DB_PORT=5432
DB_NAME=knowledge_base
DB_USER=postgres
DB_PASSWORD=your_local_password
```

Create the project database once:

```powershell
psql -U postgres -d postgres -c "CREATE DATABASE knowledge_base;"
```

If `psql` is not on PATH, use its full path, for example `& 'C:\Program Files\PostgreSQL\19\bin\psql.exe' ...`.

Load the schema and sample data from the project root:

```powershell
psql -U postgres -d knowledge_base -f database/schema.sql
psql -U postgres -d knowledge_base -f database/seed.sql
```

Run the analytical queries or index script:

```powershell
psql -U postgres -d knowledge_base -f database/queries.sql
psql -U postgres -d knowledge_base -f database/indexes.sql
```

The schema and seed files are intended for a fresh database. Recreate or empty the database before loading them a second time.

## ERD and database design

The ERD is in [`docs/erd.mmd`](docs/erd.mmd). It shows users, documents, categories, tags, and the `document_tags` junction table. A user can create many documents; a category can contain many documents; documents and tags have a many-to-many relationship. `category_id` is nullable to allow uncategorized documents. The junction table uses a composite primary key to prevent duplicate document/tag assignments.

### How the relationships work

Each document stores the ID of the user who wrote it in `user_id`, and optionally the ID of its category in `category_id`. These foreign keys point to rows in `users` and `categories`, so author and category details are stored once and referenced when needed.

Documents and tags are many-to-many: a document can have several tags, and the same tag can label several documents. `document_tags` stores one row for each document/tag pair. Its combined primary key prevents the same tag from being attached to the same document more than once.

### Why this design is normalized

The tables separate distinct kinds of information: users, categories, documents, and tags. A document keeps references to its author and category instead of repeating their names. Tag names live once in `tags`, while `document_tags` holds only the associations. This reduces duplicated values and helps the design follow Third Normal Form (3NF): each table describes one kind of thing, and non-key details depend on that table's key.

## Analytical queries

`database/queries.sql` contains five examples: documents per user, documents per category, tag usage, users with more than three documents (using `HAVING`), and published documents per tag.

## Index analysis

Query analyzed:

```sql
EXPLAIN
SELECT *
FROM documents
WHERE category_id = 1;
```

Before adding `idx_documents_category_id`, PostgreSQL used a sequential scan with estimated cost `0.00..11.62`. After adding the index and running `ANALYZE documents`, PostgreSQL still chose a sequential scan, with estimated cost `0.00..1.25` and 4 estimated matching rows. With only 20 documents, scanning the table is cheaper. The index is available for larger tables, but this small dataset did not demonstrate an index scan or measured speed improvement.
Before the index:

```text
Seq Scan on documents  (cost=0.00..11.62 rows=1 width=589)
  Filter: (category_id = 1)
```

After the index and `ANALYZE documents`:

```text
Seq Scan on documents  (cost=0.00..1.25 rows=4 width=118)
  Filter: (category_id = 1)
```

## Run the Python script

After setting `.env` and loading the schema and seed data, activate the environment and run:

```powershell
.\.venv\Scripts\Activate.ps1
python scripts/connect_db.py
```

The script loads settings from `.env`, counts documents per user, prints results, handles database errors, and closes the connection.

## Soft deletes

A document is soft-deleted by setting `deleted_at`; its row remains in the database:

```sql
UPDATE documents
SET deleted_at = CURRENT_TIMESTAMP
WHERE id = 1;
```

To show only active documents:

```sql
SELECT id, title
FROM documents
WHERE deleted_at IS NULL;
```

## Stretch task status

The optional soft-delete column is included in the schema. The automatic `updated_at` trigger is not implemented.


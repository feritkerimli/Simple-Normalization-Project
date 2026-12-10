# Student Course Registration – Simple Normalization(SQL) Project

The university's Registration Office kept all of its data in one large spreadsheet.
In this project, that spreadsheet is normalized step by step up to 3NF and turned
into a relational database. The project includes an ER diagram, the schema, sample
data and queries.

## Author

- **Name:** Farid Karimli
- **Group ID:** M666tr7
- **Subject:** Data engineering with Python

## DBMS

PostgreSQL 19

## Repository structure

| File | Description |
|---|---|
| `README.md` | Project information |
| `normalization.pdf` | Part 1 – anomalies, 1NF, 2NF, 3NF |
| `er_diagram.drawio.png` | Part 2 – ER diagram of the final 3NF design(.png) |
| `er_diagram.drawio` | Part 2 – ER diagram of the final 3NF design(.drawio) |
| `schema.sql` | Part 3 – table creation |
| `data.sql` | Part 4 – sample data |
| `queries.sql` | Part 5 – queries Q1–Q12 |
| `normalization.sql` | Not necessary! Just a rough draft where I’ve worked through the steps for myself |


## How to run

Run the files **in this order**:

1. `schema.sql` – creates the tables (drops the old ones first)
2. `data.sql` – fills the tables with sample data
3. `queries.sql` – runs the queries

### PostgreSQL

```bash
createdb course_registration
psql -d course_registration -f schema.sql
psql -d course_registration -f data.sql
psql -d course_registration -f queries.sql
```
(Not necessary you can also use tools like pgAdmin or DBeaver)

## Note

Q11 (UPDATE) and Q12 (DELETE) in `queries.sql` change the data. To test the queries
again, re-run `schema.sql` and `data.sql` first.
# CodeJudge Database System — Part 1

## Overview

This repository contains the solution for Part 1 of the CodeJudge SQL & DBMS assignment.

The objective of this part was to analyze the raw CSV dataset and redesign it into a clean relational database schema using DBMS concepts such as:

* entities and relationships
* primary and foreign keys
* candidate and alternate keys
* normalization
* constraints
* relational schema design

---

# Repository Files

| File                        | Purpose                                                                               |
| --------------------------- | ------------------------------------------------------------------------------------- |
| `schema.sql`                | Contains SQL DDL statements for the final relational schema                           |
| `schema_explanation.md`     | Explains all tables, relationships, and important columns                             |
| `keys_and_relationships.md` | Describes primary keys, foreign keys, candidate keys, composite keys, and constraints |
| `normalization_notes.md`    | Discusses normalization decisions and redundancy analysis                             |
| `assumptions.md`            | Lists assumptions made during schema design                                           |
| `erd.png`                   | ERD / relationship diagram                                                            |
| `dataset/`                  | Contains raw dataset files                                                            |

---

# Tools Used

* SQLite
* VS Code
* SQLite Viewer Extension
* Markdown
* GitHub

---

# Design Approach

The raw CSV files were first treated as staging/import data.

A cleaner normalized schema was then designed with:

* proper primary keys
* foreign key relationships
* UNIQUE constraints
* CHECK constraints
* normalization improvements

The final design approximately follows:

* First Normal Form (1NF)
* Second Normal Form (2NF)
* Third Normal Form (3NF)

---

# Main Entities

The main entities included:

* students
* batches
* courses
* enrollments
* problems
* contests
* submissions
* test cases
* attendance
* plagiarism flags
* regrade requests

---

# Notes

The raw dataset may contain inconsistent or incomplete records because it was intentionally designed for SQL auditing and DBMS exercises.

# Normalization Notes

## Introduction

The raw CodeJudge dataset was initially imported from CSV files into staging-style tables. The raw schema lacked relational constraints, normalization rules, and integrity enforcement. A cleaner relational schema was designed to improve consistency, reduce redundancy, and enforce database integrity.

---

# Examples of Redundant or Repeated Data

## 1. Course Information Repetition

In the raw dataset, course-related information appears repeatedly across tables such as:

* enrollments
* problems
* contests
* sessions

Instead of storing course details repeatedly, a separate `courses` table was maintained and linked using `course_id`.

---

## 2. Student Information Repetition

Student-related data appears in:

* enrollments
* submissions
* attendance
* regrade_requests

Using a dedicated `students` table prevents repeated storage of student details such as name, email, and batch information.

---

## 3. Problem Information Repetition

Programming problem information is referenced in:

* submissions
* contest_problems
* test_cases

Separating problems into a dedicated `problems` table reduces duplication and improves maintainability.

---

# Examples of Improved Design Through Separation

## 1. Contest Problems Mapping Table

A separate `contest_problems` table was created because:

* one contest can contain multiple problems
* one problem can appear in multiple contests

This represents a many-to-many relationship and improves normalization.

---

## 2. Enrollment Mapping Table

A separate `enrollments` table was used because:

* one student can enroll in many courses
* one course can contain many students

This avoids repeated data and supports proper relational modeling.

---

# Functional Dependencies

## 1. Student Dependency

```text id="lt8yy2"
student_id → roll_number, full_name, email, batch_id
```

The `student_id` uniquely determines all student-related attributes.

---

## 2. Problem Dependency

```text id="d9a8nl"
problem_id → title, difficulty, max_score, course_id
```

The `problem_id` uniquely determines all problem-related attributes.

---

# Partial Dependency Example

In the `contest_problems` table:

```text id="ajg3q8"
(contest_id, problem_id) → problem_order
```

The table uses a composite key because both columns together uniquely identify a contest-problem mapping.

---

# First Normal Form (1NF)

The final schema satisfies 1NF because:

* all columns contain atomic values
* there are no repeating groups
* each row is uniquely identifiable

---

# Second Normal Form (2NF)

The schema satisfies 2NF because:

* non-key attributes fully depend on the entire primary key
* mapping tables avoid partial dependency issues

---

# Third Normal Form (3NF)

The schema approximately satisfies 3NF because:

* transitive dependencies were minimized
* separate entity tables were created for students, courses, batches, contests, and problems
* non-key attributes depend mainly on primary keys

---

# Trade-offs in Design

Some practical trade-offs were made:

* certain status fields were kept as TEXT for flexibility
* raw staging tables were preserved for import and audit purposes
* not every attribute was heavily decomposed to avoid over-normalization and excessive joins

The final schema balances normalization, readability, and practical usability.

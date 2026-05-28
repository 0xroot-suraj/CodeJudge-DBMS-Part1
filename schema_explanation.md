# Schema Explanation

## Introduction

The CodeJudge platform is an online coding practice and evaluation system used for managing students, courses, coding contests, submissions, test cases, attendance, and administrative operations.

The raw CSV files were analyzed and converted into a cleaner relational database schema with proper keys and constraints.

---

# Batches Table

The `batches` table stores academic batch or cohort information.

Important columns:

* `batch_id` uniquely identifies each batch
* `batch_code` stores a readable batch identifier
* `program` stores the academic program name
* `batch_status` stores whether the batch is active or completed

Relationships:

* connected to students using `batch_id`

---

# Courses Table

The `courses` table stores all course information.

Important columns:

* `course_id` uniquely identifies a course
* `course_code` stores a readable course code
* `credit_hours` stores course credit value

Relationships:

* connected to enrollments
* connected to contests
* connected to sessions
* connected to problems

---

# Students Table

The `students` table stores student master data.

Important columns:

* `student_id` uniquely identifies a student
* `roll_number` stores institutional roll number
* `email` stores student email
* `batch_id` links students to batches

Relationships:

* connected to enrollments
* connected to submissions
* connected to attendance
* connected to regrade requests

---

# Enrollments Table

The `enrollments` table stores student-course enrollment records.

Important columns:

* `enrollment_id` uniquely identifies an enrollment
* `student_id` links to students
* `course_id` links to courses

The table resolves the many-to-many relationship between students and courses.

---

# Problems Table

The `problems` table stores programming problem information.

Important columns:

* `problem_id` uniquely identifies a problem
* `problem_code` stores readable problem code
* `course_id` links the problem to a course

Relationships:

* connected to test cases
* connected to submissions
* connected to contests through contest_problems

---

# Test Cases Table

The `test_cases` table stores automated evaluation test cases for programming problems.

Important columns:

* `test_case_id` uniquely identifies a test case
* `problem_id` links to problems
* `case_no` stores sequence number inside a problem

---

# Contests Table

The `contests` table stores coding contest information.

Important columns:

* `contest_id` uniquely identifies contests
* `course_id` links contests to courses

Relationships:

* connected to contest_problems
* connected to submissions

---

# Contest Problems Table

The `contest_problems` table maps contests and problems.

This table handles the many-to-many relationship between contests and problems.

Composite key:

* (`contest_id`, `problem_id`)

---

# Submissions Table

The `submissions` table stores code submissions made by students.

Important columns:

* `submission_id` uniquely identifies submissions
* `student_id` links to students
* `problem_id` links to problems
* `contest_id` optionally links submissions to contests

Relationships:

* connected to test_results
* connected to plagiarism_flags
* connected to regrade_requests

---

# Test Results Table

The `test_results` table stores execution results for each test case.

Important columns:

* `result_id` uniquely identifies test execution results
* `submission_id` links to submissions
* `test_case_id` links to test cases

---

# Sessions Table

The `sessions` table stores lecture, lab, or tutorial session information.

Relationships:

* connected to attendance records

---

# Attendance Table

The `attendance` table stores student attendance for sessions.

Important columns:

* `attendance_id`
* `session_id`
* `student_id`

The table prevents duplicate attendance records using composite uniqueness constraints.

---

# Regrade Requests Table

The `regrade_requests` table stores requests raised by students for reevaluation of submissions.

Relationships:

* linked to submissions
* linked to students

---

# Plagiarism Flags Table

The `plagiarism_flags` table stores similarity detection and plagiarism review records between submissions.

Relationships:

* linked to submissions using submission references

---

# Raw Student Import Table

The `raw_student_import` table acts as a staging/import table.

This table may contain incomplete or inconsistent data and is intentionally separated from the clean relational schema.

---

# Operation Requests Table

The `operation_requests` table stores administrative requests for update/delete operations.

This table is mainly useful for transaction and auditing exercises.

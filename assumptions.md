# Assumptions

* The raw CSV dataset was treated as a staging/import dataset rather than a finalized relational database.
* The original imported tables did not enforce relational integrity constraints such as primary keys or foreign keys.
* `student_id`, `course_id`, `problem_id`, `contest_id`, and similar identifier columns were assumed to uniquely identify records.
* `email`, `roll_number`, `course_code`, and `problem_code` were treated as candidate keys and expected to be unique in a clean design.
* Status-related fields such as `contest_status`, `enrollment_status`, and `request_status` were stored as TEXT values for flexibility.
* Attendance records were assumed to allow only one attendance entry per student per session.
* A student was assumed to enroll only once in the same course.
* A test case number (`case_no`) was assumed to be unique within a particular problem.
* Submission scores, runtime values, and awarded points were assumed to be non-negative.
* The `raw_student_import` table was intentionally preserved as a staging table for handling inconsistent or incomplete imported records.
* Some nullable fields from the raw dataset were converted to NOT NULL in the cleaned schema wherever logically necessary.
* The final schema was designed to balance normalization, readability, and practical usability without excessive over-normalization.

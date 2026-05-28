# Keys and Relationships

## Students

* Primary Key: `student_id`
* Candidate Keys: `roll_number`, `email`
* Alternate Keys: `roll_number`, `email`
* Foreign Key: `batch_id`
* NOT NULL: `full_name`, `email`, `batch_id`
* UNIQUE: `roll_number`, `email`

## Batches

* Primary Key: `batch_id`
* Candidate Key: `batch_code`
* Alternate Key: `batch_code`

## Courses

* Primary Key: `course_id`
* Candidate Key: `course_code`
* Alternate Key: `course_code`

## Enrollments

* Primary Key: `enrollment_id`
* Foreign Keys:

  * `student_id`
  * `course_id`
* Composite Unique Key:

  * (`student_id`, `course_id`)
* Reason:
  Prevents duplicate enrollment of the same student in the same course.

## Problems

* Primary Key: `problem_id`
* Foreign Key: `course_id`
* Candidate Key: `problem_code`

## Test Cases

* Primary Key: `test_case_id`
* Foreign Key: `problem_id`
* Composite Unique Key:

  * (`problem_id`, `case_no`)

## Contests

* Primary Key: `contest_id`
* Foreign Key: `course_id`

## Contest Problems

* Composite Primary Key:

  * (`contest_id`, `problem_id`)
* Foreign Keys:

  * `contest_id`
  * `problem_id`

## Submissions

* Primary Key: `submission_id`
* Foreign Keys:

  * `student_id`
  * `problem_id`
  * `contest_id`

## Test Results

* Primary Key: `result_id`
* Foreign Keys:

  * `submission_id`
  * `test_case_id`
* Composite Unique Key:

  * (`submission_id`, `test_case_id`)

## Attendance

* Primary Key: `attendance_id`
* Foreign Keys:

  * `session_id`
  * `student_id`
* Composite Unique Key:

  * (`session_id`, `student_id`)

## Regrade Requests

* Primary Key: `request_id`
* Foreign Keys:

  * `submission_id`
  * `student_id`

## Plagiarism Flags

* Primary Key: `flag_id`
* Foreign Keys:

  * `submission_id`
  * `matched_submission_id`

```
```
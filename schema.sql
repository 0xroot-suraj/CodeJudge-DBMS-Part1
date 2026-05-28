CREATE TABLE batches (
    batch_id TEXT PRIMARY KEY,
    batch_code TEXT UNIQUE NOT NULL,
    program TEXT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    batch_status TEXT CHECK(batch_status IN ('active', 'completed', 'upcoming'))
);

CREATE TABLE courses (
    course_id TEXT PRIMARY KEY,
    course_code TEXT UNIQUE NOT NULL,
    course_title TEXT NOT NULL,
    course_status TEXT NOT NULL,
    credit_hours INTEGER CHECK(credit_hours > 0)
);

CREATE TABLE students (
    student_id TEXT PRIMARY KEY,
    roll_number TEXT UNIQUE NOT NULL,
    full_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    batch_id TEXT NOT NULL,
    admission_date DATE NOT NULL,
    enrollment_status TEXT NOT NULL,
    graduation_year INTEGER,
    
    FOREIGN KEY (batch_id)
    REFERENCES batches(batch_id)
);

CREATE TABLE enrollments (
    enrollment_id TEXT PRIMARY KEY,
    student_id TEXT NOT NULL,
    course_id TEXT NOT NULL,
    enrolled_on DATE NOT NULL,
    enrollment_status TEXT,
    final_grade TEXT,

    FOREIGN KEY (student_id)
    REFERENCES students(student_id),

    FOREIGN KEY (course_id)
    REFERENCES courses(course_id),

    UNIQUE(student_id, course_id)
);

CREATE TABLE problems (
    problem_id TEXT PRIMARY KEY,
    course_id TEXT NOT NULL,
    problem_code TEXT UNIQUE NOT NULL,
    title TEXT NOT NULL,
    difficulty TEXT,
    max_score INTEGER CHECK(max_score >= 0),
    created_at DATETIME,
    is_active BOOLEAN,

    FOREIGN KEY (course_id)
    REFERENCES courses(course_id)
);

CREATE TABLE test_cases (
    test_case_id TEXT PRIMARY KEY,
    problem_id TEXT NOT NULL,
    case_no INTEGER NOT NULL,
    input_label TEXT,
    expected_output_label TEXT,
    points INTEGER CHECK(points >= 0),
    is_hidden BOOLEAN,

    FOREIGN KEY (problem_id)
    REFERENCES problems(problem_id),

    UNIQUE(problem_id, case_no)
);

CREATE TABLE contests (
    contest_id TEXT PRIMARY KEY,
    course_id TEXT NOT NULL,
    contest_title TEXT NOT NULL,
    start_time DATETIME,
    end_time DATETIME,
    contest_status TEXT,

    FOREIGN KEY (course_id)
    REFERENCES courses(course_id)
);

CREATE TABLE contest_problems (
    contest_id TEXT NOT NULL,
    problem_id TEXT NOT NULL,
    problem_order INTEGER,

    PRIMARY KEY (contest_id, problem_id),

    FOREIGN KEY (contest_id)
    REFERENCES contests(contest_id),

    FOREIGN KEY (problem_id)
    REFERENCES problems(problem_id)
);

CREATE TABLE submissions (
    submission_id TEXT PRIMARY KEY,
    student_id TEXT NOT NULL,
    problem_id TEXT NOT NULL,
    contest_id TEXT,
    language TEXT NOT NULL,
    submitted_at DATETIME NOT NULL,
    status TEXT,
    score REAL CHECK(score >= 0),
    runtime_ms INTEGER CHECK(runtime_ms >= 0),

    FOREIGN KEY (student_id)
    REFERENCES students(student_id),

    FOREIGN KEY (problem_id)
    REFERENCES problems(problem_id),

    FOREIGN KEY (contest_id)
    REFERENCES contests(contest_id)
);

CREATE TABLE test_results (
    result_id TEXT PRIMARY KEY,
    submission_id TEXT NOT NULL,
    test_case_id TEXT NOT NULL,
    result_status TEXT,
    runtime_ms INTEGER,
    memory_kb INTEGER,
    awarded_points REAL,

    FOREIGN KEY (submission_id)
    REFERENCES submissions(submission_id),

    FOREIGN KEY (test_case_id)
    REFERENCES test_cases(test_case_id),

    UNIQUE(submission_id, test_case_id)
);

CREATE TABLE sessions (
    session_id TEXT PRIMARY KEY,
    course_id TEXT NOT NULL,
    session_title TEXT,
    session_date DATE,
    session_type TEXT,

    FOREIGN KEY (course_id)
    REFERENCES courses(course_id)
);

CREATE TABLE attendance (
    attendance_id TEXT PRIMARY KEY,
    session_id TEXT NOT NULL,
    student_id TEXT NOT NULL,
    attendance_status TEXT,
    marked_at DATETIME,

    FOREIGN KEY (session_id)
    REFERENCES sessions(session_id),

    FOREIGN KEY (student_id)
    REFERENCES students(student_id),

    UNIQUE(session_id, student_id)
);

CREATE TABLE regrade_requests (
    request_id TEXT PRIMARY KEY,
    submission_id TEXT NOT NULL,
    student_id TEXT NOT NULL,
    requested_at DATETIME,
    reason TEXT,
    request_status TEXT,
    resolved_at DATETIME,

    FOREIGN KEY (submission_id)
    REFERENCES submissions(submission_id),

    FOREIGN KEY (student_id)
    REFERENCES students(student_id)
);

CREATE TABLE plagiarism_flags (
    flag_id TEXT PRIMARY KEY,
    submission_id TEXT NOT NULL,
    matched_submission_id TEXT NOT NULL,
    similarity_score REAL CHECK(similarity_score BETWEEN 0 AND 100),
    flag_status TEXT,
    created_at DATETIME,

    FOREIGN KEY (submission_id)
    REFERENCES submissions(submission_id),

    FOREIGN KEY (matched_submission_id)
    REFERENCES submissions(submission_id)
);

CREATE TABLE raw_student_import (
    raw_row_id TEXT PRIMARY KEY,
    roll_number TEXT,
    full_name TEXT,
    email TEXT,
    batch_code TEXT,
    admission_date DATE,
    import_status TEXT,
    import_notes TEXT
);

CREATE TABLE operation_requests (
    operation_id TEXT PRIMARY KEY,
    requested_by TEXT NOT NULL,
    operation_type TEXT NOT NULL,
    target_table TEXT NOT NULL,
    target_record_id TEXT NOT NULL,
    requested_at DATETIME,
    reason TEXT,
    approval_status TEXT,
    executed_at DATETIME
);
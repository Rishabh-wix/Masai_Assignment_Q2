-- =====================================================
-- CodeJudge SQL Query Assignment
-- queries.sql
-- =====================================================

PRAGMA foreign_keys = ON;

-- =====================================================
-- BASIC RETRIEVAL AND FILTERING
-- =====================================================

-- =====================================================
-- Query 1
-- Purpose:
-- List all active students with student ID name email
-- batch and admission date.
-- =====================================================

SELECT
    s.student_id,
    s.full_name,
    s.email,
    b.batch_code,
    s.admission_date
FROM students s
JOIN batches b
    ON s.batch_id = b.batch_id
WHERE s.enrollment_status = 'ACTIVE'
ORDER BY s.student_id;

-- =====================================================
-- Query 2
-- Purpose:
-- Find students whose email is missing or invalid.
-- =====================================================

SELECT
    student_id,
    full_name,
    email
FROM students
WHERE email IS NULL
   OR email NOT LIKE '%@%.%';

-- =====================================================
-- Query 3
-- Purpose:
-- List all problems with Easy or Medium difficulty.
-- =====================================================

SELECT
    problem_id,
    title,
    difficulty,
    max_score
FROM problems
WHERE difficulty IN ('EASY', 'MEDIUM')
ORDER BY difficulty, problem_id;

-- =====================================================
-- Query 4
-- Purpose:
-- Display latest 20 submissions based on timestamp.
-- =====================================================

SELECT
    submission_id,
    student_id,
    problem_id,
    submitted_at,
    status,
    score
FROM submissions
ORDER BY submitted_at DESC
LIMIT 20;

-- =====================================================
-- Query 5
-- Purpose:
-- Find submissions where the status is not successful.
-- =====================================================

SELECT
    submission_id,
    student_id,
    problem_id,
    status,
    score
FROM submissions
WHERE status <> 'ACCEPTED'
ORDER BY submitted_at DESC;

-- =====================================================
-- JOINS
-- =====================================================

-- =====================================================
-- Query 6
-- Purpose:
-- Display each submission with student name problem
-- title language status score and submitted time.
-- =====================================================

SELECT
    sub.submission_id,
    s.full_name,
    p.title AS problem_title,
    sub.language,
    sub.status,
    sub.score,
    sub.submitted_at
FROM submissions sub
JOIN students s
    ON sub.student_id = s.student_id
JOIN problems p
    ON sub.problem_id = p.problem_id
ORDER BY sub.submitted_at DESC;

-- =====================================================
-- Query 7
-- Purpose:
-- Display all students and their enrollments including
-- students not enrolled in any course.
-- =====================================================

SELECT
    s.student_id,
    s.full_name,
    c.course_title,
    e.enrollment_status
FROM students s
LEFT JOIN enrollments e
    ON s.student_id = e.student_id
LEFT JOIN courses c
    ON e.course_id = c.course_id
ORDER BY s.student_id;

-- =====================================================
-- Query 8
-- Purpose:
-- Display all courses with number of enrolled students.
-- =====================================================

SELECT
    c.course_id,
    c.course_title,
    COUNT(e.student_id) AS enrolled_students
FROM courses c
LEFT JOIN enrollments e
    ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_title
ORDER BY enrolled_students DESC;

-- =====================================================
-- Query 9
-- Purpose:
-- Display test-case results for each submission including
-- problem title and student name.
-- =====================================================

SELECT
    tr.result_id,
    s.full_name,
    p.title AS problem_title,
    tr.result_status,
    tr.awarded_points,
    tr.runtime_ms
FROM test_results tr
JOIN submissions sub
    ON tr.submission_id = sub.submission_id
JOIN students s
    ON sub.student_id = s.student_id
JOIN problems p
    ON sub.problem_id = p.problem_id
ORDER BY tr.result_id;

-- =====================================================
-- Query 10
-- Purpose:
-- Find students enrolled in a course but who have not
-- submitted any solution for that course.
-- =====================================================

SELECT DISTINCT
    s.student_id,
    s.full_name,
    c.course_title
FROM enrollments e
JOIN students s
    ON e.student_id = s.student_id
JOIN courses c
    ON e.course_id = c.course_id
WHERE NOT EXISTS (
    SELECT 1
    FROM submissions sub
    JOIN problems p
        ON sub.problem_id = p.problem_id
    WHERE sub.student_id = e.student_id
      AND p.course_id = e.course_id
);

-- =====================================================
-- AGGREGATION AND HAVING
-- =====================================================

-- =====================================================
-- Query 11
-- Purpose:
-- Count submissions grouped by status.
-- =====================================================

SELECT
    status,
    COUNT(*) AS submission_count
FROM submissions
GROUP BY status
ORDER BY submission_count DESC;

-- =====================================================
-- Query 12
-- Purpose:
-- Calculate average score per problem.
-- =====================================================

SELECT
    p.problem_id,
    p.title,
    ROUND(AVG(sub.score), 2) AS avg_score
FROM submissions sub
JOIN problems p
    ON sub.problem_id = p.problem_id
GROUP BY p.problem_id, p.title
ORDER BY avg_score DESC;

-- =====================================================
-- Query 13
-- Purpose:
-- Find students with more than 20 submissions.
-- =====================================================

SELECT
    s.student_id,
    s.full_name,
    COUNT(sub.submission_id) AS total_submissions
FROM students s
JOIN submissions sub
    ON s.student_id = sub.student_id
GROUP BY s.student_id, s.full_name
HAVING COUNT(sub.submission_id) > 20
ORDER BY total_submissions DESC;

-- =====================================================
-- Query 14
-- Purpose:
-- Find problems where success rate is below 40%.
-- =====================================================

SELECT
    p.problem_id,
    p.title,
    ROUND(
        100.0 *
        SUM(
            CASE
                WHEN sub.status = 'ACCEPTED'
                THEN 1
                ELSE 0
            END
        ) / COUNT(*),
        2
    ) AS success_rate
FROM problems p
JOIN submissions sub
    ON p.problem_id = sub.problem_id
GROUP BY p.problem_id, p.title
HAVING success_rate < 40
ORDER BY success_rate ASC;

-- =====================================================
-- Query 15
-- Purpose:
-- Find top 10 most attempted problems.
-- =====================================================

SELECT
    p.problem_id,
    p.title,
    COUNT(sub.submission_id) AS attempt_count
FROM problems p
JOIN submissions sub
    ON p.problem_id = sub.problem_id
GROUP BY p.problem_id, p.title
ORDER BY attempt_count DESC
LIMIT 10;

-- =====================================================
-- SUBQUERIES / SET LOGIC
-- =====================================================

-- =====================================================
-- Query 16
-- Purpose:
-- Find students whose average score is greater than
-- the overall average score.
-- =====================================================

SELECT
    s.student_id,
    s.full_name,
    ROUND(AVG(sub.score), 2) AS avg_score
FROM students s
JOIN submissions sub
    ON s.student_id = sub.student_id
GROUP BY s.student_id, s.full_name
HAVING AVG(sub.score) > (
    SELECT AVG(score)
    FROM submissions
)
ORDER BY avg_score DESC;

-- =====================================================
-- Query 17
-- Purpose:
-- Find problems that have never been attempted.
-- =====================================================

SELECT
    p.problem_id,
    p.title
FROM problems p
WHERE NOT EXISTS (
    SELECT 1
    FROM submissions sub
    WHERE sub.problem_id = p.problem_id
);

-- =====================================================
-- Query 18
-- Purpose:
-- Find students who enrolled but never submitted any
-- solution.
-- =====================================================

SELECT
    s.student_id,
    s.full_name
FROM students s
WHERE EXISTS (
    SELECT 1
    FROM enrollments e
    WHERE e.student_id = s.student_id
)
AND NOT EXISTS (
    SELECT 1
    FROM submissions sub
    WHERE sub.student_id = s.student_id
);

-- =====================================================
-- Query 19
-- Purpose:
-- Find students who submitted solutions in both
-- Python and Java.
-- =====================================================

SELECT
    s.student_id,
    s.full_name
FROM students s
WHERE EXISTS (
    SELECT 1
    FROM submissions sub
    WHERE sub.student_id = s.student_id
      AND sub.language = 'Python'
)
AND EXISTS (
    SELECT 1
    FROM submissions sub
    WHERE sub.student_id = s.student_id
      AND sub.language = 'Java'
);

-- =====================================================
-- Query 20
-- Purpose:
-- Find the second-highest score for a selected problem.
-- =====================================================

SELECT DISTINCT
    score
FROM submissions
WHERE problem_id = 101
ORDER BY score DESC
LIMIT 1 OFFSET 1;
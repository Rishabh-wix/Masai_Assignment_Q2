# SQL Reasoning

# 1. LEFT JOIN vs INNER JOIN

The query displaying students and enrollments uses LEFT JOIN instead of INNER JOIN.

Query involved:
- Query 7 — Students and Enrollments

Reason:
Some students may not yet be enrolled in any course.

If INNER JOIN were used:
- students without enrollments would be excluded completely.

Using LEFT JOIN ensures:
- all students appear
- enrollment details appear only when available

Example:
A newly admitted student may exist in students but not yet in enrollments.

The query therefore preserves:
- institutional student records
- including students with NULL course values

Tables involved:
- students
- enrollments
- courses

---

# 2. HAVING vs WHERE

The query for students with more than 20 submissions uses HAVING instead of WHERE.

Query involved:
- Query 13 — Students with More than 20 Submissions

Reason:
COUNT(submission_id) is an aggregated value generated after grouping.

WHERE filters rows before aggregation while HAVING filters grouped results after aggregation.

Incorrect usage:

```sql
WHERE COUNT(submission_id) > 20
```

Correct usage:

```sql
HAVING COUNT(submission_id) > 20
```

The query groups submissions by student and then filters students whose grouped submission count exceeds the threshold.

This demonstrates correct use of aggregate filtering.

---

# 3. Subquery Usage

The query identifying students whose average score exceeds the global average uses a subquery.

Query involved:
- Query 16 — Students Above Overall Average

The subquery calculates:
- overall average submission score across the platform

The outer query calculates:
- average score for each student

The outer query then compares:
- student average
against:
- platform-wide average

Subquery:

```sql
SELECT AVG(score)
FROM submissions
```

This approach avoids:
- manually storing temporary aggregate values
- multiple query execution steps

It also improves readability and logical separation of calculations.

---

# 4. Duplicate Record Risk

The course enrollment count query may produce misleading results if duplicate enrollment records exist.

Query involved:
- Query 8 — Course Enrollment Counts

Potential issue:
If the same student-course combination appears multiple times then:
- enrollment counts become artificially inflated

Example issue:

```text
student_id = 101
course_id = 10
```

appearing twice would incorrectly increase the course enrollment count.

To reduce this risk the schema design introduced:

```text
UNIQUE(student_id, course_id)
```

inside the enrollments table.

This helps preserve aggregation accuracy.

---

# 5. Edge Case Considered

The second-highest score query considered duplicate top scores.

Query involved:
- Query 20 — Second Highest Score

Problem:
If multiple submissions share the same highest score then:
- OFFSET logic alone may incorrectly return the highest score again

Example:

```text
100
100
95
```

Without DISTINCT:
- second row still equals 100

Therefore the query uses:

```sql
SELECT DISTINCT score
```

before ordering.

This ensures:
- duplicate scores are removed
- the query returns the true second-highest distinct score

---

# 6. NULL Handling Consideration

The invalid email query explicitly checks for NULL values.

Query involved:
- Query 2 — Invalid Emails

Reason:
Using only:

```sql
email NOT LIKE '%@%.%'
```

would fail to detect rows where:

```text
email IS NULL
```

because NULL comparisons return UNKNOWN rather than TRUE.

The query therefore combines:

```sql
email IS NULL
OR email NOT LIKE '%@%.%'
```

This ensures both:
- missing emails
- malformed emails

are detected correctly.

---

# 7. Join Cardinality Consideration

The test-results query naturally produces multiple rows per submission.

Query involved:
- Query 9 — Test Case Results per Submission

Reason:
One submission may execute against multiple test cases.

Relationship:

```text
submissions 1 → many test_results
```

Therefore:
- repeated submission IDs in output are expected
- each row represents one test-case execution

This is logically correct because test_results stores:
- detailed execution-level records
rather than:
- submission summaries

---

# 8. Aggregation Accuracy Consideration

The success-rate query calculates:
- accepted submissions
divided by:
- total submissions

Query involved:
- Query 14 — Problems with Success Rate Below 40%

Potential issue:
If duplicate submissions or invalid repeated imports exist then:
- success percentages may become misleading

Example:
A student repeatedly submitting identical solutions may heavily influence acceptance rates.

Therefore:
- cleaned submission data
- proper constraints
- deduplication

are important before analytical reporting.

---

# 9. NOT EXISTS vs NOT IN

Queries identifying missing relationships use NOT EXISTS instead of NOT IN.

Queries involved:
- Query 10 — Enrolled but No Submission
- Query 17 — Problems Never Attempted
- Query 18 — Enrolled but Never Submitted

Reason:
NOT EXISTS handles NULL values more safely.

Example:
If a subquery returns NULL values then:

```sql
NOT IN
```

may produce unexpected results.

NOT EXISTS avoids this issue and is generally preferred for anti-join logic.

---

# 10. Relationship-Level vs Entity-Level Status

The schema contains:
- students.enrollment_status
- enrollments.enrollment_status

These represent different meanings.

students.enrollment_status:
- overall institutional student status

Examples:
- ACTIVE
- GRADUATED

enrollments.enrollment_status:
- course-specific enrollment state

Examples:
- ENROLLED
- COMPLETED
- DROPPED

This distinction is important because:
- course status depends on the student-course relationship
- not solely on the student entity

This reflects correct normalization and dependency modeling.

---

# 11. Query Scalability Consideration

Some analytical queries involve multiple joins and aggregations.

Examples:
- average score calculations
- success-rate analysis
- enrollment statistics

Indexes on frequently joined columns improve scalability.

Recommended indexed columns:
- student_id
- course_id
- submission_id
- problem_id

These indexes were included in the schema design to improve query performance on larger datasets.

---

# 12. Referential Integrity Consideration

Many queries assume valid relationships between entities.

Examples:
- submissions referencing valid students
- enrollments referencing valid courses
- test_results referencing valid submissions

Foreign key constraints in schema.sql help ensure:
- orphan records are prevented
- joins remain logically correct
- reporting queries remain reliable

Without referential integrity:
- joins may silently exclude invalid records
- aggregate reports may become inaccurate
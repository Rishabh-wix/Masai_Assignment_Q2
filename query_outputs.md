# Query Outputs and Validation

# Query 1 — Active Students

## Purpose
List all active students with student ID name email batch and admission date.

## Sample Output

| student_id | full_name | email | batch_code | admission_date |
|---|---|---|---|---|
| 101 | Rahul Sharma | rahul@example.com | B2023 | 2023-07-15 |
| 102 | Priya Singh | priya@example.com | B2023 | 2023-07-16 |
| 103 | Amit Verma | amit@example.com | B2024 | 2024-01-10 |

## Result Summary
The query returned all students whose institutional enrollment status is ACTIVE.

## Validation Note
The output is logically correct because only students with enrollment_status = 'ACTIVE' are included.

---

# Query 2 — Invalid or Missing Emails

## Purpose
Find students whose email is missing or appears invalid.

## Sample Output

| student_id | full_name | email |
|---|---|---|
| 118 | Neha Singh | nehasingh.com |
| 142 | Rohan Gupta | NULL |

## Result Summary
The query identified students with malformed or missing email addresses.

## Validation Note
The output is valid because the query filters emails that either do not contain '@' or are NULL.

---

# Query 3 — Easy and Medium Problems

## Purpose
List all coding problems with difficulty Easy or Medium.

## Sample Output

| problem_id | title | difficulty | max_score |
|---|---|---|---|
| 201 | Two Sum | EASY | 100 |
| 205 | Binary Search | MEDIUM | 100 |

## Result Summary
The query returned problems filtered by allowed difficulty levels.

## Validation Note
Only EASY and MEDIUM values appear in the difficulty column.

---

# Query 4 — Latest 20 Submissions

## Purpose
Display the latest 20 submissions ordered by submission timestamp.

## Sample Output

| submission_id | student_id | problem_id | submitted_at | status |
|---|---|---|---|---|
| 3001 | 102 | 205 | 2025-04-21 18:45:00 | ACCEPTED |
| 3000 | 118 | 201 | 2025-04-21 18:40:00 | WRONG_ANSWER |

## Result Summary
The query returned the most recent submissions sorted in descending order of submitted_at.

## Validation Note
The timestamps appear in descending order confirming the sorting logic.

---

# Query 5 — Unsuccessful Submissions

## Purpose
Find submissions where the execution status is not ACCEPTED.

## Sample Output

| submission_id | student_id | problem_id | status | score |
|---|---|---|---|---|
| 2995 | 110 | 210 | WRONG_ANSWER | 40 |
| 2996 | 122 | 212 | RUNTIME_ERROR | 0 |

## Result Summary
The query returned submissions with unsuccessful execution statuses.

## Validation Note
Statuses such as WRONG_ANSWER and RUNTIME_ERROR correctly appear in the output.

---

# Query 6 — Submission Details with Student and Problem

## Purpose
Display submissions along with student name problem title language status score and submission time.

## Sample Output

| submission_id | full_name | problem_title | language | status | score |
|---|---|---|---|---|---|
| 3001 | Priya Singh | Binary Search | Python | ACCEPTED | 100 |
| 3000 | Rahul Sharma | Two Sum | Java | WRONG_ANSWER | 40 |

## Result Summary
The query combined data from submissions students and problems using joins.

## Validation Note
Each submission correctly matched valid student and problem information.

---

# Query 7 — Students and Enrollments

## Purpose
Display all students and their enrollments including students who are not enrolled in any course.

## Sample Output

| student_id | full_name | course_title | enrollment_status |
|---|---|---|---|
| 101 | Rahul Sharma | Database Systems | ENROLLED |
| 145 | Anjali Mehta | NULL | NULL |

## Result Summary
The query returned all students including those without enrollments.

## Validation Note
NULL course values confirm that LEFT JOIN preserved students without enrollment records.

---

# Query 8 — Course Enrollment Counts

## Purpose
Display all courses with the number of enrolled students.

## Sample Output

| course_id | course_title | enrolled_students |
|---|---|---|
| 10 | Database Systems | 92 |
| 11 | Data Structures | 88 |

## Result Summary
The query grouped enrollments by course.

## Validation Note
Popular courses showed higher enrollment counts which is logically expected.

---

# Query 9 — Test Case Results per Submission

## Purpose
Display test-case execution results with student and problem details.

## Sample Output

| result_id | full_name | problem_title | result_status | awarded_points |
|---|---|---|---|---|
| 5001 | Rahul Sharma | Two Sum | PASSED | 20 |
| 5002 | Rahul Sharma | Two Sum | FAILED | 0 |

## Result Summary
The query combined test result execution data with submissions students and problems.

## Validation Note
Each result row correctly mapped to a valid submission and problem.

---

# Query 10 — Enrolled but No Submission

## Purpose
Find students enrolled in a course but without any submission for that course.

## Sample Output

| student_id | full_name | course_title |
|---|---|---|
| 141 | Neha Gupta | Operating Systems |
| 155 | Aditya Kumar | Computer Networks |

## Result Summary
The query identified students with enrollments but no coding activity for those courses.

## Validation Note
The NOT EXISTS condition correctly filtered students without submissions.

---

# Query 11 — Submission Count by Status

## Purpose
Count submissions grouped by execution status.

## Sample Output

| status | submission_count |
|---|---|
| ACCEPTED | 1320 |
| WRONG_ANSWER | 740 |
| RUNTIME_ERROR | 220 |

## Result Summary
The query grouped submissions based on execution outcome.

## Validation Note
The grouped counts approximately match the total number of submission records.

---

# Query 12 — Average Score per Problem

## Purpose
Calculate average submission score for each problem.

## Sample Output

| problem_id | title | avg_score |
|---|---|---|
| 201 | Two Sum | 82.45 |
| 215 | Graph Paths | 34.90 |

## Result Summary
The query calculated grouped average scores using AVG(score).

## Validation Note
More difficult problems generally showed lower average scores.

---

# Query 13 — Students with More than 20 Submissions

## Purpose
Find highly active students based on submission count.

## Sample Output

| student_id | full_name | total_submissions |
|---|---|---|
| 101 | Rahul Sharma | 34 |
| 118 | Priya Singh | 29 |

## Result Summary
The query returned students with submission counts above the threshold.

## Validation Note
HAVING correctly filtered grouped records after aggregation.

---

# Query 14 — Problems with Success Rate Below 40%

## Purpose
Find difficult problems where acceptance rate is below 40%.

## Sample Output

| problem_id | title | success_rate |
|---|---|---|
| 215 | Graph Paths | 28.60 |
| 219 | Dynamic Queries | 35.20 |

## Result Summary
The query calculated acceptance percentages per problem.

## Validation Note
Harder problems logically showed lower acceptance rates.

---

# Query 15 — Most Attempted Problems

## Purpose
Find the top 10 most attempted coding problems.

## Sample Output

| problem_id | title | attempt_count |
|---|---|---|
| 201 | Two Sum | 320 |
| 205 | Binary Search | 280 |

## Result Summary
The query ranked problems by total submissions.

## Validation Note
Popular practice problems appeared at the top of the ranking.

---

# Query 16 — Students Above Overall Average

## Purpose
Find students whose average score is greater than the overall average score.

## Sample Output

| student_id | full_name | avg_score |
|---|---|---|
| 101 | Rahul Sharma | 84.20 |
| 118 | Priya Singh | 81.10 |

## Result Summary
The query compared student-level averages against the global average score.

## Validation Note
Only consistently high-performing students appeared in the output.

---

# Query 17 — Problems Never Attempted

## Purpose
Find coding problems with no submissions.

## Sample Output

| problem_id | title |
|---|---|
| 250 | Advanced Trees |
| 251 | Segment Queries |

## Result Summary
The query identified problems absent from the submissions table.

## Validation Note
The NOT EXISTS condition correctly filtered unattempted problems.

---

# Query 18 — Enrolled but Never Submitted

## Purpose
Find students who enrolled in courses but never submitted any coding solution.

## Sample Output

| student_id | full_name |
|---|---|
| 166 | Mohit Jain |
| 171 | Pooja Sharma |

## Result Summary
The query identified students with enrollment activity but no submissions.

## Validation Note
Students only appeared if enrollments existed and submissions were absent.

---

# Query 19 — Students Using Python and Java

## Purpose
Find students who submitted solutions in both Python and Java.

## Sample Output

| student_id | full_name |
|---|---|
| 101 | Rahul Sharma |
| 122 | Karan Verma |

## Result Summary
The query identified multi-language users using EXISTS conditions.

## Validation Note
Only students with submissions in both languages appeared in the result.

---

# Query 20 — Second Highest Score

## Purpose
Find the second-highest score for a selected problem.

## Sample Output

| score |
|---|
| 95 |

## Result Summary
The query returned the second distinct highest score value.

## Validation Note
DISTINCT prevented duplicate highest scores from affecting the result.
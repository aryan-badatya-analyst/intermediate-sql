# Intermediate SQL Practice

A structured collection of **72 SQL practice questions and my worked solutions**, covering intermediate querying techniques in MySQL.

This repository is part of my data analytics learning journey. Each question is paired with its SQL solution so the reasoning is easy to review and revisit.

> ⭐ **Important:** Questions marked with a star are high-yield patterns I want to revise before interviews.

---

<!-- important-legend -->
## ⭐ Important questions

**Q9 · Q22 · Q24 · Q34 · Q40 · Q46 · Q48 · Q52 · Q53 · Q55 · Q56 · Q57 · Q58 · Q60 · Q63 · Q65 · Q71**

---

## Topics covered

| # | Topic | Questions |
|---:|---|---:|
| 1 | SELECT, WHERE, filtering & sorting | 14 |
| 2 | Aggregate functions, GROUP BY, HAVING & aliases | 11 |
| 3 | JOINs | 10 |
| 4 | UNION & UNION ALL | 5 |
| 5 | String functions | 7 |
| 6 | CASE statements | 5 |
| 7 | Subqueries | 6 |
| 8 | Window functions | 8 |
| 9 | CTEs (WITH) | 6 |

**Total: 72 questions**

## Practice database

The queries use the `parks_and_recreation` MySQL 8+ practice database. The schema setup and sample data are included in the repository:

- `database/Parks_and_Rec_Create_db.sql` — creates `employee_demographics`, `employee_salary`, and `parks_departments`, then inserts 11 demographic records, 12 salary records, and 6 departments.

### Run locally

1. Import `database/Parks_and_Rec_Create_db.sql` into MySQL 8+.
2. Run individual queries from this README or execute `queries.sql`.

## Repository contents

- `README.md` — all questions with their solutions and brief explanations
- `queries.sql` — all solutions in one runnable SQL file with numbered comments
- `database/Parks_and_Rec_Create_db.sql` — database schema and sample data used for practice


> **Dialect:** MySQL 8+. Some questions deliberately contain more than one query so the results can be compared.

---

## 1. SELECT, WHERE, filtering & sorting

### Q1. Display every column and row from employee_demographics.

```sql
SELECT *
FROM parks_and_recreation.employee_demographics;
```

### Q2. Display only first_name, last_name, and age.

```sql
SELECT first_name, last_name, age
FROM parks_and_recreation.employee_demographics;
```

### Q3. Return employees whose age is greater than 40.

```sql
SELECT *
FROM parks_and_recreation.employee_demographics
WHERE age > 40;
```

### Q4. Return employees whose age is between 30 and 40, inclusive.

```sql
SELECT *
FROM parks_and_recreation.employee_demographics
WHERE age BETWEEN 30 AND 40;
```

> `BETWEEN` is inclusive, so employees aged 30 and 40 are included.

### Q5. Return employees whose gender is Female.

```sql
SELECT *
FROM parks_and_recreation.employee_demographics
WHERE gender = 'Female';
```

### Q6. Return employees who are Female and older than 35.

```sql
SELECT *
FROM parks_and_recreation.employee_demographics
WHERE gender = 'Female'
  AND age > 35;
```

### Q7. Return employees who are older than 40 or younger than 25.

```sql
SELECT *
FROM parks_and_recreation.employee_demographics
WHERE age > 40
   OR age < 25;
```

### Q8. Use NOT to return employees who are not Female.

```sql
SELECT *
FROM parks_and_recreation.employee_demographics
WHERE NOT (gender = 'Female');
```

### Q9. ⭐ **Important** — Find employees whose first name starts with A.

```sql
SELECT *
FROM parks_and_recreation.employee_demographics
WHERE first_name LIKE 'A%';
```

### Q10. Find employees whose last name contains 'e'.

```sql
SELECT *
FROM parks_and_recreation.employee_demographics
WHERE last_name LIKE '%e%';
```

> The `%` wildcard on both sides matches `e` anywhere in the last name.

### Q11. Sort employees by age, youngest to oldest.

```sql
SELECT *
FROM parks_and_recreation.employee_demographics
ORDER BY age ASC;
```

### Q12. Sort by last name, then first name.

```sql
SELECT *
FROM parks_and_recreation.employee_demographics
ORDER BY last_name ASC, first_name ASC;
```

### Q13. Return the five oldest employees.

```sql
SELECT *
FROM parks_and_recreation.employee_demographics
ORDER BY age DESC
LIMIT 5;
```

### Q14. Alias age as employee_age in the output.

```sql
SELECT age AS employee_age
FROM parks_and_recreation.employee_demographics;
```

## 2. Aggregate functions, GROUP BY, HAVING & aliases

### Q15. Count all employees in employee_demographics.

```sql
SELECT COUNT(employee_id) AS employee_count
FROM parks_and_recreation.employee_demographics;
```

### Q16. Find the average employee age.

```sql
SELECT AVG(age) AS average_age
FROM parks_and_recreation.employee_demographics;
```

### Q17. Find the youngest and oldest ages.

```sql
SELECT MIN(age) AS youngest_age, MAX(age) AS oldest_age
FROM parks_and_recreation.employee_demographics;
```

### Q18. Find total, average, maximum, and minimum salary.

```sql
SELECT SUM(salary) AS total_salary,
       AVG(salary) AS average_salary,
       MAX(salary) AS maximum_salary,
       MIN(salary) AS minimum_salary
FROM parks_and_recreation.employee_salary;
```

### Q19. Calculate average age for each gender.

```sql
SELECT gender, AVG(age) AS average_age
FROM parks_and_recreation.employee_demographics
GROUP BY gender;
```

### Q20. Count employees by gender.

```sql
SELECT gender, COUNT(employee_id) AS employee_count
FROM parks_and_recreation.employee_demographics
GROUP BY gender;
```

### Q21. Calculate average salary by occupation.

```sql
SELECT occupation, AVG(salary) AS average_salary
FROM parks_and_recreation.employee_salary
GROUP BY occupation;
```

### Q22. ⭐ **Important** — Show genders whose average age is greater than 40.

```sql
SELECT gender, AVG(age) AS average_age
FROM parks_and_recreation.employee_demographics
GROUP BY gender
HAVING AVG(age) > 40;
```

### Q23. Show occupations with average salary above 50,000.

```sql
SELECT occupation, AVG(salary) AS average_salary
FROM parks_and_recreation.employee_salary
GROUP BY occupation
HAVING AVG(salary) > 50000;
```

### Q24. ⭐ **Important** — Alias average salary and use the alias in HAVING.

```sql
SELECT occupation, AVG(salary) AS avg_salary
FROM parks_and_recreation.employee_salary
GROUP BY occupation
HAVING avg_salary > 50000;
```

> MySQL allows a `SELECT` alias such as `avg_salary` to be referenced in `HAVING`.

### Q25. Sort grouped results by average salary, highest first.

```sql
SELECT occupation, AVG(salary) AS avg_salary
FROM parks_and_recreation.employee_salary
GROUP BY occupation
HAVING AVG(salary) > 50000
ORDER BY avg_salary DESC;
```

## 3. JOINs

### Q26. INNER JOIN demographics and salary using employee_id; show name, age, gender, occupation, salary.

```sql
SELECT CONCAT(dm.first_name, ' ', dm.last_name) AS full_name,
       dm.age,
       dm.gender,
       sal.occupation,
       sal.salary
FROM parks_and_recreation.employee_demographics AS dm
INNER JOIN parks_and_recreation.employee_salary AS sal
  ON dm.employee_id = sal.employee_id;
```

### Q27. Return only employees present in both tables.

```sql
SELECT dm.employee_id, dm.first_name, dm.last_name
FROM parks_and_recreation.employee_demographics AS dm
INNER JOIN parks_and_recreation.employee_salary AS sal
  ON dm.employee_id = sal.employee_id;
```

> `INNER JOIN` returns only employees whose `employee_id` exists in both tables.

### Q28. LEFT JOIN demographics to salary, keeping all demographic records.

```sql
SELECT *
FROM parks_and_recreation.employee_demographics AS dm
LEFT JOIN parks_and_recreation.employee_salary AS sal
  ON dm.employee_id = sal.employee_id;
```

> Every row from `employee_demographics` is kept; salary columns are `NULL` when there is no match.

### Q29. RIGHT JOIN salary to demographics and identify which table's rows are preserved.

```sql
SELECT *
FROM parks_and_recreation.employee_demographics AS dm
RIGHT JOIN parks_and_recreation.employee_salary AS sal
  ON dm.employee_id = sal.employee_id;
```

> `RIGHT JOIN` preserves all rows from the right table, `employee_salary`. Salary records without a demographic match appear with `NULL` values in the demographic columns.

### Q30. Use aliases dm and sal in a join.

```sql
SELECT *
FROM parks_and_recreation.employee_demographics AS dm
INNER JOIN parks_and_recreation.employee_salary AS sal
  ON dm.employee_id = sal.employee_id;
```

### Q31. Find employees earning more than 50,000 using a joined query.

```sql
SELECT *
FROM parks_and_recreation.employee_demographics AS dm
INNER JOIN parks_and_recreation.employee_salary AS sal
  ON dm.employee_id = sal.employee_id
WHERE sal.salary > 50000;
```

### Q32. Join salary to parks_departments using dept_id = department_id; show name, salary, department.

```sql
SELECT CONCAT(sal.first_name, ' ', sal.last_name) AS employee_name,
       sal.salary,
       pd.department_name
FROM parks_and_recreation.employee_salary AS sal
INNER JOIN parks_and_recreation.parks_departments AS pd
  ON sal.dept_id = pd.department_id;
```

### Q33. Join all three tables using employee ID and department ID relationships.

```sql
SELECT *
FROM parks_and_recreation.employee_demographics AS dm
INNER JOIN parks_and_recreation.employee_salary AS sal
  ON dm.employee_id = sal.employee_id
INNER JOIN parks_and_recreation.parks_departments AS pd
  ON sal.dept_id = pd.department_id;
```

### Q34. ⭐ **Important** — Write a self join on employee_salary to compare two employee records.

```sql
SELECT sal.employee_id,
       CONCAT(sal.first_name, ' ', sal.last_name) AS employee_name,
       sal.salary,
       sal2.employee_id AS compared_employee_id,
       CONCAT(sal2.first_name, ' ', sal2.last_name) AS compared_employee,
       sal2.salary AS compared_salary
FROM parks_and_recreation.employee_salary AS sal
INNER JOIN parks_and_recreation.employee_salary AS sal2
  ON sal.employee_id < sal2.employee_id
ORDER BY sal.employee_id, sal2.employee_id;
```

> Using `<` returns each pair of different employees once instead of returning both directions.

### Q35. Explain with a query result how INNER JOIN differs from LEFT JOIN.

```sql
-- INNER JOIN: 11 rows — only employees with a demographic record
SELECT dm.employee_id,
       CONCAT(dm.first_name, ' ', dm.last_name) AS full_name,
       sal.occupation,
       sal.salary
FROM parks_and_recreation.employee_demographics AS dm
INNER JOIN parks_and_recreation.employee_salary AS sal
  ON dm.employee_id = sal.employee_id;

-- LEFT JOIN from salary: all 12 salary records are kept
SELECT sal.employee_id,
       CONCAT(sal.first_name, ' ', sal.last_name) AS full_name,
       sal.salary,
       dm.age,
       dm.gender
FROM parks_and_recreation.employee_salary AS sal
LEFT JOIN parks_and_recreation.employee_demographics AS dm
  ON sal.employee_id = dm.employee_id;
```

> **INNER JOIN** returns 11 rows: only employees with a match in both tables. The **LEFT JOIN** starts from `employee_salary` and keeps all 12 salary records. Ron Swanson (`employee_id = 2`) has no demographic match, so his `age` and `gender` appear as `NULL`. Starting the LEFT JOIN from `employee_demographics` would return 11 rows here because every demographic record has a salary match in this dataset.

## 4. UNION & UNION ALL

### Q36. Combine first names from demographics and salary tables using UNION.

```sql
SELECT first_name
FROM parks_and_recreation.employee_demographics
UNION
SELECT first_name
FROM parks_and_recreation.employee_salary;
```

> `UNION` removes duplicate first names from the combined result.

### Q37. Combine compatible SELECT outputs from two different tables using UNION.

```sql
SELECT first_name, last_name
FROM parks_and_recreation.employee_demographics
UNION
SELECT first_name, last_name
FROM parks_and_recreation.employee_salary;
```

> Both `SELECT` statements return the same number of columns in compatible positions.

### Q38. Use UNION ALL and compare the result with UNION.

```sql
SELECT first_name, last_name
FROM parks_and_recreation.employee_demographics
UNION ALL
SELECT first_name, last_name
FROM parks_and_recreation.employee_salary;

-- Compare with UNION, which removes duplicate rows:
SELECT first_name, last_name
FROM parks_and_recreation.employee_demographics
UNION
SELECT first_name, last_name
FROM parks_and_recreation.employee_salary;
```

> `UNION ALL` keeps every row from both inputs, including duplicates. `UNION` removes duplicate rows, so the `UNION` result has the same number of rows or fewer.

### Q39. Combine employees older than 40 and employees earning at least 50,000 into one result.

```sql
SELECT first_name, last_name
FROM parks_and_recreation.employee_demographics
WHERE age > 40
UNION
SELECT first_name, last_name
FROM parks_and_recreation.employee_salary
WHERE salary >= 50000;
```

### Q40. ⭐ **Important** — Order the final UNION result by last name.

```sql
WITH combined AS (
    SELECT first_name, last_name
    FROM parks_and_recreation.employee_demographics
    WHERE age > 40
    UNION
    SELECT first_name, last_name
    FROM parks_and_recreation.employee_salary
    WHERE salary >= 50000
)
SELECT first_name, last_name
FROM combined
ORDER BY last_name ASC, first_name ASC;
```

> The CTE collects the union first; the outer query sorts the final result by last name.

## 5. String functions

### Q41. Return the character length of each first name.

```sql
SELECT first_name, LENGTH(first_name) AS name_length
FROM parks_and_recreation.employee_demographics;
```

### Q42. Display first_name in uppercase and last_name in lowercase.

```sql
SELECT UPPER(first_name) AS first_name_upper,
       LOWER(last_name) AS last_name_lower
FROM parks_and_recreation.employee_demographics;
```

### Q43. Combine first_name and last_name into full_name.

```sql
SELECT first_name,
       last_name,
       CONCAT(first_name, ' ', last_name) AS full_name
FROM parks_and_recreation.employee_demographics;
```

### Q44. Remove leading and trailing spaces from a text value.

```sql
SELECT TRIM(first_name) AS trimmed_first_name
FROM parks_and_recreation.employee_demographics;
```

### Q45. Extract part of a name using a substring function.

```sql
SELECT SUBSTRING(first_name, 1, 3) AS nickname
FROM parks_and_recreation.employee_demographics;
```

> Starts at position 1 and returns three characters.

### Q46. ⭐ **Important** — Replace a character or word in a text value using REPLACE.

```sql
SELECT REPLACE(first_name, 'a', 'A') AS replaced_first_name
FROM parks_and_recreation.employee_demographics;
```

### Q47. Find employees whose first names are longer than five characters.

```sql
SELECT first_name
FROM parks_and_recreation.employee_demographics
WHERE LENGTH(first_name) > 5;
```

## 6. CASE statements

### Q48. ⭐ **Important** — Label employees 'Young', 'Middle-aged', or 'Older' based on age.

```sql
SELECT first_name,
       age,
       CASE
           WHEN age < 30 THEN 'Young'
           WHEN age BETWEEN 30 AND 40 THEN 'Middle-aged'
           ELSE 'Older'
       END AS age_category
FROM parks_and_recreation.employee_demographics;
```

### Q49. Categorize salaries as 'Low', 'Average', or 'High'.

```sql
SELECT CONCAT(first_name, ' ', last_name) AS full_name,
       CASE
           WHEN salary < 50000 THEN 'Low'
           WHEN salary BETWEEN 50000 AND 80000 THEN 'Average'
           ELSE 'High'
       END AS salary_category
FROM parks_and_recreation.employee_salary;
```

### Q50. Return employee name, salary, and salary category.

```sql
SELECT CONCAT(first_name, ' ', last_name) AS full_name,
       salary,
       CASE
           WHEN salary < 50000 THEN 'Low'
           WHEN salary BETWEEN 50000 AND 80000 THEN 'Average'
           ELSE 'High'
       END AS salary_category
FROM parks_and_recreation.employee_salary;
```

### Q51. Use CASE to create custom display labels for gender.

```sql
SELECT first_name,
       gender,
       CASE
           WHEN gender = 'Male' THEN 'Male employee'
           WHEN gender = 'Female' THEN 'Female employee'
           ELSE 'Other'
       END AS gender_label
FROM parks_and_recreation.employee_demographics;
```

### Q52. ⭐ **Important** — Group by an age-category CASE expression and count employees.

```sql
SELECT CASE
           WHEN age < 30 THEN 'Young'
           WHEN age BETWEEN 30 AND 40 THEN 'Middle-aged'
           ELSE 'Older'
       END AS age_category,
       COUNT(employee_id) AS employee_count
FROM parks_and_recreation.employee_demographics
GROUP BY age_category;
```

> MySQL permits grouping by the `CASE` alias. Grouping by the repeated `CASE` expression is also valid.

## 7. Subqueries

### Q53. ⭐ **Important** — Find employees earning more than the overall average salary.

```sql
SELECT CONCAT(first_name, ' ', last_name) AS full_name,
       salary
FROM parks_and_recreation.employee_salary
WHERE salary > (
    SELECT AVG(salary)
    FROM parks_and_recreation.employee_salary
);
```

### Q54. Find employees older than the average age.

```sql
SELECT CONCAT(first_name, ' ', last_name) AS full_name,
       age
FROM parks_and_recreation.employee_demographics
WHERE age > (
    SELECT AVG(age)
    FROM parks_and_recreation.employee_demographics
);
```

### Q55. ⭐ **Important** — Use a FROM subquery to calculate average age and maximum age, then query it.

```sql
SELECT AVG(age) AS average_age,
       MAX(age) AS maximum_age
FROM (
    SELECT age
    FROM parks_and_recreation.employee_demographics
) AS age_summary;
```

### Q56. ⭐ **Important** — Find employees earning more than the average salary for their occupation.

```sql
SELECT sal.employee_id,
       CONCAT(sal.first_name, ' ', sal.last_name) AS full_name,
       sal.occupation,
       sal.salary
FROM parks_and_recreation.employee_salary AS sal
WHERE sal.salary > (
    SELECT AVG(sal2.salary)
    FROM parks_and_recreation.employee_salary AS sal2
    WHERE sal2.occupation = sal.occupation
);
```

> The subquery is correlated: for each employee, it calculates the average salary of that employee's occupation.

### Q57. ⭐ **Important** — Use IN with a subquery to find employees in listed parks departments.

```sql
SELECT *
FROM parks_and_recreation.employee_salary
WHERE dept_id IN (
    SELECT department_id
    FROM parks_and_recreation.parks_departments
);
```

### Q58. ⭐ **Important** — Alias calculated subquery columns and use those aliases in the outer query.

```sql
SELECT gender, avg_age, max_age
FROM (
    SELECT gender,
           AVG(age) AS avg_age,
           MAX(age) AS max_age
    FROM parks_and_recreation.employee_demographics
    GROUP BY gender
) AS age_summary
WHERE avg_age > 40;
```

> The derived table exposes the aliases `avg_age` and `max_age`, which the outer query can then reference.

## 8. Window functions

### Q59. Show every employee and the overall average salary using a window function.

```sql
SELECT first_name,
       last_name,
       salary,
       AVG(salary) OVER () AS overall_avg_salary
FROM parks_and_recreation.employee_salary;
```

### Q60. ⭐ **Important** — Calculate average salary by gender while retaining every employee row.

```sql
WITH salary_demographics AS (
    SELECT dm.first_name,
           dm.last_name,
           dm.gender,
           sal.salary
    FROM parks_and_recreation.employee_demographics AS dm
    INNER JOIN parks_and_recreation.employee_salary AS sal
      ON dm.employee_id = sal.employee_id
)
SELECT CONCAT(first_name, ' ', last_name) AS full_name,
       gender,
       salary,
       AVG(salary) OVER (PARTITION BY gender) AS avg_salary_by_gender
FROM salary_demographics;
```

> Every employee remains in the result; the gender average is repeated beside each employee in that gender.

### Q61. Show each employee's salary and maximum salary within their gender partition.

```sql
WITH salary_demographics AS (
    SELECT dm.first_name,
           dm.last_name,
           dm.gender,
           sal.salary
    FROM parks_and_recreation.employee_demographics AS dm
    INNER JOIN parks_and_recreation.employee_salary AS sal
      ON dm.employee_id = sal.employee_id
)
SELECT CONCAT(first_name, ' ', last_name) AS full_name,
       gender,
       salary,
       MAX(salary) OVER (PARTITION BY gender) AS max_salary_by_gender
FROM salary_demographics;
```

### Q62. Assign ROW_NUMBER by salary, highest to lowest.

```sql
SELECT ROW_NUMBER() OVER (ORDER BY salary DESC) AS row_number,
       CONCAT(first_name, ' ', last_name) AS full_name,
       salary
FROM parks_and_recreation.employee_salary
ORDER BY salary DESC;
```

> The ordering must be inside `OVER (...)`: the window function is calculated before the final `ORDER BY`.

### Q63. ⭐ **Important** — Rank employees by salary using RANK and observe ties.

```sql
SELECT RANK() OVER (ORDER BY salary DESC) AS salary_rank,
       CONCAT(first_name, ' ', last_name) AS full_name,
       salary
FROM parks_and_recreation.employee_salary
ORDER BY salary DESC;
```

> Employees with equal salaries receive the same rank; the next rank is skipped.

### Q64. Rank employees by salary using DENSE_RANK and compare with RANK.

```sql
-- RANK(): leaves gaps after ties
SELECT RANK() OVER (ORDER BY salary DESC) AS salary_rank,
       CONCAT(first_name, ' ', last_name) AS full_name,
       salary
FROM parks_and_recreation.employee_salary
ORDER BY salary DESC;

-- DENSE_RANK(): no gaps after ties
SELECT DENSE_RANK() OVER (ORDER BY salary DESC) AS salary_rank,
       CONCAT(first_name, ' ', last_name) AS full_name,
       salary
FROM parks_and_recreation.employee_salary
ORDER BY salary DESC;
```

> For equal salaries, both return the same rank. `RANK()` then jumps to the next rank number, while `DENSE_RANK()` increments by one. For example, a two-way tie at the top gets rank 1 for both rows, then 3 with `RANK()` and 2 with `DENSE_RANK()`.

### Q65. ⭐ **Important** — Partition by gender and rank salaries within each gender.

```sql
WITH employee_salaries AS (
    SELECT dm.employee_id,
           dm.gender,
           sal.salary
    FROM parks_and_recreation.employee_demographics AS dm
    INNER JOIN parks_and_recreation.employee_salary AS sal
      ON dm.employee_id = sal.employee_id
)
SELECT gender,
       employee_id,
       salary,
       RANK() OVER (
           PARTITION BY gender
           ORDER BY salary DESC
       ) AS salary_rank_in_gender
FROM employee_salaries
ORDER BY gender, salary_rank_in_gender;
```

### Q66. Compare GROUP BY and window-function averages: how many rows remain?

```sql
-- GROUP BY: one row per gender
SELECT gender, AVG(salary) AS average_salary
FROM (
    SELECT dm.employee_id, dm.gender, sal.salary
    FROM parks_and_recreation.employee_demographics AS dm
    INNER JOIN parks_and_recreation.employee_salary AS sal
      ON dm.employee_id = sal.employee_id
) AS employee_salaries
GROUP BY gender;

-- Window function: every employee row remains
SELECT dm.employee_id,
       dm.gender,
       sal.salary,
       AVG(sal.salary) OVER (PARTITION BY dm.gender) AS average_salary_by_gender
FROM parks_and_recreation.employee_demographics AS dm
INNER JOIN parks_and_recreation.employee_salary AS sal
  ON dm.employee_id = sal.employee_id
ORDER BY dm.gender, dm.employee_id;
```

> `GROUP BY` collapses each gender into one summary row, while the window function keeps one row per employee and repeats the gender average on each row.

## 9. CTEs (WITH)

### Q67. Create a CTE of employees earning more than 50,000, then select from it.

```sql
WITH high_earners AS (
    SELECT *
    FROM parks_and_recreation.employee_salary
    WHERE salary > 50000
)
SELECT *
FROM high_earners;
```

### Q68. Create a CTE for average salary by gender and query it.

```sql
WITH average_salary_by_gender AS (
    SELECT dm.gender,
           AVG(sal.salary) AS average_salary
    FROM parks_and_recreation.employee_demographics AS dm
    INNER JOIN parks_and_recreation.employee_salary AS sal
      ON dm.employee_id = sal.employee_id
    GROUP BY dm.gender
)
SELECT gender, average_salary
FROM average_salary_by_gender;
```

### Q69. Use a CTE to calculate employee age categories.

```sql
WITH age_categories AS (
    SELECT CONCAT(first_name, ' ', last_name) AS full_name,
           age,
           CASE
               WHEN age < 30 THEN 'Young'
               WHEN age BETWEEN 30 AND 40 THEN 'Middle-aged'
               ELSE 'Older'
           END AS age_category
    FROM parks_and_recreation.employee_demographics
)
SELECT full_name, age, age_category
FROM age_categories;
```

### Q70. Create a CTE with aliases for gender, average/max/min salary, and employee count.

```sql
WITH salary_summary AS (
    SELECT dm.gender,
           AVG(sal.salary) AS average_salary,
           MAX(sal.salary) AS maximum_salary,
           MIN(sal.salary) AS minimum_salary,
           COUNT(dm.employee_id) AS employee_count
    FROM parks_and_recreation.employee_demographics AS dm
    INNER JOIN parks_and_recreation.employee_salary AS sal
      ON dm.employee_id = sal.employee_id
    GROUP BY dm.gender
)
SELECT gender,
       average_salary,
       maximum_salary,
       minimum_salary,
       employee_count
FROM salary_summary;
```

### Q71. ⭐ **Important** — Use a CTE as an intermediate step in a demographics-salary join.

```sql
WITH employee_demographics AS (
    SELECT employee_id,
           first_name,
           last_name,
           age,
           gender
    FROM parks_and_recreation.employee_demographics
)
SELECT d.employee_id,
       CONCAT(d.first_name, ' ', d.last_name) AS full_name,
       d.gender,
       s.occupation,
       s.salary
FROM employee_demographics AS d
INNER JOIN parks_and_recreation.employee_salary AS s
  ON d.employee_id = s.employee_id;
```

### Q72. Explain why CTEs can make complex queries easier to read.

> CTEs make complex queries easier to read by splitting the logic into named steps. Each step has a clear purpose, can be inspected or tested on its own, and the final query reads in the same order in which the data is prepared. This reduces deeply nested subqueries and makes the query easier to maintain.

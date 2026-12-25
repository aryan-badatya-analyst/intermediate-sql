-- Intermediate SQL Practice — 72 Questions & Solutions
-- Author: Aryan Badatya
-- GitHub: https://github.com/aryan-badatya-analyst
-- Dialect: MySQL 8+
-- Database: parks_and_recreation (practice schema)
-- Important questions: Q9, Q22, Q24, Q34, Q40, Q46, Q48, Q52, Q53, Q55, Q56, Q57, Q58, Q60, Q63, Q65, Q71

-- ====================================================================
-- 1. SELECT, WHERE, FILTERING & SORTING
-- ====================================================================

-- Q1: Display every column and row from employee_demographics.

SELECT *
FROM parks_and_recreation.employee_demographics;


-- Q2: Display only first_name, last_name, and age.

SELECT first_name, last_name, age
FROM parks_and_recreation.employee_demographics;


-- Q3: Return employees whose age is greater than 40.

SELECT *
FROM parks_and_recreation.employee_demographics
WHERE age > 40;


-- Q4: Return employees whose age is between 30 and 40, inclusive.

SELECT *
FROM parks_and_recreation.employee_demographics
WHERE age BETWEEN 30 AND 40;


-- Q5: Return employees whose gender is Female.

SELECT *
FROM parks_and_recreation.employee_demographics
WHERE gender = 'Female';


-- Q6: Return employees who are Female and older than 35.

SELECT *
FROM parks_and_recreation.employee_demographics
WHERE gender = 'Female'
  AND age > 35;


-- Q7: Return employees who are older than 40 or younger than 25.

SELECT *
FROM parks_and_recreation.employee_demographics
WHERE age > 40
   OR age < 25;


-- Q8: Use NOT to return employees who are not Female.

SELECT *
FROM parks_and_recreation.employee_demographics
WHERE NOT (gender = 'Female');


-- Q9 [IMPORTANT]: Find employees whose first name starts with A.

SELECT *
FROM parks_and_recreation.employee_demographics
WHERE first_name LIKE 'A%';


-- Q10: Find employees whose last name contains 'e'.

SELECT *
FROM parks_and_recreation.employee_demographics
WHERE last_name LIKE '%e%';


-- Q11: Sort employees by age, youngest to oldest.

SELECT *
FROM parks_and_recreation.employee_demographics
ORDER BY age ASC;


-- Q12: Sort by last name, then first name.

SELECT *
FROM parks_and_recreation.employee_demographics
ORDER BY last_name ASC, first_name ASC;


-- Q13: Return the five oldest employees.

SELECT *
FROM parks_and_recreation.employee_demographics
ORDER BY age DESC
LIMIT 5;


-- Q14: Alias age as employee_age in the output.

SELECT age AS employee_age
FROM parks_and_recreation.employee_demographics;


-- ====================================================================
-- 2. AGGREGATE FUNCTIONS, GROUP BY, HAVING & ALIASES
-- ====================================================================

-- Q15: Count all employees in employee_demographics.

SELECT COUNT(employee_id) AS employee_count
FROM parks_and_recreation.employee_demographics;


-- Q16: Find the average employee age.

SELECT AVG(age) AS average_age
FROM parks_and_recreation.employee_demographics;


-- Q17: Find the youngest and oldest ages.

SELECT MIN(age) AS youngest_age, MAX(age) AS oldest_age
FROM parks_and_recreation.employee_demographics;


-- Q18: Find total, average, maximum, and minimum salary.

SELECT SUM(salary) AS total_salary,
       AVG(salary) AS average_salary,
       MAX(salary) AS maximum_salary,
       MIN(salary) AS minimum_salary
FROM parks_and_recreation.employee_salary;


-- Q19: Calculate average age for each gender.

SELECT gender, AVG(age) AS average_age
FROM parks_and_recreation.employee_demographics
GROUP BY gender;


-- Q20: Count employees by gender.

SELECT gender, COUNT(employee_id) AS employee_count
FROM parks_and_recreation.employee_demographics
GROUP BY gender;


-- Q21: Calculate average salary by occupation.

SELECT occupation, AVG(salary) AS average_salary
FROM parks_and_recreation.employee_salary
GROUP BY occupation;


-- Q22 [IMPORTANT]: Show genders whose average age is greater than 40.

SELECT gender, AVG(age) AS average_age
FROM parks_and_recreation.employee_demographics
GROUP BY gender
HAVING AVG(age) > 40;


-- Q23: Show occupations with average salary above 50,000.

SELECT occupation, AVG(salary) AS average_salary
FROM parks_and_recreation.employee_salary
GROUP BY occupation
HAVING AVG(salary) > 50000;


-- Q24 [IMPORTANT]: Alias average salary and use the alias in HAVING.

SELECT occupation, AVG(salary) AS avg_salary
FROM parks_and_recreation.employee_salary
GROUP BY occupation
HAVING avg_salary > 50000;


-- Q25: Sort grouped results by average salary, highest first.

SELECT occupation, AVG(salary) AS avg_salary
FROM parks_and_recreation.employee_salary
GROUP BY occupation
HAVING AVG(salary) > 50000
ORDER BY avg_salary DESC;


-- ====================================================================
-- 3. JOINS
-- ====================================================================

-- Q26: INNER JOIN demographics and salary using employee_id; show name, age, gender, occupation, salary.

SELECT CONCAT(dm.first_name, ' ', dm.last_name) AS full_name,
       dm.age,
       dm.gender,
       sal.occupation,
       sal.salary
FROM parks_and_recreation.employee_demographics AS dm
INNER JOIN parks_and_recreation.employee_salary AS sal
  ON dm.employee_id = sal.employee_id;


-- Q27: Return only employees present in both tables.

SELECT dm.employee_id, dm.first_name, dm.last_name
FROM parks_and_recreation.employee_demographics AS dm
INNER JOIN parks_and_recreation.employee_salary AS sal
  ON dm.employee_id = sal.employee_id;


-- Q28: LEFT JOIN demographics to salary, keeping all demographic records.

SELECT *
FROM parks_and_recreation.employee_demographics AS dm
LEFT JOIN parks_and_recreation.employee_salary AS sal
  ON dm.employee_id = sal.employee_id;


-- Q29: RIGHT JOIN salary to demographics and identify which table's rows are preserved.

SELECT *
FROM parks_and_recreation.employee_demographics AS dm
RIGHT JOIN parks_and_recreation.employee_salary AS sal
  ON dm.employee_id = sal.employee_id;


-- Q30: Use aliases dm and sal in a join.

SELECT *
FROM parks_and_recreation.employee_demographics AS dm
INNER JOIN parks_and_recreation.employee_salary AS sal
  ON dm.employee_id = sal.employee_id;


-- Q31: Find employees earning more than 50,000 using a joined query.

SELECT *
FROM parks_and_recreation.employee_demographics AS dm
INNER JOIN parks_and_recreation.employee_salary AS sal
  ON dm.employee_id = sal.employee_id
WHERE sal.salary > 50000;


-- Q32: Join salary to parks_departments using dept_id = department_id; show name, salary, department.

SELECT CONCAT(sal.first_name, ' ', sal.last_name) AS employee_name,
       sal.salary,
       pd.department_name
FROM parks_and_recreation.employee_salary AS sal
INNER JOIN parks_and_recreation.parks_departments AS pd
  ON sal.dept_id = pd.department_id;


-- Q33: Join all three tables using employee ID and department ID relationships.

SELECT *
FROM parks_and_recreation.employee_demographics AS dm
INNER JOIN parks_and_recreation.employee_salary AS sal
  ON dm.employee_id = sal.employee_id
INNER JOIN parks_and_recreation.parks_departments AS pd
  ON sal.dept_id = pd.department_id;


-- Q34 [IMPORTANT]: Write a self join on employee_salary to compare two employee records.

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


-- Q35: Explain with a query result how INNER JOIN differs from LEFT JOIN.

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


-- ====================================================================
-- 4. UNION & UNION ALL
-- ====================================================================

-- Q36: Combine first names from demographics and salary tables using UNION.

SELECT first_name
FROM parks_and_recreation.employee_demographics
UNION
SELECT first_name
FROM parks_and_recreation.employee_salary;


-- Q37: Combine compatible SELECT outputs from two different tables using UNION.

SELECT first_name, last_name
FROM parks_and_recreation.employee_demographics
UNION
SELECT first_name, last_name
FROM parks_and_recreation.employee_salary;


-- Q38: Use UNION ALL and compare the result with UNION.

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


-- Q39: Combine employees older than 40 and employees earning at least 50,000 into one result.

SELECT first_name, last_name
FROM parks_and_recreation.employee_demographics
WHERE age > 40
UNION
SELECT first_name, last_name
FROM parks_and_recreation.employee_salary
WHERE salary >= 50000;


-- Q40 [IMPORTANT]: Order the final UNION result by last name.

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


-- ====================================================================
-- 5. STRING FUNCTIONS
-- ====================================================================

-- Q41: Return the character length of each first name.

SELECT first_name, LENGTH(first_name) AS name_length
FROM parks_and_recreation.employee_demographics;


-- Q42: Display first_name in uppercase and last_name in lowercase.

SELECT UPPER(first_name) AS first_name_upper,
       LOWER(last_name) AS last_name_lower
FROM parks_and_recreation.employee_demographics;


-- Q43: Combine first_name and last_name into full_name.

SELECT first_name,
       last_name,
       CONCAT(first_name, ' ', last_name) AS full_name
FROM parks_and_recreation.employee_demographics;


-- Q44: Remove leading and trailing spaces from a text value.

SELECT TRIM(first_name) AS trimmed_first_name
FROM parks_and_recreation.employee_demographics;


-- Q45: Extract part of a name using a substring function.

SELECT SUBSTRING(first_name, 1, 3) AS nickname
FROM parks_and_recreation.employee_demographics;


-- Q46 [IMPORTANT]: Replace a character or word in a text value using REPLACE.

SELECT REPLACE(first_name, 'a', 'A') AS replaced_first_name
FROM parks_and_recreation.employee_demographics;


-- Q47: Find employees whose first names are longer than five characters.

SELECT first_name
FROM parks_and_recreation.employee_demographics
WHERE LENGTH(first_name) > 5;


-- ====================================================================
-- 6. CASE STATEMENTS
-- ====================================================================

-- Q48 [IMPORTANT]: Label employees 'Young', 'Middle-aged', or 'Older' based on age.

SELECT first_name,
       age,
       CASE
           WHEN age < 30 THEN 'Young'
           WHEN age BETWEEN 30 AND 40 THEN 'Middle-aged'
           ELSE 'Older'
       END AS age_category
FROM parks_and_recreation.employee_demographics;


-- Q49: Categorize salaries as 'Low', 'Average', or 'High'.

SELECT CONCAT(first_name, ' ', last_name) AS full_name,
       CASE
           WHEN salary < 50000 THEN 'Low'
           WHEN salary BETWEEN 50000 AND 80000 THEN 'Average'
           ELSE 'High'
       END AS salary_category
FROM parks_and_recreation.employee_salary;


-- Q50: Return employee name, salary, and salary category.

SELECT CONCAT(first_name, ' ', last_name) AS full_name,
       salary,
       CASE
           WHEN salary < 50000 THEN 'Low'
           WHEN salary BETWEEN 50000 AND 80000 THEN 'Average'
           ELSE 'High'
       END AS salary_category
FROM parks_and_recreation.employee_salary;


-- Q51: Use CASE to create custom display labels for gender.

SELECT first_name,
       gender,
       CASE
           WHEN gender = 'Male' THEN 'Male employee'
           WHEN gender = 'Female' THEN 'Female employee'
           ELSE 'Other'
       END AS gender_label
FROM parks_and_recreation.employee_demographics;


-- Q52 [IMPORTANT]: Group by an age-category CASE expression and count employees.

SELECT CASE
           WHEN age < 30 THEN 'Young'
           WHEN age BETWEEN 30 AND 40 THEN 'Middle-aged'
           ELSE 'Older'
       END AS age_category,
       COUNT(employee_id) AS employee_count
FROM parks_and_recreation.employee_demographics
GROUP BY age_category;


-- ====================================================================
-- 7. SUBQUERIES
-- ====================================================================

-- Q53 [IMPORTANT]: Find employees earning more than the overall average salary.

SELECT CONCAT(first_name, ' ', last_name) AS full_name,
       salary
FROM parks_and_recreation.employee_salary
WHERE salary > (
    SELECT AVG(salary)
    FROM parks_and_recreation.employee_salary
);


-- Q54: Find employees older than the average age.

SELECT CONCAT(first_name, ' ', last_name) AS full_name,
       age
FROM parks_and_recreation.employee_demographics
WHERE age > (
    SELECT AVG(age)
    FROM parks_and_recreation.employee_demographics
);


-- Q55 [IMPORTANT]: Use a FROM subquery to calculate average age and maximum age, then query it.

SELECT AVG(age) AS average_age,
       MAX(age) AS maximum_age
FROM (
    SELECT age
    FROM parks_and_recreation.employee_demographics
) AS age_summary;


-- Q56 [IMPORTANT]: Find employees earning more than the average salary for their occupation.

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


-- Q57 [IMPORTANT]: Use IN with a subquery to find employees in listed parks departments.

SELECT *
FROM parks_and_recreation.employee_salary
WHERE dept_id IN (
    SELECT department_id
    FROM parks_and_recreation.parks_departments
);


-- Q58 [IMPORTANT]: Alias calculated subquery columns and use those aliases in the outer query.

SELECT gender, avg_age, max_age
FROM (
    SELECT gender,
           AVG(age) AS avg_age,
           MAX(age) AS max_age
    FROM parks_and_recreation.employee_demographics
    GROUP BY gender
) AS age_summary
WHERE avg_age > 40;


-- ====================================================================
-- 8. WINDOW FUNCTIONS
-- ====================================================================

-- Q59: Show every employee and the overall average salary using a window function.

SELECT first_name,
       last_name,
       salary,
       AVG(salary) OVER () AS overall_avg_salary
FROM parks_and_recreation.employee_salary;


-- Q60 [IMPORTANT]: Calculate average salary by gender while retaining every employee row.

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


-- Q61: Show each employee's salary and maximum salary within their gender partition.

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


-- Q62: Assign ROW_NUMBER by salary, highest to lowest.

SELECT ROW_NUMBER() OVER (ORDER BY salary DESC) AS row_number,
       CONCAT(first_name, ' ', last_name) AS full_name,
       salary
FROM parks_and_recreation.employee_salary
ORDER BY salary DESC;


-- Q63 [IMPORTANT]: Rank employees by salary using RANK and observe ties.

SELECT RANK() OVER (ORDER BY salary DESC) AS salary_rank,
       CONCAT(first_name, ' ', last_name) AS full_name,
       salary
FROM parks_and_recreation.employee_salary
ORDER BY salary DESC;


-- Q64: Rank employees by salary using DENSE_RANK and compare with RANK.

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


-- Q65 [IMPORTANT]: Partition by gender and rank salaries within each gender.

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


-- Q66: Compare GROUP BY and window-function averages: how many rows remain?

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


-- ====================================================================
-- 9. CTES (WITH)
-- ====================================================================

-- Q67: Create a CTE of employees earning more than 50,000, then select from it.

WITH high_earners AS (
    SELECT *
    FROM parks_and_recreation.employee_salary
    WHERE salary > 50000
)
SELECT *
FROM high_earners;


-- Q68: Create a CTE for average salary by gender and query it.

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


-- Q69: Use a CTE to calculate employee age categories.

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


-- Q70: Create a CTE with aliases for gender, average/max/min salary, and employee count.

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


-- Q71 [IMPORTANT]: Use a CTE as an intermediate step in a demographics-salary join.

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


-- Q72: Explain why CTEs can make complex queries easier to read.

-- CTEs make complex queries easier to read by splitting the logic into named steps. Each step has a clear purpose, can be inspected or tested on its own, and the final query reads in the same order in which the data is prepared. This reduces deeply nested subqueries and makes the query easier to maintain.

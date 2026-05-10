-- CREATE DATABASE student_placement_analysis;
USE student_placement_analysis;

SELECT * FROM student_placement;
SELECT student_id FROM student_placement WHERE cgpa > 8;
SELECT * FROM student_placement WHERE placed = 1;
SELECT * FROM student_placement WHERE branch = "CSE";
SELECT * FROM student_placement WHERE backlogs = 0;
SELECT AVG(cgpa) AS avg_cgpa FROM student_placement;
SELECT MAX(salary_lpa) AS max_salary FROM student_placement;
SELECT MIN(salary_lpa) AS min_salary FROM student_placement;
SELECT COUNT(placed) AS placed_students FROM student_placement WHERE placed = 1;
SELECT AVG(salary_lpa) AS avg_salary FROM student_placement;
SELECT branch, COUNT(*) total_students FROM student_placement GROUP BY branch;
SELECT branch, AVG(salary_lpa) as avg_salary FROM student_placement GROUP BY branch;
SELECT college_tier, COUNT(*) AS placed_students FROM student_placement WHERE placed = 1 GROUP BY college_tier;
SELECT branch, AVG(coding_score) AS avg_coding_score FROM student_placement GROUP BY branch;
SELECT company_type, COUNT(*) AS total_hired_student FROM student_placement GROUP BY company_type;
SELECT student_id, salary_lpa FROM student_placement ORDER BY salary_lpa DESC LIMIT 5;
SELECT student_id, coding_score FROM student_placement WHERE coding_score = (SELECT MAX(coding_score) FROM student_placement);
SELECT branch, AVG(salary_lpa) AS avg_salary FROM student_placement GROUP BY branch HAVING AVG(salary_lpa) > 30;
SELECT company_type, COUNT(*) AS total_hired_students FROM student_placement GROUP BY company_type HAVING COUNT(*) > 2000;
SELECT student_id, cgpa FROM student_placement WHERE cgpa > (select avg(cgpa) from student_placement);
SELECT student_id, salary_lpa FROM student_placement WHERE  salary_lpa = (select max(salary_lpa) from student_placement);
SELECT (COUNT(CASE WHEN placed = 1 THEN 1 END) * 100.0/ COUNT(*)) AS placement_percentage FROM student_placement;
SELECT * FROM student_placement WHERE projects > 3;
SELECT AVG(skill_score) AS avg_skill_score FROM student_placement WHERE placed = 1;
SELECT branch, AVG(salary_lpa) AS avg_salary FROM student_placement GROUP BY branch ORDER BY avg_salary DESC LIMIT 1;
SELECT job_role, COUNT(*) AS total_students FROM student_placement GROUP BY job_role ORDER BY total_students DESC;
SELECT student_id, cgpa, coding_score, backlogs FROM student_placement WHERE cgpa > 8 AND coding_score > 85 AND backlogs = 0;
SELECT student_id, salary_lpa, RANK() OVER (ORDER BY salary_lpa DESC) AS salary_rank FROM student_placement;
SELECT * FROM student_placement WHERE communication_score > 8.5;
SELECT AVG(aptitude_score) AS avg_aptitude_score FROM student_placement WHERE placed = 1;
SELECT student_id, coding_score, resume_score FROM student_placement WHERE coding_score > 85 AND resume_score > 85;
SELECT student_id, internships FROM student_placement WHERE placed = 1;
SELECT branch, SUM(projects) AS total_projects FROM student_placement GROUP BY branch;
SELECT company_type, AVG(salary_lpa) FROM student_placement GROUP BY company_type;
SELECT backlogs, COUNT(*) AS total_students, SUM(CASE WHEN placed = 1 THEN 1 ELSE 0 END) AS placed_students,
SUM(CASE WHEN placed = 0 THEN 1 ELSE 0 END) AS not_placed_students FROM student_placement
GROUP BY backlogs ORDER BY backlogs;
SELECT branch, ROUND( SUM(CASE WHEN placed = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS placement_rate 
FROM student_placement GROUP BY branch LIMIT 3;
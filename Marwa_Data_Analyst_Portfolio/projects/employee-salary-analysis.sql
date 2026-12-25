-- SQL first project Solution
-- By : Marwa Mostafa Emam
use trial;
#  Show all columns and rows in the table.
select * from salaries;
-- 2    Show only the EmployeeName and JobTitle columns.
select employeename, jobtitle from salaries;
-- 3	Show the number of employees in the table.
select count(id) as emp_count from salaries;
-- 4	Show the unique job titles in the table.
select distinct(jobtitle) as unique_job_titles from salaries;
-- 5	Show the job title and overtime pay for all employees with overtime pay greater than 50000.
select jobtitle, overtimepay from salaries where overtimepay>50000;
-- 6	Show the average base pay for all employees.
select  avg(basepay) as Avg_basepay from salaries;
-- 7	Show the top 10 highest paid employees.
select employeename, Totalpay from salaries order by totalpay Desc limit 10;
-- 8	Show the average of BasePay, OvertimePay, and OtherPay for each employee:
select  AVG(BasePay) AS avg_basePay,AVG(OvertimePay) AS avg_OvertimePay,AVG(OtherPay) AS avg_OtherPay
FROM salaries;
-- 9	Show all employees who have the word "Manager" in their job title.
select EmployeeName,JobTitle from salaries where JobTitle like "%manager%" ;
-- 10	Show all employees with a job title not equal to "Manager".
select EmployeeName,JobTitle from salaries where JobTitle Not like "%manager%" ;
-- 11	Show all employees with a total pay between 50,000 and 75,000.
select employeeName,totalpay from salaries where totalpay between "%50000%" and "%75000%";
-- 12	Show all employees with a base pay less than 50,000 
select employeename, basePay from salaries where basePay <50000;
-- 13	Show all employees with a total pay benefits value between 125,000 and 150,000 and a job title containing the word "Director"	
select employeename, totalpaybenefits from salaries where (totalpaybenefits between 125000 And 150000 And jobtitle like '%Director%');
-- 14	Show all employees ordered by their total pay benefits in descending order.
select employeename,totalpaybenefits from salaries order by totalpaybenefits desc;
-- 15	Show all job titles with an average base pay of at least 100,000 and order them by the average base pay in descending order.
select jobtitle,Avg(basepay) as Avg_basepay from salaries where basepay >=100000 group by jobtitle  order by Avg_basepay desc;
-- 16	Delete the column notes
alter table salaries drop column notes;
-- 17   Update the base pay of all employees with the job title containing "Manager" by increasing it by 10%.
UPDATE BasePay set base_pay = basepay+(0.1*basepay) where job_title LIKE "%Manager%";
-- 18	Delete all employees who have no OvertimePay
DELETE FROM employeeName WHERE OvertimePay IS NULL OR OvertimePay = 0;
# Done.



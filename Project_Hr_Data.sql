create database project_hr_data;
use  project_hr_data;
show databases;
select * from hr_data;

-- 1. Total number of employees find karo
select Emp_ID ,Name from hr_data;
select count(*) as Total_Employee from hr_data;
 
-- 2. Department-wise employee count nikalo
select Department ,count(*)as No_Of_EMP from hr_data group by Department;

-- 3. Company ka average salary find karo
select round(avg(salary),2) from hr_data;
-- 4. Highest aur lowest salary find karo
select
 max(Salary) as Highest_salary,
 min(salary) as Lowest_salary
 from hr_data ;

-- 5. Department-wise average salary nikalo
select Department, round(avg(Salary),2) from hr_data group by Department;

-- 6. Un employees ke naam dikhao jinki attendance 85 se kam hai
select name ,Attendance from hr_data where Attendance<85;
-- 7. Performance-wise employee count nikalo
select Performance ,count(*) as No_Of_Emp from hr_data
group by Performance;

-- 8. Male aur Female employees ka count nikalo
select gender,count(*) from hr_data group by gender;

-- 9. Jinke experience 5 saal se zyada hain un employees ko dikhao
select name,  experience from hr_data 
where experience >5
order by experience asc;
-- 10. Active aur Inactive employees ka count nikalo
select status,count(*) from hr_data
group by status;
use company_db;
select count(*) as total_rows from employees;
select count(distinct employee_id) as total_employees from employees;
select count(distinct department_id) as total_departments from departments;
select count(distinct commission) as commission_employees from employees;
select count(department_id) as total_departments_marked from employees;
select * from employees;
select count(distinct manager_id) as total_manager_id from employees;
select min(hire_date) as first_employee_joined,max(hire_date) as last_employee_joined from employees;
select sum(salary) as total_salary,avg(salary) as average_salary,
max(salary) as highest_salary,min(salary) as lowest_salary from employees; 
select round(avg(commission),0) from employees;
select count(*) from employees where city='kochi';
select count(employee_id) from employees where manager_id=4;
select count(employee_id) from employees where department_id= 20 or department_id=30;
select count(employee_id) from employees where salary > 100000;
select * from employees;
select avg(salary) from employees where department_id=30;
select max(salary) as highest_salary_data_analyst,
min(salary) as lowest_salary_data_analyst from employees where job_title='Data Analyst';
select count(*) from employees where commission is null;
select avg(salary) from employees where hire_date >= '2020-01-01';
select count(*) as total_employees,sum(salary) as total_salary,round(avg(salary),2) as average_salary,
min(salary) as lowest_salary,max(salary) as highest_salary from employees where city not in ('mumbai','delhi');
select * from employees;

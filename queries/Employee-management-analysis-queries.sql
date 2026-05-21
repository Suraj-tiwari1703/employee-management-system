create table departments (
    department_id int primary key,
    department_name varchar(100)
);

create table employees (
    employee_id int primary key,
    first_name varchar(50),
    last_name varchar(50),
    gender varchar(10),
    hire_date date,
    department_id int references departments(department_id),
    job_role varchar(100),
    city varchar(50)
);

create table attendance (
    attendance_id int primary key,
    employee_id int references employees(employee_id),
    attendance_date date,
    status varchar(20)
);

create table salaries (
    salary_id int primary key,
    employee_id int references employees(employee_id),
    salary numeric(10,2),
    bonus numeric(10,2)
);

create table performance (
    performance_id int primary key,
    employee_id int references employees(employee_id),
    review_year int,
    performance_score int
);



--employee with department details
select e.first_name,e.last_name,d.department_name
from employees e join departments d
on e.department_id=d.department_id;

--total employees in each department
select department_id,count(*) as total_employees
from employees
group by department_id;

--employee count city wise
select city,count(*) as employee_count
from employees
group by city;

--average salary by job role
select job_role,avg(salary) as avg_salary
from employees e join salaries s
on e.employee_id=s.employee_id
group by job_role;

--salary ranking of employees
select e.first_name,s.salary,
rank() over(order by s.salary desc)
from employees e join salaries s
on e.employee_id=s.employee_id;

--average salary department wise
select d.department_name,avg(s.salary) as avg_salary
from employees e join salaries s
on e.employee_id=s.employee_id
join departments d on e.department_id=d.department_id
group by d.department_name;

--attendance status summary
select status,count(*) as total
from attendance
group by status;

--total present days of employees
select employee_id,count(*) as total_present
from attendance
where status='Present'
group by employee_id;

--average performance yearly
select review_year,avg(performance_score)
from performance
group by review_year;

--employee performance ranking
select e.first_name,p.performance_score
from employees e join performance p
on e.employee_id=p.employee_id
order by p.performance_score desc;

--department attendance count
select d.department_name,count(a.attendance_id)
from departments d join employees e
on d.department_id=e.department_id
join attendance a on e.employee_id=a.employee_id
group by d.department_name;

--employee total compensation
select e.first_name,s.salary,s.bonus,
s.salary+s.bonus as total_salary
from employees e join salaries s
on e.employee_id=s.employee_id;

--average salary city wise
select city,avg(salary)
from employees e join salaries s
on e.employee_id=s.employee_id
group by city;

--employee department performance report
select e.first_name,d.department_name,p.performance_score
from employees e join departments d
on e.department_id=d.department_id
join performance p on e.employee_id=p.employee_id;

--highest salary in each department
select department_id,max(salary)
from employees e join salaries s
on e.employee_id=s.employee_id
group by department_id;

--dense salary ranking
select e.first_name,s.salary,
dense_rank() over(order by s.salary desc)
from employees e join salaries s
on e.employee_id=s.employee_id;

--total bonus by employee
select employee_id,sum(bonus) as total_bonus
from salaries
group by employee_id;

--job roles in each department
select d.department_name,count(distinct e.job_role)
from departments d join employees e
on d.department_id=e.department_id
group by d.department_name;

--daily absent employee count
select attendance_date,count(*) as absent_count
from attendance
where status='Absent'
group by attendance_date;

--top employee performance ranking
select e.first_name,p.performance_score,
rank() over(order by p.performance_score desc)
from employees e join performance p
on e.employee_id=p.employee_id;
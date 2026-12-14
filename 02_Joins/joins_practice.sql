CREATE DATABASE IF NOT EXISTS join_practice;
USE join_practice;

CREATE TABLE departments (
department_id INT PRIMARY KEY,
department_name VARCHAR(50),
location VARCHAR(50)
);
CREATE TABLE employees (
employee_id INT PRIMARY KEY,
employee_name VARCHAR(50),
department_id INT,
salary DECIMAL(10,2),
manager_id INT,
FOREIGN KEY (department_id)
REFERENCES departments(department_id),
FOREIGN KEY (manager_id)
REFERENCES employees(employee_id)
);
INSERT INTO departments (department_id,
department_name, location) values 
(10, 'IT', 'Noida'),
(20, 'HR', 'Delhi'),
(30, 'Sales', 'Noida'),
(40, 'Finance', 'Delhi'),
(50, 'Marketing', 'Gurugram');

INSERT INTO employees (employee_id, employee_name, department_id, salary, manager_id) VALUES
(101, 'Amit', 10, 65000, NULL),
(102, 'Neha', 10, 50000, 101),
(103, 'Ravi', 20, 45000, NULL),
(104, 'Priya', 20, 55000, 103),
(105, 'Karan', 30, 40000, NULL),
(106, 'Simran', NULL, 35000, 101),
(107, 'Anjali', 10, 65000, 101),
(108, 'Vikram', NULL, 42000, NULL);



select * from departments;
select * from employees;



select employees.employee_name,departments.department_name from departments
inner join employees
on departments.department_id = employees.department_id;                                                                                                 #1




select employees.employee_name,departments.department_name from departments
right join employees
on departments.department_id = employees.department_id;                                                                                                 #2






select employees.employee_name,departments.department_name from departments
left join employees
on departments.department_id = employees.department_id;                                                                                                 #3





select employees.employee_name,departments.department_name from departments
right join employees
on departments.department_id = employees.department_id
where departments.department_name is null;                                                                                                              #4
 




select employees.employee_name,departments.department_name from departments
left join employees
on departments.department_id = employees.department_id
where employees.employee_name is null;                                                                                                                  #5
 




select employees.employee_name,location, department_name from departments
left join employees
on departments.department_id = employees.department_id
where location = 'noida';                                                                                                                               #6






select employees.employee_name,department_name, salary from departments
left join employees
on departments.department_id = employees.department_id
where department_name = 'IT'
and salary > 55000;                                                                                                                                     #7






select employees.employee_name,department_name, salary from departments
right join employees
on departments.department_id = employees.department_id
order by salary desc;                                                                                                                                   #8






select employees.employee_name,department_name from departments
cross join employees;                                                                                                                                   #9






select employees.employee_name,department_name from departments 
left join employees
on departments.department_id = employees.department_id

union

select employees.employee_name,department_name from departments 
right join employees
on departments.department_id = employees.department_id;                                                                                               #10






select  departments.department_name,count(employees.employee_name) as total_employes from departments 
left join employees
on departments.department_id = employees.department_id
group by department_name;                                                                                                                             #11




select  departments.department_name, sum(salary) as salary_expense from departments 
left join employees
on departments.department_id = employees.department_id
group by departments.department_name;                                                                                                                 #12





select  departments.department_name, count(employees.employee_name) as total_employess  from departments 
left join employees
on departments.department_id = employees.department_id
group by departments.department_name
having total_employess >= 2;                                                                                                                          #13





select departments.department_name, avg(salary) as average_salary  from departments 
left join employees
on departments.department_id = employees.department_id
group by departments.department_name;                                                                                                                 #14
 




select employees.employee_name, departments.department_name, salary  from departments 
left join employees
on departments.department_id = employees.department_id
order by salary desc;                                                                                                                                #15






select employees.employee_name, departments.department_name, employees.salary from departments 
inner join employees
on departments.department_id = employees.department_id
where salary >
(select avg(salary) from departments 
inner join employees
on departments.department_id = employees.department_id);                                                                                             #16







select e.employee_name, m.employee_name from employees e
left join employees m
on e.employee_id = m.manager_id;                                                                                                                     #17






                                                                                                                                                      #18







select employees.employee_name, departments.department_name , employees.salary from departments 
left join employees
on departments.department_id = employees.department_id
where salary > 50000 or salary is null;                                                                                                              #19




select e.employee_name, count(f.manager_id)  from employees e
join employees f
on e.employee_id = f.manager_id 

group by f.manager_id, e.employee_name
having count(f.manager_id) > 2;                                                                                                                      #20


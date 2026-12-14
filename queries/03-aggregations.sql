
-- 1. Count the total number of employees / Contar o número total de funcionários
SELECT COUNT(*) AS total_employees
FROM employees;


-- 2. Calculate the average employee salary / Calcular o salário médio dos funcionários
SELECT AVG(salary) AS average_salary
FROM employees;


-- 3. Find the highest and lowest salaries / Encontrar os maiores e menores salários
SELECT
    MAX(salary) AS highest_salary,
    MIN(salary) AS lowest_salary
FROM employees;


-- 4. Calculate total sales revenue / Calcular a receita total de vendas
SELECT SUM(total) AS total_revenue
FROM sales;


-- 5. Count employees by department / Contar funcionários por departamento
SELECT
    departments.name AS department_name,
    COUNT(employees.id) AS total_employees
FROM departments
LEFT JOIN employees
    ON departments.id = employees.department_id
GROUP BY departments.name;


-- 6. Calculate total revenue by customer / Calcular a receita total por cliente
SELECT
    customers.name AS customer_name,
    SUM(sales.total) AS total_revenue
FROM customers
INNER JOIN sales
    ON customers.id = sales.customer_id
GROUP BY customers.name
ORDER BY total_revenue DESC;


-- 7. Display departments with an average salary above 4000 / Exibir departamentos com salário médio acima de 4000
SELECT
    departments.name AS department_name,
    AVG(employees.salary) AS average_salary
FROM departments
INNER JOIN employees
    ON departments.id = employees.department_id
GROUP BY departments.name
HAVING AVG(employees.salary) > 4000;

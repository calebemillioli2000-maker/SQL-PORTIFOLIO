
-- 1. Display employees and their departments / Exibir funcionários e seus departamentos
SELECT
    employees.name AS employee_name,
    departments.name AS department_name
FROM employees
INNER JOIN departments
    ON employees.department_id = departments.id;


-- 2. Display all employees, including those without a department / Exibir todos os funcionários, inclusive os sem departamento
SELECT
    employees.name AS employee_name,
    departments.name AS department_name
FROM employees
LEFT JOIN departments
    ON employees.department_id = departments.id;


-- 3. Display sales with customer names / Exibir vendas com os nomes dos clientes
SELECT
    sales.id AS sale_id,
    customers.name AS customer_name,
    sales.total
FROM sales
INNER JOIN customers
    ON sales.customer_id = customers.id;


-- 4. Display sales with employee and customer names / Exibir vendas com os nomes dos funcionários e clientes
SELECT
    sales.id AS sale_id,
    customers.name AS customer_name,
    employees.name AS employee_name,
    sales.total
FROM sales
INNER JOIN customers
    ON sales.customer_id = customers.id
INNER JOIN employees
    ON sales.employee_id = employees.id;


-- 1. Display all employees / Exibir todos os funcionários
SELECT *
FROM employees;

-- 2. Display employee names and salaries / Exibir nomes e salários dos funcionários
SELECT name, salary
FROM employees;

-- 3. Find employees with salaries above 4000 / Encontrar funcionários com salários acima de 4000
SELECT name, salary
FROM employees
WHERE salary > 4000;

-- 4. List employees from highest to lowest salary / Listar funcionários do maior para o menor salário
SELECT name, salary
FROM employees
ORDER BY salary DESC;

-- 5. Display unique employee positions / Exibir cargos únicos dos funcionários
SELECT DISTINCT position
FROM employees;

-- 6. Display the three highest-paid employees / Exibir os três funcionários mais bem pagos
SELECT name, salary
FROM employees
ORDER BY salary DESC
LIMIT 3;


-- 1. Find employees earning above the average salary / Encontrar funcionários que recebem acima do salário médio
SELECT
    name,
    salary
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
);


-- 2. Find customers who have made at least one purchase / Encontrar clientes que realizaram pelo menos uma compra
SELECT
    name,
    city
FROM customers
WHERE id IN (
    SELECT customer_id
    FROM sales
);


-- 3. Find employees who have not made any sales / Encontrar funcionários que não realizaram nenhuma venda
SELECT
    name,
    position
FROM employees
WHERE id NOT IN (
    SELECT employee_id
    FROM sales
    WHERE employee_id IS NOT NULL
);


-- 4. Create a view with sales details / Criar uma visualização com detalhes das vendas
CREATE VIEW IF NOT EXISTS sales_details AS
SELECT
    sales.id AS sale_id,
    customers.name AS customer_name,
    employees.name AS employee_name,
    sales.sale_date,
    sales.total
FROM sales
INNER JOIN customers
    ON sales.customer_id = customers.id
INNER JOIN employees
    ON sales.employee_id = employees.id;


-- 5. Retrieve data from the sales view / Consultar dados da visualização de vendas
SELECT *
FROM sales_details;


-- 6. Create a view with total revenue by customer / Criar uma visualização com a receita total por cliente
CREATE VIEW IF NOT EXISTS customer_revenue AS
SELECT
    customers.name AS customer_name,
    SUM(sales.total) AS total_revenue
FROM customers
INNER JOIN sales
    ON customers.id = sales.customer_id
GROUP BY customers.name;


-- 7. Retrieve customers ordered by revenue / Consultar clientes ordenados por receita
SELECT *
FROM customer_revenue
ORDER BY total_revenue DESC;

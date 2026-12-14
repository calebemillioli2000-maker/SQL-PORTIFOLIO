-- Insert sample data safely / Inserir dados de exemplo com seguranca
-- Re-running this script will not duplicate unchanged sample records. / Executar este script novamente nao duplicara os registros de exemplo que permanecerem iguais.
-- The NOT EXISTS checks compare the identifying values used in each INSERT. / As verificacoes NOT EXISTS comparam os valores usados para identificar cada registro.
-- Existing records are never deleted or overwritten. / Registros existentes nunca sao apagados ou sobrescritos.

-- Enable foreign key enforcement / Ativar a verificacao das chaves estrangeiras
PRAGMA foreign_keys = ON;

-- Insert each department only if it does not already exist / Inserir cada departamento somente se ainda nao existir
INSERT INTO departments (name)
SELECT 'Technology'
WHERE NOT EXISTS (
    SELECT 1 FROM departments WHERE name = 'Technology'
);

INSERT INTO departments (name)
SELECT 'Human Resources'
WHERE NOT EXISTS (
    SELECT 1 FROM departments WHERE name = 'Human Resources'
);

INSERT INTO departments (name)
SELECT 'Sales'
WHERE NOT EXISTS (
    SELECT 1 FROM departments WHERE name = 'Sales'
);

INSERT INTO departments (name)
SELECT 'Finance'
WHERE NOT EXISTS (
    SELECT 1 FROM departments WHERE name = 'Finance'
);


-- Insert employees only if the same employee record does not already exist / Inserir funcionarios somente se o mesmo registro ainda nao existir
INSERT INTO employees (name, position, salary, department_id)
SELECT 'John Smith', 'Data Analyst', 4500,
       (SELECT id FROM departments WHERE name = 'Technology' LIMIT 1)
WHERE NOT EXISTS (
    SELECT 1 FROM employees
    WHERE name = 'John Smith'
      AND position = 'Data Analyst'
      AND salary = 4500
      AND department_id = (SELECT id FROM departments WHERE name = 'Technology' LIMIT 1)
);

INSERT INTO employees (name, position, salary, department_id)
SELECT 'Mary Johnson', 'Developer', 5200,
       (SELECT id FROM departments WHERE name = 'Technology' LIMIT 1)
WHERE NOT EXISTS (
    SELECT 1 FROM employees
    WHERE name = 'Mary Johnson'
      AND position = 'Developer'
      AND salary = 5200
      AND department_id = (SELECT id FROM departments WHERE name = 'Technology' LIMIT 1)
);

INSERT INTO employees (name, position, salary, department_id)
SELECT 'Robert Brown', 'HR Analyst', 3800,
       (SELECT id FROM departments WHERE name = 'Human Resources' LIMIT 1)
WHERE NOT EXISTS (
    SELECT 1 FROM employees
    WHERE name = 'Robert Brown'
      AND position = 'HR Analyst'
      AND salary = 3800
      AND department_id = (SELECT id FROM departments WHERE name = 'Human Resources' LIMIT 1)
);

INSERT INTO employees (name, position, salary, department_id)
SELECT 'Patricia Davis', 'Sales Manager', 6000,
       (SELECT id FROM departments WHERE name = 'Sales' LIMIT 1)
WHERE NOT EXISTS (
    SELECT 1 FROM employees
    WHERE name = 'Patricia Davis'
      AND position = 'Sales Manager'
      AND salary = 6000
      AND department_id = (SELECT id FROM departments WHERE name = 'Sales' LIMIT 1)
);

INSERT INTO employees (name, position, salary, department_id)
SELECT 'James Wilson', 'Sales Representative', 3200,
       (SELECT id FROM departments WHERE name = 'Sales' LIMIT 1)
WHERE NOT EXISTS (
    SELECT 1 FROM employees
    WHERE name = 'James Wilson'
      AND position = 'Sales Representative'
      AND salary = 3200
      AND department_id = (SELECT id FROM departments WHERE name = 'Sales' LIMIT 1)
);

INSERT INTO employees (name, position, salary, department_id)
SELECT 'Linda Taylor', 'Financial Analyst', 4800,
       (SELECT id FROM departments WHERE name = 'Finance' LIMIT 1)
WHERE NOT EXISTS (
    SELECT 1 FROM employees
    WHERE name = 'Linda Taylor'
      AND position = 'Financial Analyst'
      AND salary = 4800
      AND department_id = (SELECT id FROM departments WHERE name = 'Finance' LIMIT 1)
);

INSERT INTO employees (name, position, salary, department_id)
SELECT 'Michael Anderson', 'Data Analyst', 5000,
       (SELECT id FROM departments WHERE name = 'Technology' LIMIT 1)
WHERE NOT EXISTS (
    SELECT 1 FROM employees
    WHERE name = 'Michael Anderson'
      AND position = 'Data Analyst'
      AND salary = 5000
      AND department_id = (SELECT id FROM departments WHERE name = 'Technology' LIMIT 1)
);

INSERT INTO employees (name, position, salary, department_id)
SELECT 'Barbara Thomas', 'Sales Representative', 3500,
       (SELECT id FROM departments WHERE name = 'Sales' LIMIT 1)
WHERE NOT EXISTS (
    SELECT 1 FROM employees
    WHERE name = 'Barbara Thomas'
      AND position = 'Sales Representative'
      AND salary = 3500
      AND department_id = (SELECT id FROM departments WHERE name = 'Sales' LIMIT 1)
);


-- Insert customers only if the same customer record does not already exist / Inserir clientes somente se o mesmo registro ainda nao existir
INSERT INTO customers (name, city)
SELECT 'Alpha Solutions', 'Sao Paulo'
WHERE NOT EXISTS (
    SELECT 1 FROM customers WHERE name = 'Alpha Solutions' AND city = 'Sao Paulo'
);

INSERT INTO customers (name, city)
SELECT 'Beta Comércio', 'Rio de Janeiro'
WHERE NOT EXISTS (
    SELECT 1 FROM customers WHERE name = 'Beta Comércio' AND city = 'Rio de Janeiro'
);

INSERT INTO customers (name, city)
SELECT 'Gamma Tech', 'Belo Horizonte'
WHERE NOT EXISTS (
    SELECT 1 FROM customers WHERE name = 'Gamma Tech' AND city = 'Belo Horizonte'
);

INSERT INTO customers (name, city)
SELECT 'Delta Services', 'Vitoria'
WHERE NOT EXISTS (
    SELECT 1 FROM customers WHERE name = 'Delta Services' AND city = 'Vitoria'
);

INSERT INTO customers (name, city)
SELECT 'Epsilon Group', 'Sao Paulo'
WHERE NOT EXISTS (
    SELECT 1 FROM customers WHERE name = 'Epsilon Group' AND city = 'Sao Paulo'
);

INSERT INTO customers (name, city)
SELECT 'Zeta Business', 'Curitiba'
WHERE NOT EXISTS (
    SELECT 1 FROM customers WHERE name = 'Zeta Business' AND city = 'Curitiba'
);


-- Insert sales only if the same sale record does not already exist / Inserir vendas somente se o mesmo registro ainda nao existir
INSERT INTO sales (customer_id, employee_id, sale_date, total)
SELECT
    (SELECT id FROM customers WHERE name = 'Alpha Solutions' AND city = 'Sao Paulo' LIMIT 1),
    (SELECT id FROM employees WHERE name = 'Patricia Davis' LIMIT 1),
    '2026-01-10',
    15000
WHERE NOT EXISTS (
    SELECT 1 FROM sales
    WHERE customer_id = (SELECT id FROM customers WHERE name = 'Alpha Solutions' AND city = 'Sao Paulo' LIMIT 1)
      AND employee_id = (SELECT id FROM employees WHERE name = 'Patricia Davis' LIMIT 1)
      AND sale_date = '2026-01-10' AND total = 15000
);

INSERT INTO sales (customer_id, employee_id, sale_date, total)
SELECT
    (SELECT id FROM customers WHERE name = 'Beta Comércio' AND city = 'Rio de Janeiro' LIMIT 1),
    (SELECT id FROM employees WHERE name = 'James Wilson' LIMIT 1),
    '2026-01-12',
    8500
WHERE NOT EXISTS (
    SELECT 1 FROM sales
    WHERE customer_id = (SELECT id FROM customers WHERE name = 'Beta Comércio' AND city = 'Rio de Janeiro' LIMIT 1)
      AND employee_id = (SELECT id FROM employees WHERE name = 'James Wilson' LIMIT 1)
      AND sale_date = '2026-01-12' AND total = 8500
);

INSERT INTO sales (customer_id, employee_id, sale_date, total)
SELECT
    (SELECT id FROM customers WHERE name = 'Gamma Tech' AND city = 'Belo Horizonte' LIMIT 1),
    (SELECT id FROM employees WHERE name = 'Patricia Davis' LIMIT 1),
    '2026-02-05',
    12000
WHERE NOT EXISTS (
    SELECT 1 FROM sales
    WHERE customer_id = (SELECT id FROM customers WHERE name = 'Gamma Tech' AND city = 'Belo Horizonte' LIMIT 1)
      AND employee_id = (SELECT id FROM employees WHERE name = 'Patricia Davis' LIMIT 1)
      AND sale_date = '2026-02-05' AND total = 12000
);

INSERT INTO sales (customer_id, employee_id, sale_date, total)
SELECT
    (SELECT id FROM customers WHERE name = 'Delta Services' AND city = 'Vitoria' LIMIT 1),
    (SELECT id FROM employees WHERE name = 'Barbara Thomas' LIMIT 1),
    '2026-02-15',
    6000
WHERE NOT EXISTS (
    SELECT 1 FROM sales
    WHERE customer_id = (SELECT id FROM customers WHERE name = 'Delta Services' AND city = 'Vitoria' LIMIT 1)
      AND employee_id = (SELECT id FROM employees WHERE name = 'Barbara Thomas' LIMIT 1)
      AND sale_date = '2026-02-15' AND total = 6000
);

INSERT INTO sales (customer_id, employee_id, sale_date, total)
SELECT
    (SELECT id FROM customers WHERE name = 'Epsilon Group' AND city = 'Sao Paulo' LIMIT 1),
    (SELECT id FROM employees WHERE name = 'James Wilson' LIMIT 1),
    '2026-03-02',
    9500
WHERE NOT EXISTS (
    SELECT 1 FROM sales
    WHERE customer_id = (SELECT id FROM customers WHERE name = 'Epsilon Group' AND city = 'Sao Paulo' LIMIT 1)
      AND employee_id = (SELECT id FROM employees WHERE name = 'James Wilson' LIMIT 1)
      AND sale_date = '2026-03-02' AND total = 9500
);

INSERT INTO sales (customer_id, employee_id, sale_date, total)
SELECT
    (SELECT id FROM customers WHERE name = 'Zeta Business' AND city = 'Curitiba' LIMIT 1),
    (SELECT id FROM employees WHERE name = 'Barbara Thomas' LIMIT 1),
    '2026-03-10',
    11000
WHERE NOT EXISTS (
    SELECT 1 FROM sales
    WHERE customer_id = (SELECT id FROM customers WHERE name = 'Zeta Business' AND city = 'Curitiba' LIMIT 1)
      AND employee_id = (SELECT id FROM employees WHERE name = 'Barbara Thomas' LIMIT 1)
      AND sale_date = '2026-03-10' AND total = 11000
);

INSERT INTO sales (customer_id, employee_id, sale_date, total)
SELECT
    (SELECT id FROM customers WHERE name = 'Alpha Solutions' AND city = 'Sao Paulo' LIMIT 1),
    (SELECT id FROM employees WHERE name = 'Patricia Davis' LIMIT 1),
    '2026-03-18',
    7000
WHERE NOT EXISTS (
    SELECT 1 FROM sales
    WHERE customer_id = (SELECT id FROM customers WHERE name = 'Alpha Solutions' AND city = 'Sao Paulo' LIMIT 1)
      AND employee_id = (SELECT id FROM employees WHERE name = 'Patricia Davis' LIMIT 1)
      AND sale_date = '2026-03-18' AND total = 7000
);

INSERT INTO sales (customer_id, employee_id, sale_date, total)
SELECT
    (SELECT id FROM customers WHERE name = 'Gamma Tech' AND city = 'Belo Horizonte' LIMIT 1),
    (SELECT id FROM employees WHERE name = 'James Wilson' LIMIT 1),
    '2026-04-01',
    13000
WHERE NOT EXISTS (
    SELECT 1 FROM sales
    WHERE customer_id = (SELECT id FROM customers WHERE name = 'Gamma Tech' AND city = 'Belo Horizonte' LIMIT 1)
      AND employee_id = (SELECT id FROM employees WHERE name = 'James Wilson' LIMIT 1)
      AND sale_date = '2026-04-01' AND total = 13000
);

INSERT INTO sales (customer_id, employee_id, sale_date, total)
SELECT
    (SELECT id FROM customers WHERE name = 'Beta Comércio' AND city = 'Rio de Janeiro' LIMIT 1),
    (SELECT id FROM employees WHERE name = 'Barbara Thomas' LIMIT 1),
    '2026-04-12',
    5000
WHERE NOT EXISTS (
    SELECT 1 FROM sales
    WHERE customer_id = (SELECT id FROM customers WHERE name = 'Beta Comércio' AND city = 'Rio de Janeiro' LIMIT 1)
      AND employee_id = (SELECT id FROM employees WHERE name = 'Barbara Thomas' LIMIT 1)
      AND sale_date = '2026-04-12' AND total = 5000
);

INSERT INTO sales (customer_id, employee_id, sale_date, total)
SELECT
    (SELECT id FROM customers WHERE name = 'Epsilon Group' AND city = 'Sao Paulo' LIMIT 1),
    (SELECT id FROM employees WHERE name = 'Patricia Davis' LIMIT 1),
    '2026-04-20',
    16000
WHERE NOT EXISTS (
    SELECT 1 FROM sales
    WHERE customer_id = (SELECT id FROM customers WHERE name = 'Epsilon Group' AND city = 'Sao Paulo' LIMIT 1)
      AND employee_id = (SELECT id FROM employees WHERE name = 'Patricia Davis' LIMIT 1)
      AND sale_date = '2026-04-20' AND total = 16000
);

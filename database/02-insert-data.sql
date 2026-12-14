-- Enable foreign key enforcement / Ativar a verificacao das chaves estrangeiras
PRAGMA foreign_keys = ON;

-- Insert departments / Inserir departamentos
INSERT INTO departments (name) VALUES
('Technology'),
('Human Resources'),
('Sales'),
('Finance');

-- Insert employees / Inserir funcionarios
INSERT INTO employees (name, position, salary, department_id) VALUES
('John Smith', 'Data Analyst', 4500, 1),
('Mary Johnson', 'Developer', 5200, 1),
('Robert Brown', 'HR Analyst', 3800, 2),
('Patricia Davis', 'Sales Manager', 6000, 3),
('James Wilson', 'Sales Representative', 3200, 3),
('Linda Taylor', 'Financial Analyst', 4800, 4),
('Michael Anderson', 'Data Analyst', 5000, 1),
('Barbara Thomas', 'Sales Representative', 3500, 3);

-- Insert customers / Inserir clientes
INSERT INTO customers (name, city) VALUES
('Alpha Solutions', 'Sao Paulo'),
('Beta Comércio', 'Rio de Janeiro'),
('Gamma Tech', 'Belo Horizonte'),
('Delta Services', 'Vitoria'),
('Epsilon Group', 'Sao Paulo'),
('Zeta Business', 'Curitiba');

-- Insert sales / Inserir vendas
INSERT INTO sales (customer_id, employee_id, sale_date, total) VALUES
(1, 4, '2026-01-10', 15000),
(2, 5, '2026-01-12', 8500),
(3, 4, '2026-02-05', 12000),
(4, 8, '2026-02-15', 6000),
(5, 5, '2026-03-02', 9500),
(6, 8, '2026-03-10', 11000),
(1, 4, '2026-03-18', 7000),
(3, 5, '2026-04-01', 13000),
(2, 8, '2026-04-12', 5000),
(5, 4, '2026-04-20', 16000);

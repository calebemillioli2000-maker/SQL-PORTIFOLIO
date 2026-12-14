
# SQL Portfolio | Portfólio SQL

[Português](#português) | [English](#english)

---

# Português

## Sobre o projeto

Este repositório apresenta meus estudos e projetos práticos utilizando SQL, com foco em análise de dados e inteligência de negócios (Business Intelligence).

O objetivo é desenvolver habilidades em consultas SQL, manipulação de dados, relacionamentos entre tabelas e análise de informações para apoiar decisões empresariais.

Este projeto faz parte da minha jornada de aprendizado em Gestão da Tecnologia da Informação.

## Tecnologias utilizadas

- SQL
- SQLite
- GitHub

## Estrutura do projeto

```text
sql-portfolio/
├── README.md
├── database/
│   ├── 01-create-tables.sql
│   └── 02-insert-data.sql
└── queries/
    ├── 01-basic-queries.sql
    ├── 02-joins.sql
    ├── 03-aggregations.sql
    ├── 04-subqueries-views.sql
    └── 05-business-analysis.sql
```

## Conteúdos desenvolvidos

| Arquivo | Conteúdo |
|---|---|
| 01-basic-queries | SELECT, WHERE, ORDER BY, DISTINCT e LIMIT |
| 02-joins | INNER JOIN e LEFT JOIN |
| 03-aggregations | COUNT, SUM, AVG, MAX, MIN e GROUP BY |
| 04-subqueries-views | Subqueries e Views |
| 05-business-analysis | Análise de vendas, clientes e faturamento |

## Banco de dados

O projeto utiliza um banco de dados fictício de uma empresa, composto por quatro tabelas:

- Departments: departamentos da empresa.
- Employees: funcionários e salários.
- Customers: clientes e cidades.
- Sales: vendas realizadas.

## Como configurar o banco de dados

Execute os scripts na seguinte ordem, em um banco SQLite:

1. `database/01-create-tables.sql` — cria as tabelas e seus relacionamentos.
2. `database/02-insert-data.sql` — insere os dados fictícios utilizados nas consultas.

O script `02-insert-data.sql` foi preparado para poder ser executado novamente sem duplicar os mesmos registros de exemplo. Ele usa verificações `WHERE NOT EXISTS` antes de cada inserção. Os dados existentes não são apagados nem sobrescritos.

**Importante:** a proteção identifica os registros comparando os valores definidos em cada inserção. Se você alterar os valores de um registro de exemplo, a versão alterada poderá ser inserida como um novo registro. Para começar do zero, crie um novo banco de dados e execute os dois scripts novamente.

Depois da configuração, os arquivos da pasta `queries/` podem ser executados para explorar os exemplos e análises.

## Objetivos de aprendizado

- Desenvolver consultas SQL.
- Combinar informações de diferentes tabelas.
- Criar indicadores e métricas.
- Analisar dados comerciais.
- Desenvolver raciocínio analítico para resolução de problemas empresariais.

## Autor

Estudante de Gestão da Tecnologia da Informação.

---

# English

## About the project

This repository showcases my practical SQL studies and projects, focusing on Data Analysis and Business Intelligence.

The goal is to develop skills in SQL queries, data manipulation, table relationships, and information analysis to support business decisions.

This project is part of my learning journey in Information Technology Management.

## Technologies

- SQL
- SQLite
- GitHub

## Project structure

The repository is organized into database scripts and SQL query examples.

## Topics covered

- Basic SQL queries
- Table relationships using JOINs
- Aggregate functions and data grouping
- Subqueries and Views
- Business and sales analysis

## Database

The project uses a fictional company database with four tables:

- Departments
- Employees
- Customers
- Sales

## Database setup

Run the scripts in this order in an SQLite database:

1. `database/01-create-tables.sql` — creates the tables and their relationships.
2. `database/02-insert-data.sql` — inserts the sample data used by the queries.

The `02-insert-data.sql` script can be run again without duplicating unchanged sample records. It uses `WHERE NOT EXISTS` checks before each insert. Existing data is not deleted or overwritten.

**Important:** the protection identifies records by comparing the values specified in each insert. If you change the values of a sample record, the changed version may be inserted as a new record. To start from scratch, create a new database and run both scripts again.

After setup, run the files in the `queries/` folder to explore the examples and analyses.

## Learning objectives

- Develop SQL querying skills.
- Combine data from multiple tables.
- Create business metrics and indicators.
- Analyze sales and customer data.
- Apply analytical thinking to business problems.

## Author

Information Technology Management student.

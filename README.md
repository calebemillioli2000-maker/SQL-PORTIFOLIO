# SQL Portfolio | Portfólio SQL

[Português](#português) | [English](#english)

---

# Português

## Sobre o projeto

Este repositório reúne estudos e exercícios práticos de SQL, com foco em análise de dados e inteligência de negócios (Business Intelligence).

O projeto utiliza um banco de dados fictício de uma empresa para praticar consultas, relacionamentos entre tabelas, agregações e análises de informações comerciais.

Este trabalho faz parte da minha jornada de aprendizado em Gestão da Tecnologia da Informação.

## Tecnologias e ferramentas

- SQL
- SQLite
- Git e GitHub
- Visual Studio Code

## Estrutura do projeto

```text
SQL-PORTIFOLIO/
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
| `01-basic-queries.sql` | SELECT, WHERE, ORDER BY, DISTINCT e LIMIT |
| `02-joins.sql` | INNER JOIN e LEFT JOIN |
| `03-aggregations.sql` | COUNT, SUM, AVG, MAX, MIN, GROUP BY e HAVING |
| `04-subqueries-views.sql` | Subconsultas e Views |
| `05-business-analysis.sql` | Análises de vendas, clientes e faturamento |

## Banco de dados

O banco de dados representa uma empresa fictícia e contém quatro tabelas:

- **departments:** departamentos da empresa.
- **employees:** funcionários, cargos, salários e departamentos.
- **customers:** clientes e cidades.
- **sales:** vendas, clientes, funcionários, datas e valores.

## Como configurar o banco de dados

Crie ou abra um banco SQLite e execute os scripts da pasta `database/` nesta ordem:

1. `01-create-tables.sql` — cria as tabelas e seus relacionamentos.
2. `02-insert-data.sql` — insere os dados fictícios utilizados nas consultas.

Depois da configuração, execute os arquivos da pasta `queries/` para explorar os exemplos e análises.

### Segurança na inserção dos dados

O script `02-insert-data.sql` foi preparado para poder ser executado novamente sem duplicar os mesmos registros de exemplo. Ele utiliza verificações `WHERE NOT EXISTS` antes das inserções. Os dados existentes não são apagados nem sobrescritos.

**Importante:** a proteção identifica os registros comparando os valores definidos em cada inserção. Se os valores de um registro de exemplo forem alterados, a versão modificada poderá ser inserida como um novo registro. Para começar do zero, crie um novo banco de dados e execute os dois scripts novamente.

## Validação

Os scripts de criação e inserção foram executados em SQLite, e os dados foram conferidos por consultas. O banco de exemplo contém 28 registros:

| Tabela | Registros |
|---|---:|
| departments | 4 |
| employees | 8 |
| customers | 6 |
| sales | 10 |
| **Total** | **28** |

Os cinco arquivos da pasta `queries/` também foram executados sem erros durante os testes.

## Objetivos de aprendizado

- Desenvolver consultas SQL.
- Combinar informações de diferentes tabelas.
- Utilizar funções de agregação e agrupamento.
- Criar indicadores e métricas.
- Analisar dados comerciais.
- Aplicar raciocínio analítico à resolução de problemas empresariais.

## Autor

Estudante de Gestão da Tecnologia da Informação.

---

# English

## About the project

This repository contains practical SQL studies and exercises focused on Data Analysis and Business Intelligence.

The project uses a fictional company's database to practice queries, table relationships, aggregate functions, and business data analysis.

This work is part of my learning journey in Information Technology Management.

## Technologies and tools

- SQL
- SQLite
- Git and GitHub
- Visual Studio Code

## Project structure

```text
SQL-PORTIFOLIO/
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

## Topics covered

| File | Topics |
|---|---|
| `01-basic-queries.sql` | SELECT, WHERE, ORDER BY, DISTINCT, and LIMIT |
| `02-joins.sql` | INNER JOIN and LEFT JOIN |
| `03-aggregations.sql` | COUNT, SUM, AVG, MAX, MIN, GROUP BY, and HAVING |
| `04-subqueries-views.sql` | Subqueries and Views |
| `05-business-analysis.sql` | Sales, customer, and revenue analysis |

## Database

The project uses a fictional company's database with four tables:

- **departments:** company departments.
- **employees:** employees, job titles, salaries, and departments.
- **customers:** customers and cities.
- **sales:** sales, customers, employees, dates, and amounts.

## Database setup

Create or open an SQLite database and run the scripts in the `database/` folder in this order:

1. `01-create-tables.sql` — creates the tables and their relationships.
2. `02-insert-data.sql` — inserts the sample data used by the queries.

After setup, run the files in the `queries/` folder to explore the examples and analyses.

### Safe data insertion

The `02-insert-data.sql` script can be run again without duplicating unchanged sample records. It uses `WHERE NOT EXISTS` checks before inserting records. Existing data is not deleted or overwritten.

**Important:** the protection identifies records by comparing the values specified in each insert. If a sample record's values are changed, the modified version may be inserted as a new record. To start from scratch, create a new database and run both scripts again.

## Validation

The table creation and data insertion scripts were executed in SQLite, and the data was checked with queries. The sample database contains 28 records:

| Table | Records |
|---|---:|
| departments | 4 |
| employees | 8 |
| customers | 6 |
| sales | 10 |
| **Total** | **28** |

All five SQL query files in the `queries/` folder were also executed successfully during testing.

## Learning objectives

- Develop SQL querying skills.
- Combine data from multiple tables.
- Use aggregate functions and grouping.
- Create business metrics and indicators.
- Analyze business data.
- Apply analytical thinking to business problems.

## Author

Information Technology Management student.

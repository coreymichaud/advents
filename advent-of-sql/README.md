# My Advent of SQL Solutions

Hi! This is my work for the [Advent of SQL](https://advent.duckdb.org/) challenge by DuckDB.

## Running the Solutions

### Prerequisites

- [DuckDB CLI](https://duckdb.org/docs/stable/clients/cli/overview) installed

### Instructions

1. **Navigate to the year directory**

   Open a terminal and change into the directory for the year you want to work on:

   ```bash
   cd <year>
   ```

2. **Open the DuckDB database**

   Start the DuckDB CLI and connect to the database:

   ```bash
   duckdb database/database_name
   ```

   Replace `database_name` with the name of the database you want to use.

3. **Run a solution**

   From the DuckDB CLI prompt, execute the solution SQL file using `.read`:

   ```sql
   .read solutions/day_n_solution.sql
   ```

   Replace `day_n` with the corresponding day number. The SQL file will be executed directly in the DuckDB CLI, and you can inspect the results in the terminal.

4. **Run additional SQL**

   You can also enter SQL statements directly into the DuckDB CLI to explore the data or experiment with queries.
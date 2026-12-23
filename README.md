# India AI Open Round 2 - Data Analyst (Gen AI) Build

Starter SQL, notebook, and notes for the Round 2 submission. Because no raw warehouse dump was provided with the prompt, the queries and notebook use synthetic/placeholder tables so the structure can be verified and re-pointed to live data.

## Files
- `analysis_queries.sql`: SQL checks for revenue, refunds/cancellations, repeat buyers, and channel discount leakage.
- `analysis_notebook.ipynb`: Python validation and summary notebook (run cells top to bottom).

## Assumptions and caveats
- Replace schema/table placeholders (`analytics.orders`) and date ranges before running on production data.
- Net revenue excludes `cancelled` and `refunded` orders; keep raw statuses in a separate audit view to catch settlement lag.
- Amounts default to INR unless a column specifies otherwise.

## Quick run
1. Execute the queries in `analysis_queries.sql` against your SQL engine (DuckDB, Postgres, Snowflake, or BigQuery with minor dialect edits).
2. Open `analysis_notebook.ipynb` in Jupyter or Colab and run all cells.
3. Confirm totals match your dashboard filters before sharing.

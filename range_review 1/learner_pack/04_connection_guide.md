# Connection Guide

The data is in a PostgreSQL database hosted on Supabase, in the schema `range_review`. You have **read-only** access. You can read all the data, but you cannot change it.

## Connection details

| Setting | Value |
|---|---|
| Host | `aws-1-ap-south-1.pooler.supabase.com` |
| Port | `5432` |
| Database | `postgres` |
| User | `learner_ro.kqjwpuocxrvqjkwnuwtv` |
| Password | `jrmlearner` |
| SSL | Require |

Use the user name exactly as written, including the part after the dot.

Do not share the password outside the class.

## Choose your tool

Pick any tool that can connect to a PostgreSQL database. For example:

- A SQL client, such as DBeaver, pgAdmin, DataGrip or Azure Data Studio
- A code editor, such as VS Code with a PostgreSQL extension
- Power BI or Excel (Get Data → PostgreSQL database)
- Python, for example with `pandas` and a PostgreSQL driver
- Tableau

Setting up the connection is part of the task. Use the details above, and find out how your tool connects to a Supabase PostgreSQL database. If you are still stuck after you have researched it, ask your trainer and say what you have already tried.

## Check your connection

You are connected when you can see these six tables in the schema `range_review`:

`dim_store`, `dim_category`, `dim_product`, `dim_product_space`, `dim_review`, `fact_performance`

## Good habits

- **Do not pull everything at once.** `fact_performance` has hundreds of thousands of rows. Filter or aggregate in the database where you can.
- **Requests stop after 60 seconds.** If a request times out, filter it more (for example, by date or category), or aggregate it earlier.
- **Save every query or step** that produces a number you use. You may need to run it again.
- **Disconnect when you finish.** The database allows only a limited number of connections at the same time. If you see `max clients reached`, wait a few minutes and try again, or ask your trainer.

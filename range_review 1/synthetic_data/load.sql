-- Load the Range Review CSVs into Supabase.
-- 1. Run create_range_review_schema.sql in the Supabase SQL Editor first.
-- 2. From this folder, run:  psql "<Supabase connection string>" -f load.sql
-- The order follows the foreign keys. dim_review.review_month is a generated column, so it is not loaded.

\copy range_review.dim_store (store_id, store_name, state, store_group) from 'dim_store.csv' csv header
\copy range_review.dim_category (category_id, category_name, category_period) from 'dim_category.csv' csv header
\copy range_review.dim_product (product_id, category_id, brand, product_name, price_group, status) from 'dim_product.csv' csv header
\copy range_review.dim_review (category_id, review_date) from 'dim_review.csv' csv header
\copy range_review.dim_product_space (snapshot_month, category_id, store_id, product_id, product_linear, category_linear, facings) from 'dim_product_space.csv' csv header
\copy range_review.fact_performance (date, store_id, product_id, sales_amount, units) from 'fact_performance.csv' csv header

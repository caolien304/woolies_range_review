# Data Dictionary

- **Database:** PostgreSQL (hosted on Supabase), schema `range_review`. The connection details are in the [connection guide](04_connection_guide.md).
- **Data period:** 2024-11-01 to 2026-10-31 (2 years).
- **Size:** 15 stores, 5 categories, 50 products.
- **Hierarchy:** category > brand > product. Products are sold in stores.
- All names in this dataset (brands, products, stores) are made up for training. Any match with a real company is a coincidence.

## Tables

| Table | One row per | What it contains |
|---|---|---|
| `dim_store` | store | Store name, state and store group |
| `dim_category` | category | Category name and the comparison period |
| `dim_product` | product | Category, brand, product name, price group and status |
| `dim_product_space` | month × store × product on the shelf | Shelf space of the product and of its category, and facings |
| `dim_review` | category × review | The date each category review went live |
| `fact_performance` | day × store × product with a transaction | Sales ($) and units |

---

## dim_store

**One row per store.** Primary key: `store_id`.

| Column | Type | Description | Example |
|---|---|---|---|
| `store_id` | `text` | Store code. It is text, so it keeps the leading zeros. | `001` |
| `store_name` | `text` | Store name | `Parramatta` |
| `state` | `text` | Australian state, in lowercase | `nsw`, `vic`, `wa` |
| `store_group` | `text` | Store cluster used for ranging | `budget`, `base`, `premium` |

## dim_category

**One row per category.** Primary key: `category_id`.

| Column | Type | Description | Example |
|---|---|---|---|
| `category_id` | `text` | Category code | `C01` |
| `category_name` | `text` | Category name | `baby food` |
| `category_period` | `integer` | The agreed comparison period, in **weeks**. Compare this many weeks before the review with this many weeks after it. | `13`, `26` |

## dim_product

**One row per product.** Primary key: `product_id`.

| Column | Type | Description | Example |
|---|---|---|---|
| `product_id` | `text` | Product code | `P0011` |
| `category_id` | `text` | Category of the product | `C02` |
| `brand` | `text` | Brand name | `Kitbury` |
| `product_name` | `text` | Product description, including pack size | `Kitbury Dry Cat Food 1.5kg` |
| `price_group` | `text` | Price tier | `value`, `mainstream`, `premium` |
| `status` | `text` | Range status, as of November 2026 (see below) | `existing`, `new`, `deleted` |

**Status values:**
- `existing`: on the shelf before and after the review.
- `new`: first put on the shelf in the last 13 weeks (as of November 2026).
- `deleted`: removed from the shelf at a range review.

Status shows the **current** value only. There is no history of earlier status values.

## dim_product_space

**One row per month × store × product that is on the shelf.** Primary key: (`snapshot_month`, `store_id`, `product_id`).

| Column | Type | Description | Example |
|---|---|---|---|
| `snapshot_month` | `date` | First day of the month | `2026-06-01` |
| `category_id` | `text` | Category of the product | `C01` |
| `store_id` | `text` | Store | `001` |
| `product_id` | `text` | Product | `P0001` |
| `product_linear` | `numeric(6,1)` | Shelf space of the product, in centimetres | `77.0` |
| `category_linear` | `numeric(6,1)` | Total shelf space of the category in that store, in centimetres. It is the same on every product row for that store and category. | `450.0` |
| `facings` | `integer` | Number of product fronts facing the shopper | `11` |

**Notes:**
- No row means the product is not on the shelf in that store in that month.
- Space changes only in a review month (see `dim_review`). It does not change between reviews.
- The snapshot for a review month already shows the new space, even for the days of that month before the review date.
- In one store and category, the `product_linear` values add up to the `category_linear`. The space of a category in a store does not change. A review only moves space between products: if one product gets more space, other products lose space.
- `product_linear` and `facings` are totals across all shelves where the product sits in the store.

## dim_review

**One row per category review.** Primary key: (`category_id`, `review_date`).

| Column | Type | Description | Example |
|---|---|---|---|
| `category_id` | `text` | Category reviewed | `C01` |
| `review_date` | `date` | Date the new space went live in stores | `2025-10-06` |
| `review_month` | `date` | First day of the review month | `2025-10-01` |

**Notes:**
- Reviews happen at **category** level. Each category has 1–2 reviews a year.
- The table has every review, including reviews that the brief does not ask about.

## fact_performance

**One row per day × store × product with at least one transaction.** Primary key: (`date`, `store_id`, `product_id`).

| Column | Type | Description | Example |
|---|---|---|---|
| `date` | `date` | Trading day | `2026-06-15` |
| `store_id` | `text` | Store | `001` |
| `product_id` | `text` | Product | `P0001` |
| `sales_amount` | `numeric` | Net sales in AUD, **excluding GST**. Not rounded. | `21.5950` |
| `units` | `integer` | Net units sold | `12` |

**Notes:**
- A day with no transactions for a product in a store has **no row**.
- Customer returns are included. A day with more returns than sales has negative `sales_amount` and `units`.
- `sales_amount` is not rounded. Round only your final results, not each row.

---

## What this dataset simplifies

Real retail data is much bigger and messier. This dataset is simpler on purpose:

- `fact_performance` has only sales and units. A real table also has profit, cost, markdowns, stock on hand, online sales and more.
- There are no shelf capacities, planogram IDs or store floor plans.
- Store, category and product tables show current values only, with no history.
- Space changes only at a range review.
- All data is made up.

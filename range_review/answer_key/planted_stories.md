# Planted Stories: Range Review Case Study (Trainers Only)

Do not share this folder with learners.

The numbers below come from the default build: `python generate_range_review.py`, which produces data from 2024-11-01 to 2026-10-31 with seed 20261110. The CSVs in this folder are the full answer key. Each row has `is_analysed_review = True` for the review that the brief names.

This version follows the 2026-11-13 review with Ian. The space rules changed, and the whole dataset was generated again, so every number differs from the earlier build.

## Space rules

- **Category space is fixed.** In one store, `category_linear` never changes, and the `product_linear` values add up to it exactly. A review only moves space between the products of the category. Category-level space growth is 0% in every category.
- **Stores in the same state and store group have the same category space.** This applies to Chatswood and Bondi Junction, Box Hill and Geelong West, and Footscray and Frankston.
- **A product's space can move a little while its facings stay the same.** The products are fitted to the fixed category space at each review, so a product that keeps its facings can gain or lose a few percent of space. Treat a change of less than about 5% as no change.
- **The range is stable between reviews.** The number of products in a store changes only at the analysed review (the deleted product leaves) and at the latest review (the new product arrives). Base and premium stores carry 9 products per category. Budget stores carry 7 or 8, because they do not range some premium products.

## How to read the answer key

- `*_wk_before` / `*_wk_after`: the window total divided by `category_period`. The window runs from `category_period` weeks before the review date to the day before it, and from the review date for `category_period` weeks after it.
- `*_total_before` / `*_total_after`: the window totals. The two windows have the same length, so growth is the same for totals and for weekly averages.
- `space_cm_*`: the sum of `product_linear` in the snapshot month before the review month (before) and in the review month (after).
- `space_moved` (in `pir_category.csv` and `pir_store.csv`): the share of the space that changed hands between products at the review. It is the sum of the absolute changes in `product_linear`, divided by 2, divided by the space before.
- `pir_category.csv` has three `method` values. They show how much the deleted-product decision changes the answer:
  - `all_products`: every row in `fact_performance`. This is the true category result.
  - `excl_deleted`: drops the deleted product from both windows. This is a like-for-like view of the continuing range. Its space growth is positive, because the continuing products took the space of the deleted product.
  - `inner_join_space`: keeps only sales rows that have a `dim_product_space` row in the same month. This is the common mistake. It silently drops the leftover-stock sales.
- `yoy_before` / `yoy_after`: growth of each window against the same window 364 days earlier. These columns are filled only where last year's data exists, which is ice cream and sunscreen.

## Sum or average

Learners choose how they compare before and after. The brief does not name a method. Totals and weekly averages give the same growth. Ask each learner how they calculated their numbers. A learner who averages product-level or store-level growth rates gets a different answer, because large and small products count the same.

## Reviews that learners analyse

| Category | Review | Weeks | Sales growth (all / excl. deleted / inner join) | Space moved | Main story |
|---|---|---|---|---|---|
| baby food | 2025-10-06 | 26 | +3.2% / +7.8% / +3.1% | 10.6% | Problem stores |
| cat food | 2025-11-03 | 26 | +4.7% / +8.5% / +4.5% | 19.0% | Kitbury |
| ice cream | 2026-08-01 | 13 | +43.0% / +52.9% / +42.2% | 17.6% | Seasonality: "after" looks great |
| coffee | 2025-07-07 | 26 | −0.9% / +6.1% / −3.5% | 17.2% | Deleted product's leftover stock |
| sunscreen | 2026-04-06 | 13 | −52.5% / −50.4% / −52.8% | 11.6% | Seasonality: "after" looks terrible |

The brief asks for the change in space at category level. The expected answer is 0%, with the space moved between products. A learner who reports a category-level space change has made a calculation error.

Every category has one deleted product. It is removed from all stores at the analysed review. Every category also has one new product, added at the category's latest review (refresh round).

## 1. Cat food: Kitbury (challenge question: "Why did Kitbury drop so much?")

- Kitbury's space falls by 32% (all 3 SKUs together) and its sales fall by 25%. The senior SKU keeps its facings because it was already at the minimum.
- Kitbury was already declining before the review, by about −12% a year. A learner who plots weekly sales over the whole 2 years can see this. The review cut the space of a brand that was already weak.
- The space went to Purr Royale (space +47%, sales +27%) and Whiskerly (space +27%, sales +15%). The category grew 4.7% in the same category space, so the review worked for the category.
- Meowtown space −50% / sales −20% is mostly its deleted SKU (P0019 Meowtown Cat Treats Salmon 60g).

## 2. Baby food: problem stores

- `dim_product_space` shows the new plan in every store. The plan moves space to Sproutly Apple & Pear Puree (P0001, +30%) and Tiny Spoon Apple Puree (P0004, +19%). Two stores did not follow it on the shelf:
  - **Toowoomba (011, qld)** never carried out the 2025-10-06 review, and kept the old shelf until the next review. Its sales are about −11%, against about +4% for a typical store.
  - **Joondalup (012, wa)** carried it out 6 weeks late. Its 26-week growth is about +2%, which does not stand out. The weekly trend shows the problem: sales are about −8% in the first 6 weeks after the review (about +5% for a typical store), and then they recover to about +5%.
- A good learner finds that the products that gained space did not grow in these two stores, and asks "did the store carry out the planogram?" The expected follow-up is to contact store operations or the planogram team. More data alone does not answer it.
- Penrith (003) is also weak, at about 0%. No story is planted there.

## 3. Ice cream: seasonality trap ("after" looks great)

- The review on 2026-08-01 compares May–July (winter) with August–October (spring), so raw sales growth is +43%.
- Against the same windows last year, the before-window is +0.4% and the after-window is +0.4%. The review's real effect is about flat. A learner who claims "+43% thanks to the review" has fallen into the trap.

## 4. Sunscreen: seasonality trap ("after" looks terrible)

- The review on 2026-04-06 compares January–April (summer) with April–July (autumn and winter), so raw sales growth is −53%.
- Against the same windows last year, the before-window is +1.0% and the after-window is +5.6%. The review actually worked. A learner who reports the review as a failure has fallen into the trap.

## 5. Coffee: deleted product's leftover stock

- P0039 Crema Lane Coffee Capsules 10pk is deleted at 2025-07-07. Before the review it was about 9% of category sales. After it leaves the shelf, its leftover stock keeps selling. Sales fall gradually, with a decay constant of about 2 months, and stop after 5 months. In the after-window it still sells about 30% of its before-window weekly sales.
- The answer depends on how learners treat it: −0.9% (all products), +6.1% (continuing range) or −3.5% (inner join to space, which drops the leftover sales). Any choice can be defended if the learner explains it. A learner who does not notice the issue has missed the trap.

## Refresh round (run with `--end-date 2027-01-31` or later)

- History up to 2026-10-31 is identical in every build. The refresh only adds rows.
- The latest review in each category adds the `new` product. It takes about 12% of sales from products in the same price group in the stores that range it. For example, in baby food the premium Nestling Organics SKUs fall 6–11%, and in coffee the premium Ridgeback Roasters SKUs fall 7–11%.
- The ice cream latest review (2026-11-02) is after the first data cut. In the first round, Gelato Lane Hazelnut 500ml (P0030) is `new` but has no sales or space rows yet. This is a valid trap: a dimension table can be ahead of the fact table.
- A full window for every latest review needs `--end-date 2027-03-31`, because the 26-week categories need it. The 13-week categories are complete with `--end-date 2027-01-31`.
- Product `status` stays as of November 2026 in every build. In a refresh build, the August–September 2026 products still show `new`.

## Other built-in traps (also in the data dictionary)

- No row on days without sales. All stores are closed on Christmas Day and Good Friday.
- About 0.5% of rows are returns, with negative `units` and `sales_amount`.
- `sales_amount` is not rounded.
- 2 years of data: grouping by month name adds the two years together.
- The `snapshot_month` of a review month already shows the new space, even for days before the review date.
- Premium SKUs flagged as partially ranged are not ranged in budget stores, so they have no space and no sales there.

## Ideas for a later version

- Stores far from the city sell more bulk packs (Ian, 2026-11-13). This needs a new store attribute and pack-size logic. It is not in this build.

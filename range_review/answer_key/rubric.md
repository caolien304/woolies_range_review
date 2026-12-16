# Grading Rubric: Range Review Case Study (Trainers Only)

Do not share this file with learners. Learners see only the "How you are assessed" table in the requirements. For this first run, they get verbal feedback from the stakeholder and do not see their levels.

Use one copy of the score sheet for each learner. Mark it during the presentation and the Q&A.

## Levels

Each area gets one of three levels: **Below**, **Meets** or **Strong**. There are no weights and no total score.

| Area | Below | Meets | Strong |
|---|---|---|---|
| **Correct numbers** | Key numbers are wrong, or the learner cannot say where they come from. | The category-level numbers match the answer key, with the right review dates and comparison periods. | The numbers also match at brand, product and store level, and the learner cross-checked the totals. |
| **Data understanding** | The learner used the data without checking it, and cannot explain how they got it or cleaned it. | The learner explains how they extracted and cleaned the data, and handled the basic issues (returns, days without rows, two years of data). | The learner also found the harder issues (deleted product with leftover sales, review-month snapshot) and gives a reason for each decision. |
| **Insight** | The analysis stays at one level and says only what happened. | The analysis goes from category down to brand, product and store, and explains why for the main findings. | The learner finds the planted stories, tests other explanations, and separates the review effect from other effects such as the season. |
| **Recommendation** | No recommendation, or one with no link to the findings. | A clear next step for each problem, based on the findings. | The recommendation names who must act and what to check first, and says what the learner does not know yet. |
| **Communication and defence** | The presentation is hard to follow, and the learner cannot answer questions about the numbers. | The presentation is clear, short and easy to understand, and it starts with the answer. The learner answers most questions with evidence. | When the stakeholder asks to look deeper into an issue, the data is ready at once. The learner says "I don't know yet, I will check" when that is true. |

**Notes for the scorer:**
- **Tools do not score.** SQL is encouraged, not required. A learner who explains their extraction and cleaning well in Excel or Power BI scores the same as a learner who used SQL.
- **A dashboard is not required.** It helps only if it lets the learner answer deeper questions quickly.
- **Few stakeholder questions is a good sign.** Many questions about data quality or integrity point to gaps in the analysis.
- **Sum or average is the learner's choice.** Ask how they calculated the before and after numbers.

## Planted stories

Mark each story as **Found**, **Partly** or **Missed**. The details and the numbers are in [planted_stories.md](planted_stories.md).

| # | Story | Found means the learner says |
|---|---|---|
| 1 | Cat food: Kitbury | Kitbury lost about a third of its space and its sales fell by about a quarter. The brand was already declining before the review. The space went to Purr Royale and Whiskerly, and the category grew. |
| 2 | Baby food: problem stores | Toowoomba did not grow although its plan changed. Joondalup was weak for the first 6 weeks. The learner asks whether the stores carried out the planogram. |
| 3 | Ice cream: seasonality | The +43% is mostly the season. Against the same period last year, the effect is about flat. |
| 4 | Sunscreen: seasonality | The −53% is mostly the season. Against the same period last year, the review worked. |
| 5 | Coffee: deleted product | The deleted product still sells from leftover stock. The learner states how they treated it and how the choice changes the answer. |
| 6 | Category space | Category space does not change. The learner reports the space moved between products, not a category-level space growth. |

## Score sheet

**Learner:** ____________  **Session:** ____________  **Scorer:** ____________

| Area | Level (Below / Meets / Strong) | Evidence |
|---|---|---|
| Correct numbers | | |
| Data understanding | | |
| Insight | | |
| Recommendation | | |
| Communication and defence | | |

| Story | Found / Partly / Missed | Note |
|---|---|---|
| 1 Kitbury | | |
| 2 Problem stores | | |
| 3 Ice cream seasonality | | |
| 4 Sunscreen seasonality | | |
| 5 Coffee deleted product | | |
| 6 Category space | | |

**Method for before and after (sum, weekly average, other):**

**Tools used:**

**Main gap to give as feedback:**

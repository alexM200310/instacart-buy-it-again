# Instacart "Buy It Again": Which 20 Products Should We Remind Shoppers About?

**BAN 5003 Business Analytics & AI · Dr. Eric Bachura · UTSA · Fall 2026 Final Project**

Instacart's app has a small "Buy It Again" section that reminds shoppers to restock items.
This project ranks products by **how often people buy them again** and recommends the 20 to feature in a one-quarter pilot.

> **In one sentence:** we figured out which grocery items people buy over and over, so the app can remind them about the right ones.

---

## The question

| | |
|---|---|
| **Sponsor** | VP of Growth, Instacart (hypothetical) |
| **Decision** | Which 20 products to feature in "Buy It Again" for a one-quarter pilot |
| **Unit of analysis** | One product |
| **Population** | Products bought at least 500 times in customers' prior orders, excluding the `missing` department |
| **Success metric** | **Reorder rate** = share of a product's purchases flagged as a reorder (`AVG(reordered)` from `order_products__prior`) |
| **Method** | Descriptive ranking, compared with an alternative list capped at 2 products per department (reorder rate vs. variety), plus a stability check at a 1,000-purchase floor. No predictive model. |

## Results

> Fill this in after running `src/analyze.py`.

- The top 20 products are reordered **[X]%** of the time, vs. **[Y]%** for the average product.
- **[N] of 20** products stay in the list when the floor rises to 1,000 purchases.
- The pure top 20 is dominated by milk and half-and-half (**[14] of 20**). Capping the list at 2 products per department covers **[D]** departments and costs **[P]** percentage points of reorder rate.
- Recommendation: ** Feature the capped list of 20 products, with a maximum of 2 products per department and a minimum of 500 historical purchases per product in "Buy It Again" for a one-quarter pilot.**

---

## Install

```
python -m venv .venv
source .venv/bin/activate        # Windows: .venv\Scripts\activate
pip install -r requirements.txt
```

## Data load

_To be completed by Morgan: restore the database backup in DBeaver, then run the files in `sql files/`. List the expected row counts._

## Run the analysis

_To be completed by Alex: which file to run, in what order._

## Where results live

- 'outputs/top20_pure.csv' - The pure top-20 product list, supporting the 84.46% average reorder rate.
- 'outputs/top20_capped.csv' - The top 20 products selected with a maximum of 2 per department, supporting the 80.81% average reorder rate.
- 'outputs/eligible_population.csv' - Eligible products and their reorder rates, supporting the 53.08% baseline average.
- 'outputs/department-mix.csv' - Department composition of the shortlists, supporting the 14 dairy and eggs products in the pure list and 12 departments in the capped list. 
- 'outputs/list_comparison.csv' - Comparison of the pure and capped list, supporting the 3.65-percentage-point difference.
- 'outputs/stability_check_summary.csv' - Summary of the 500 versus 1000 purchase threshold comparison, including the 18-of-20 overlap for the pure list.
- 'outputs/stability_check_details.csv' - Product-level details showing which products enter or leave each shortlist when the threshold changes.

## Repo layout

```
instacart-buy-it-again/
├── ai/prompts/       AI prompt, response and team edits
├── data/             local data only (not committed)
├── outputs/          generated tables and charts
├── sql files/        SQL data pulls
├── src/              Python analysis code
├── README.md
└── requirements.txt
```
---

## How we use AI

We use **free-tier Claude** for a "second pair of eyes" for our findings and to help draft templates

All analysis, numbers and the recommendation are written by the team.

---

## Limitations

- The data is a 2017 public sample, so it shows past behavior, not what a reminder would cause. The pilot is how to measure real impact.
- There are no prices, so the anchor number is a reorder rate, not dollars.
- Ranking purely by reorder rate fills most of the list with milk and half-and-half, which would make the reminder repetitive. `top20_capped.csv` (max 2 per department) and `list_comparison.csv` show what variety costs in reorder rate, so the sponsor can choose knowingly. `top5_by_department.csv` gives more options per category.

---

## Team

| Member | Role |
|---|---|
| Maria Patricia Ison  | Project lead |
| Morgan Kelehar  | Data lead |
| Alejandro Mugica | Modeling lead |
| Anjali Sharma | Communications lead |
| Morgan Kelehar  | AI integration lead |

## Data source

Instacart, "The Instacart Online Grocery Shopping Dataset 2017," via the Kaggle competition *Instacart Market Basket Analysis*.

## .dump File

Instacart data source from above has been loaded and extracted from Postgresql

This Onedrive link should provide access to the file
https://utsacloud-my.sharepoint.com/:u:/g/personal/mariapatricia_ison_my_utsa_edu/IQAi5Xh9xk57Q5buvncZ2rozAVGhMyQbmGN9i6xLQL8ofQE?e=D4sXqG

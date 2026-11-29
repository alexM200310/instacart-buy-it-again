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

- The original top 20 products have an unweighted mean reorder rate of **84.46%**, compared with **53.08%** across eligible products (500+ purchases).
- **18 of 20** products remain in the original top 20 when the purchase threshold increases to 1,000.
- **14 of 20** products in the original ranking belong to the dairy eggs department.
- The department-capped top 20 (maximum two products per department) covers **12 departments** with an unweighted mean reorder rate of **80.81%**, a decrease of **3.65 percentage points** from the original top 20.
  
- **Recommendation:** Feature the department-capped list using the 500-purchase minimum in the one-quarter "Buy It Again" pilot.

---

## Install

```
python -m venv .venv
source .venv/bin/activate        # Windows: .venv\Scripts\activate
pip install -r requirements.txt
```

## Data load

The full Instacart dataset is not committed to this repository because of its size. Two data-loading options are supported:

**Option A — CSV files**

1. Download the *Instacart Market Basket Analysis* dataset from Kaggle.
2. Extract the files and place `products.csv` and `order_products__prior.csv` (or `order_products_prior.csv`) in `data/`.
3. Place `aisles.csv` and `departments.csv` in `data/`, or use the copies already provided in `instacart dataset/`.

**Option B — PostgreSQL**

Use a populated PostgreSQL database containing the tables `instacart.products`, `instacart.order_products_prior`, `instacart.aisles`, and `instacart.departments`. A database backup link is provided in the `.dump File` section below. Backup accessibility and restoration from scratch have not yet been independently verified.

The notebook uses PostgreSQL when the `INSTACART_DB_URL` environment variable is set; otherwise, it reads the local CSV files. The scripts in `sql files/` are analysis and validation queries, not database-loading scripts.

## Run the analysis

Run the notebook from the repository root after installing dependencies and preparing the data.

**Option A — CSV files**

With the required CSV files in `data/`, run:

```bash
jupyter nbconvert --to notebook --execute "python files/analysis.ipynb" --output analysis_executed.ipynb
```

**Option B — PostgreSQL**

Set `INSTACART_DB_URL` to a valid SQLAlchemy connection URL for your populated Instacart PostgreSQL database. Do not commit passwords or connection strings containing credentials.
Connection URL format: `postgresql+psycopg://USER:PASSWORD@localhost:5432/instacart` (replace the placeholders with your own credentials; URL-encode special characters in the password).

Then run:

```bash
jupyter nbconvert --to notebook --execute "python files/analysis.ipynb" --output analysis_executed.ipynb
```

The notebook generates CSV tables and PNG charts in `outputs/`. On November 29, 2026, the PostgreSQL workflow ran successfully from a fresh clone (exit code 0) and reproduced the reported results. The CSV-only workflow and backup restoration from scratch have not yet been independently tested.

## Where results live

The notebook generates the following files in `outputs/`:

- `results_summary.csv` — Key project metrics and their supporting notebook sections.
- `eligible_population.csv` — Eligible product counts and baseline reorder rates at the 500- and 1,000-purchase thresholds.
- `top20_pure.csv` — Original top 20 products, supporting the 84.46% average and 14 dairy eggs products.
- `top20_capped.csv` — Department-capped top 20, supporting the 80.81% average and 12 departments represented.
- `department_mix.csv` — Department composition of the product shortlists.
- `list_comparison.csv` — Comparison of the original and capped lists, including the 3.65-percentage-point difference.
- `stability_check_summary.csv` — Results at the 1,000-purchase threshold, including 18 of 20 original products retained and 14 of 20 capped products retained.
- `stability_check_detail.csv` — Product-level changes between the 500- and 1,000-purchase rankings.
- `top5_by_department.csv` — Additional high-ranking products within each department.

Figures `fig1_top20_pure.png` through `fig4_reorder_rate_distribution.png` visualize the rankings, department composition, and reorder-rate distribution.

## Repo layout

```
instacart-buy-it-again/
├── ai/prompts/       AI prompt, response and team edits
├── data/             local data only (not committed)
├── outputs/          generated tables and charts
├── sql files/        SQL data pulls
├── python files/    Python analysis notebook (analysis.ipynb)
├── README.md
└── requirements.txt
```
---

## How we use AI

The full AI prompt, response, and team review edits are documented in `ai/prompts/`.
We use free-tier Claude in an Editor role to review and improve the clarity, wording, and presentation of our team's analysis. The team independently validates all numerical results and retains responsibility for the analysis, interpretation, and final recommendation.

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

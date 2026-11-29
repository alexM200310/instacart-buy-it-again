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

_To be completed by Morgan: restore the database backup in DBeaver, then run the files in `sql files/`. List the expected row counts._

## Run the analysis

_To be completed by Alex: which file to run, in what order._

## Where results live

_To be completed: map each number in the Results section to its file in `outputs/`._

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

# 🛒 Superstore Sales Analysis
**Tools:** MySQL · Python · Pandas · Matplotlib · Seaborn  
**Dataset:** 9,994 orders · 2014–2017 · 21 columns

---

## 📌 Project Objective
Analyze 4 years of retail sales data to identify regional performance 
gaps, loss-making products, and seasonal trends — and provide 
actionable business recommendations.

---

## 🔍 Key Findings

### 1️⃣ Regional Discount Strategy
| Region | Avg Discount | Profit Margin |
|--------|-------------|---------------|
| West   | 11%         | +22% ✅       |
| East   | 15%         | +16%          |
| South  | 15%         | +16%          |
| Central| 24%         | -10% ❌       |

> Central region's aggressive discounting is costing $33,844 
> in recoverable profit every cycle.

### 2️⃣ Loss-Making Sub-Categories
| Sub-Category | Total Loss |
|-------------|------------|
| Tables      | -$17,725   |
| Bookcases   | -$3,473    |
| Supplies    | -$1,189    |

### 3️⃣ Sales Seasonality
- Q4 (Oct–Dec) peaks every year consistently
- Q1 dip every year across all 4 years
- Overall upward growth trend 2014 → 2017

---

## 🧹 Data Quality
- Discovered 1,708 rows (17%) with negative shipping days
- Root cause: Order/Ship dates systematically swapped
- Fixed by swapping dates — 100% data preserved

---

## 📊 Charts
![Regional Analysis](regional_analysis.png)
![Loss Categories](loss_categories.png)
![Monthly Trend](monthly_trend.png)

---

## 💡 Business Recommendations
1. Cap Central region discounts at 15% → recover $33,844 profit
2. Review Furniture pricing strategy — Tables losing $17,725
3. Increase Q1 marketing spend to flatten seasonal dip

---

## 🗂️ Files
| File | Description |
|------|-------------|
| `project1_queries.sql` | All SQL queries with comments |
| `Project1_Sales_Analysis.ipynb` | Python EDA notebook |
| `regional_analysis.png` | Regional performance chart |
| `loss_categories.png` | Loss-making sub-categories chart |
| `monthly_trend.png` | Monthly sales trend chart |


🔗 [Live Power BI Dashboard](https://app.powerbi.com/groups/me/reports/41e7210a-956f-41ad-aeab-573ca8ba2363)

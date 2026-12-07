# AtliQ Hardware – SQL Analytics Project

SQL analysis for **AtliQ Hardware**, an imaginary computer hardware company, to move its reporting from Excel to fast, data-backed answers straight from the database.

---

##  The Problem

AtliQ Hardware is one of the leading computer hardware producers in India, with business in several countries.

The company was struggling to make quick, data-backed decisions because its reporting relied heavily on Excel. This project uses SQL to answer business questions directly from the company's database.

---

##  Business Model

- AtliQ Hardware **manufactures** computer hardware in its own plants and ships the products to **warehouses**.
- It sells this hardware to **retailers**. For AtliQ, these retailers are its **customers**.
- Sales happen through two platforms:
  - **Brick & Mortar** (physical stores)
  - **E-commerce** (online)

```
Manufacturing Plant ──► Warehouse ──► Retailers (AtliQ's customers) ──► Consumers
                                        ├── Brick & Mortar
                                        └── E-commerce
```

---

##  Understanding the P&L

Example: AtliQ sells a mouse to retailer **X**.

| Line item | Description | Amount |
|---|---|---:|
| **Gross Price** | Price AtliQ charges the retailer | $30 |
| − Pre-Invoice Deductions | Discount agreed before the invoice | $2 |
| **= Net Invoice Sales** | | **$28** |
| − Post-Invoice Deductions | Promotional offers, placement fees, performance rebates | $3 |
| **= Net Sales (Revenue)** | | **$25** |
| − Cost of Goods Sold (COGS) | | $20 |
| **= Gross Margin** | | **$5** |
| **Gross Margin %** | GM / Net Sales | **20%** |

```
Net Invoice Sales = Gross Price − Pre-Invoice Deductions
Net Sales         = Net Invoice Sales − Post-Invoice Deductions
Gross Margin      = Net Sales − COGS
Gross Margin %    = Gross Margin / Net Sales
```

---

##  Database Tables 

### Dimension tables
| Table | Description |
|---|---|
| `dim_customer` | Customers (retailers), their market, region and platform/channel |
| `dim_product` | Products, with division, segment, category and variant |

### Fact tables
| Table | Description |
|---|---|
| `fact_sales_monthly` | Monthly sold quantity by product and customer |
| `fact_forecast_monthly` | Monthly forecast quantity by product and customer |
| `fact_gross_price` | Gross price of each product by fiscal year |
| `fact_manufacturing_cost` | Manufacturing cost of each product by year (used for COGS) |
| `fact_freight_cost` | Freight cost percentage by market and fiscal year |
| `fact_pre_invoice_deductions` | Pre-invoice discount % by customer and fiscal year |
| `fact_post_invoice_deductions` | Post-invoice discount % by customer, product and date |

---

##  Tasks

| # | Task | Script | Status |
|---|---|---|---|
| 1 | Monthly product-level sales report for Croma India (FY 2021) | [Task_1](Tasks/Task_1_Croma_Monthly_Product_Sales/) |  Done ([#1](../../issues/1)) |
| 2 | Monthly gross sales report for Croma India | [Task_2](Tasks/Task_2_Croma_Monthly_Gross_Sales/) |  Done ([#2](../../issues/2)) |
| 3 | Yearly gross sales report for Croma India | [Task_3](Tasks/Task_3_Croma_Yearly_Gross_Sales/) |  Done ([#3](../../issues/3)) |

---

##  Tools

- MySQL / MySQL Workbench

---

*AtliQ Hardware is a fictional company used for learning purposes.*

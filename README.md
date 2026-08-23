# Portfolio Projects

This repository contains my Data Analytics portfolio projects, covering SQL, Excel, and Power BI.

### Basic Excel

<details>
<summary><b> Project 1: Bike Store Sales Analysis</summary>
<br>

**Tool Used:** Microsoft Excel (Pivot Tables)

**Overview:** This project analyses sales data from a European bike store using Excel Pivot Tables to uncover revenue trends across geographic regions, customer demographics, and product categories.

**Key Features & Analysis:**

* **Raw Data Structure:** Contains granular transaction details including dates, demographics (age group, gender), location (country, state), and product categories.
  
  ![Original Sales Data](https://github.com/bberhe92/DataAnalystPortfolioProjects/blob/e8f1b654e1078a61b7ff32e3b0cce2408122563c/Visuals/original-data.png)

* **Revenue Analysis by Country & Year:** A Pivot Table summarising total revenue performance across key international markets from 2011 to 2016.
  
  ![Revenue Pivot Table](https://github.com/bberhe92/DataAnalystPortfolioProjects/blob/e8f1b654e1078a61b7ff32e3b0cce2408122563c/Visuals/revenue-pivot.png)
 
* **Financial Summary & Demographics:** Aggregated metrics for total revenue, cost, profit, and custom calculated fields, complete with gender filtering to evaluate audience segments.
  
  ![Sales and Profit Summary](https://github.com/bberhe92/DataAnalystPortfolioProjects/blob/e8f1b654e1078a61b7ff32e3b0cce2408122563c/Visuals/sales-pivot.png)

</details>

<details>
<summary><b> Project 2: Core Excel Formulas Showcase</b></summary>
<br>

**Tool Used:** Microsoft Excel (VLOOKUP, XLOOKUP, INDEX/MATCH, SUMIFS)

**Dataset:** Global Video Game Sales (`vgsales`)

**Overview:** An interactive dashboard demonstrating core lookup methods and conditional aggregation formulas in Excel.

![vgsales](https://github.com/bberhe92/DataAnalystPortfolioProjects/blob/782144ffdb665a715c3430272886cd958f10d4bc/Visuals/vgsales.png)

**Key Formulas Used:**
* **VLOOKUP:** Performs standard rightward lookups across continuous data ranges (`=VLOOKUP(B4,vgsales!B:K,10,FALSE)`).
* **XLOOKUP:** Modern lookup function for dynamic vertical and horizontal column retrieval (`=XLOOKUP(E4,vgsales!B:B,vgsales!E:E)`).
* **INDEX & MATCH:** Flexible combination method for dynamic column referencing (`=INDEX(vgsales!F:F, MATCH(B12,vgsales!B:B,0))`).
* **SUMIFS:** Conditional sum aggregation filtering overall sales by specific genre (`=SUMIFS(vgsales!K:K, vgsales!E:E, E12)`).

![Formula](https://github.com/bberhe92/DataAnalystPortfolioProjects/blob/782144ffdb665a715c3430272886cd958f10d4bc/Visuals/Formula.png)

</details>
  

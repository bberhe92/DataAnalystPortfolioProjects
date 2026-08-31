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
  
<details>
<summary><b> Project 3: Cleaning Data</summary>
<br>

**Tool Used:** Microsoft Excel (Text Functions, Data Tools, Formatting)

**Dataset:** US Presidents Historical Record

**Overview:** Cleaned and standardized a messy raw dataset containing inconsistent text casing, extra spacing, duplicate records, and improperly formatted fields.

**Before Cleaning (Raw Data):**
![Uncleaned Data](https://github.com/bberhe92/DataAnalystPortfolioProjects/blob/48c322dc508b2874c6e37edbb267b33774496cc4/Visuals/Data_Cleaning_1.png)

**After Cleaning (Processed Data):**
![Cleaned Data](https://github.com/bberhe92/DataAnalystPortfolioProjects/blob/48c322dc508b2874c6e37edbb267b33774496cc4/Visuals/Data_Cleaning_2.png)

**Key Cleaning Techniques Applied:**
* **`PROPER()`:** Corrected text casing for name columns (e.g., converting lowercase `john adams` and uppercase `JAMES MONROE` to proper title case).
* **`TRIM()`:** Removed irregular trailing and double spaces throughout text fields.
* **Remove Duplicates:** Identified and removed duplicate rows (e.g., duplicate entries for `Woodrow Wilson` and `Barack Obama`).
* **Format Changes & Filtering:** Applied consistent Currency formatting to salary values, standardized Date formats across columns, and added interactive Filter headers.

</details>

<details>
<summary><b> Project 4: Bike Sales Data Analysis & Excel Dashboard</summary>
<br>

**Tool Used:** Microsoft Excel (Pivot Tables, Pivot Charts, Slicers, Data Cleaning)

### **Business Recommendation & Executive Summary**
This project showcases how Excel can easily handle end-to-end data analysis. By turning messy spreadsheet rows into a clear visual story, I found that middle-aged people with short work commutes are the best target audience for future marketing campaigns.

### 📊 **Final Interactive Dashboard**
![Excel Bike Sales Dashboard](https://github.com/bberhe92/DataAnalystPortfolioProjects/blob/22de46cf77db7ee944574d6e1943f6a67b99f37b/Visuals/Final_Dashboard.png)

---

### 🧮 **Pivot Tables & Underlying Analytics**
![Pivot Tables Sheet](https://github.com/bberhe92/DataAnalystPortfolioProjects/blob/22de46cf77db7ee944574d6e1943f6a67b99f37b/Visuals/Dashboard_analysis.png)

**Key Takeaways:**
* **Income:** Bike buyers earn higher average incomes across both genders.
* **Commute Distance:** Purchasing peaks for short commutes (0–1 miles) and drops off as distance increases.
* **Demographics:** Middle-aged customers represent the largest segment of buyers.

</details>

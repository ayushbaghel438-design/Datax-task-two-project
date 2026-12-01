# Datax-task-two-project
# Superstore: Data Visualization & Storytelling

**Task 2 - Data Analyst Internship (DataX Labs)**

## Objective
Create visualizations that tell a clear business story from the Superstore sales data.

## Tools
Power BI (dashboard), SQL Server (SSMS) (validation of every number), Python (data cleaning and report charts).

## Dataset
Superstore sales data, Jan 2015 - Dec 2018. After cleaning (806 blank rows and 504 duplicates removed): 9,994 order lines, 5,009 orders, 793 customers.

## What I did
1. Cleaned the data and converted dates (`Superstore_clean.csv`).
2. Wrote SQL queries to calculate KPIs, yearly and monthly trends, category and sub-category profit, discount impact, state and region performance (`analysis_queries.sql`).
3. Built DAX measures and a date table for the Power BI dashboard (`dax_measures.txt`).
4. Chose the right chart for each question (bar for comparison, line for trend), used only navy and grey with red for losses, and gave every chart an insight title.
5. Created a storyboard summary and a visual report (`Superstore_Visual_Report.pdf`).

## Key insights
- Sales grew 29% (2017) and 20% (2018); Sep, Nov and Dec bring 43% of sales.
- Total profit is $286K (12.5% margin), but Furniture earns only 2.5% margin.
- Tables (-$17.7K), Bookcases and Supplies are loss-making.
- Orders with more than 20% discount lose $135K in total; orders with 0-20% discount earn $422K.
- 10 states lose money; Texas, Ohio and Pennsylvania are the worst. Central region margin is 7.9% vs 14.9% in West.

## Recommendations
Cap discounts at 20%, review pricing for Tables and Bookcases, fix the weak states and Central region, and prepare stock and campaigns before Sep-Dec.

## Repository structure
```
superstore-visual-storytelling/
├── data/Superstore_clean.csv
├── sql/analysis_queries.sql
├── dashboard/Superstore_Dashboard.pbix     (add after building in Power BI)
├── dax_measures.txt
├── screenshots/                            (chart PNGs + your Power BI dashboard screenshots)
├── Superstore_Visual_Report.pdf
└── README.md
```


<img width="1063" height="530" alt="image" src="https://github.com/user-attachments/assets/2623e13f-b862-45f4-8be7-1ec85b9ba0bc" />


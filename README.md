# Banking-Customer-Churn-Analysis
A data analytics project exploring customer attrition patterns, customer behaviour, and factors associated with churn using SQL, Python, and Power BI.
This project aims to analyse customer attrition in a bank's credit-card customer dataset, identify customer segments with higher observed churn rates, and uncover behavioural patterns that may help inform customer retention strategies.

## Business Objective
Understand which customer groups show higher attrition and how customer activity, transaction behaviour, and banking relationships differ between existing and attrited customers.

## Dataset Description
The project uses the Bank Churners dataset sourced from Hugging Face. It contains 10,127 customer records covering customer demographics, banking relationships, credit usage, and transaction behaviour.

**Dataset Source:** Hugging Face – Bank Churners

### Dataset Overview:
- 10,127 customer records
- 22 columns in the cleaned dataset
- No missing values
- No duplicate records

### Key Information Included:
- Customer demographics: Age, Gender, Education, Income and Marital Status.
- Banking relationships: Card Category and Total Relationship Count.
- Customer activity: Months Inactive and Contacts Count.
- Credit information: Credit Limit and Revolving Balance.
- Transaction behaviour: Transaction Amount and Transaction Count.

**Target Variable:** Attrition_Flag
This column identifies customers as either Existing Customers or Attrited Customers.

## Data Cleaning and Preparation
Python (Pandas) was used to clean and prepare the dataset before conducting exploratory data analysis.

The following steps were performed:
1. **Dataset Inspection:** Examined the dataset structure, column names, data types and dimensions.
2. **Removed Unnecessary Columns:** Removed two precomputed Naive Bayes classification columns that were not required for the analysis.
3. **Missing Value Check:** Checked all columns for missing values. No missing values were found.
4. **Duplicate Check:** Checked for duplicate records. No duplicate rows were found.
5. **Age Group Creation:** Created a new `Age_Group` column to classify customers into age ranges:
   - 26–35
   - 36–45
   - 46–55
   - 56–65
   - 66–75
6. **Data Validation:** Verified the final dataset dimensions and checked the cleaned data for consistency.

**Final Dataset:**
- Rows: 10,127
- Columns: 22
- Missing Values: 0
- Duplicate Rows: 0
The cleaned dataset was saved as `BankChurners_Cleaned.csv` and used for further analysis in SQL and Power BI.

## SQL Analysis
SQL was used to analyse customer churn patterns and compare the behaviour of existing and attrited customers.
The cleaned dataset was imported into MySQL Workbench, where queries were written to investigate different aspects of customer attrition.

### Key Analysis Performed
1. **Overall Churn Analysis:** Calculated the total number of customers, attrited customers, existing customers and overall churn rate.
2. **Demographic Analysis:** Examined churn rates across gender, age groups, education, marital status and income categories.
3. **Customer Relationship Analysis:** Investigated the relationship between the number of products held by customers and their churn rates.
4. **Customer Activity Analysis:** Analysed inactivity periods and customer contact frequency.
5. **Transaction Analysis:** Compared average transaction amounts and transaction counts between existing and attrited customers.
6. **Credit Behaviour Analysis:** Examined credit limits, revolving balances and average credit utilisation.
7. **Customer Segmentation:** Created exploratory customer segments based on product relationships and transaction activity to identify groups with different observed churn rates.

### Key Findings from SQL Analysis
- **Overall Customer Churn:** Out of 10,127 customers, 1,627 were attrited, resulting in an overall churn rate of **16.07%**.
- **High-Risk Exploratory Segment:** Customers with 2 or fewer product relationships and fewer than 50 transactions had an observed churn rate of **88.89%**.
- **Low-Transaction Segment:** Customers with fewer than 50 transactions had an observed churn rate of **29.97%**.
- **Low-Relationship Segment:** Customers with 2 or fewer product relationships had an observed churn rate of **12.13%**.
- **Other Customers:** The remaining customer segment had an observed churn rate of **4.90%**.

These segments were created for exploratory analysis. Their churn rates describe patterns in this dataset and should not be interpreted as validated predictions of future customer churn.

## Exploratory Data Analysis (Python)
Python was used to perform Exploratory Data Analysis (EDA) with the help of Pandas and other data analysis libraries. The analysis focused on understanding customer demographics, transaction behaviour, credit usage and differences between existing and attrited customers.

### Analysis Performed
1. **Customer Distribution:** Examined the distribution of existing and attrited customers.
2. **Demographic Analysis:** Analysed churn rates across age groups, gender, education, marital status, income and card categories.
3. **Transaction Behaviour:** Compared average transaction amounts and transaction counts between existing and attrited customers.
4. **Credit Utilisation Analysis:** Examined differences in credit limits, revolving balances and average credit utilisation.
5. **Customer Relationship Analysis:** Investigated differences in the number of products held by existing and attrited customers.
6. **Customer Activity Analysis:** Explored inactivity periods and customer contact frequency.

### Key Findings from Python EDA
- **Overall Churn Rate:** 16.07% of customers were attrited.
- **Gender:** Female customers had a churn rate of 17.36%, compared with 14.62% for male customers.
- **Age Group:** Customers aged 46–55 had a churn rate of 16.64%, the highest among the larger age groups.
- **Education:** Customers with a Doctorate had the highest observed churn rate at 21.06%.
- **Income:** Customers earning less than $40K had a churn rate of 17.19%.
- **Transaction Count:** Attrited customers averaged 44.93 transactions, compared with 68.67 for existing customers.
- **Transaction Amount:** Attrited customers had an average transaction amount of 3,095.03, compared with 4,654.66 for existing customers.
- **Revolving Balance:** Attrited customers had an average revolving balance of 672.82, compared with 1,256.60 for existing customers.
- **Credit Utilisation:** Attrited customers had an average utilisation ratio of 16.25%, compared with 29.64% for existing customers.

These findings highlight differences in customer behaviour and characteristics associated with attrition. They represent observed relationships and do not establish causation.<br>
**Note on Sample Size:** The Platinum card category (20 customers) and the 66–75 age group (10 customers) have relatively small sample sizes. Therefore, their observed churn rates should be interpreted cautiously and not treated as conclusive trends.

## Power BI Dashboard
An interactive three-page dashboard was developed using Microsoft Power BI to visualize customer churn patterns and explore factors associated with customer attrition.

### Page 1 – Churn Overview
Provides a high-level summary of customer attrition through key performance indicators and demographic analysis.

**Key Components:**
- Total Customers
- Attrited Customers
- Existing Customers
- Overall Churn Rate
- Customer churn distribution
- Churn rate by age group
- Churn rate by gender
- Churn rate by education level

### Page 2 – Customer Behaviour Analysis
Focuses on customer activity, product relationships and transaction behaviour.

**Key Components:**
- Churn rate by number of products
- Churn rate by months inactive
- Churn rate by number of customer contacts
- Average transaction count by customer status
- Average transaction amount by customer status
- Average revolving balance by customer status

### Page 3 – Customer Insights
Explores customer attrition across different demographic and financial categories.

**Key Components:**
- Churn rate by income category
- Churn rate by marital status
- Churn rate by card category
- Churn rate by education level
- Churn rate by age group

### Interactive Features
- **Synced Slicers:** Gender, age group and card category filters are synchronized across all three pages.
- **Reset Filters:** A bookmark-based button allows users to clear applied filters and restore the default dashboard view.
- **Interactive Visuals:** Charts respond dynamically to selected filters, allowing users to explore different customer segments.

## Business Insights and Recommendations
Based on the SQL analysis, Python EDA and Power BI dashboard, the following insights and recommendations were identified.

| Business Insight | Recommendation |
|---|---|
| Customers with fewer product relationships showed higher churn rates in some groups. | Investigate the needs of customers with fewer banking products and explore suitable cross-selling opportunities. |
| Attrited customers had lower average transaction counts and transaction amounts. | Study ways to improve customer engagement through relevant banking services and communication. |
| Attrited customers had lower average revolving balances and credit utilisation. | Examine whether lower credit product engagement is associated with customer attrition. |
| Female customers showed a higher observed churn rate than male customers. | Investigate whether differences in customer experience or service needs contribute to this gap. |
| Customers with higher inactivity and contact frequency showed elevated churn rates in several categories. | Review customer feedback and service interactions to identify possible dissatisfaction or unresolved issues. |
| The exploratory high-risk segment had an 88.89% churn rate. | Prioritise further investigation of this segment to understand its characteristics and potential retention needs. |

**Overall Business Takeaway:**
Customer transaction activity and the number of banking products held were among the notable factors associated with attrition in this dataset. Analysing these patterns can help a bank identify customer groups that may benefit from closer engagement and further investigation.

*Note: These recommendations are based on observed associations in the dataset. They do not establish causation or predict future customer churn.*

## Tools and Technologies Used
| Tool / Technology | Purpose |
|---|---|
| **Python** | Data cleaning, preparation and exploratory data analysis |
| **Pandas** | Data manipulation and analysis |
| **NumPy** | Numerical operations |
| **MySQL Workbench** | SQL queries, customer segmentation and churn analysis |
| **Microsoft Power BI** | Interactive dashboard development and data visualization |
| **DAX** | Creating calculated measures and KPIs |
| **GitHub** | Project documentation and portfolio presentation |

### Dashboard Preview
#### Page 1 – Churn Overview
![Churn Overview](Screenshots/Churn_Overview.png)

#### Page 2 – Customer Behaviour Analysis
![Customer Behaviour Analysis](Screenshots/Customer_Behaviour_Analysis.png)

#### Page 3 – Customer Insights
![Customer Insights](Screenshots/Customer_Insights.png)

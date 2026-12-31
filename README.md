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


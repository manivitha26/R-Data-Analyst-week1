# R-Data-Analyst-week1
# Week 1 – Data Cleaning and Preliminary Analysis with R

## 📊 Project Overview

This project focuses on **data cleaning, preprocessing, and preliminary exploratory data analysis using R**. The Titanic dataset was selected as a publicly available dataset because it contains both numerical and categorical variables, along with missing values and potential outliers.

The main goal of this project is to understand the dataset, identify data quality issues, apply appropriate cleaning techniques, and perform exploratory analysis to discover useful patterns and initial insights.

---

## 🎯 Objectives

- Import and understand a real-world dataset using R.
- Examine the structure and characteristics of the dataset.
- Identify and handle missing values.
- Detect potential outliers.
- Perform data transformation and normalization.
- Encode categorical variables.
- Generate descriptive statistics.
- Perform correlation analysis.
- Create meaningful visualizations.
- Document the complete data-cleaning and analysis process.

---

## 📁 Dataset

### Titanic Dataset

The Titanic dataset contains information about passengers who travelled on the RMS Titanic.

### Important Variables

| Variable | Description |
|---|---|
| PassengerId | Unique passenger identification number |
| Survived | Survival status (0 = No, 1 = Yes) |
| Pclass | Passenger class |
| Name | Passenger name |
| Sex | Passenger gender |
| Age | Passenger age |
| SibSp | Number of siblings/spouses aboard |
| Parch | Number of parents/children aboard |
| Ticket | Ticket number |
| Fare | Passenger fare |
| Cabin | Cabin number |
| Embarked | Port of embarkation |

---

## 🧹 Data Cleaning

The following preprocessing techniques were performed:

### Missing Value Handling

- Missing `Age` values were handled using median imputation.
- Missing `Embarked` values were replaced using the most frequent category.
- The `Cabin` variable was removed because it contained a large number of missing values.

### Outlier Detection

Boxplots were used to identify potential outliers, particularly in the `Fare` variable.

### Normalization

Numerical values were normalized where required to make them suitable for further analysis.

### Categorical Encoding

Categorical variables such as `Sex` and `Embarked` were converted into numerical representations.

---

## 📈 Exploratory Data Analysis

The project uses several R functions and visualization techniques, including:

- `head()`
- `str()`
- `summary()`
- `dim()`
- `is.na()`
- `colSums()`
- Histograms
- Bar charts
- Boxplots
- Scatter plots
- Correlation analysis

---

## 🔍 Initial Insights

The analysis provided several initial observations:

- The dataset contains missing values that require preprocessing.
- Age contains missing observations and requires imputation.
- Cabin contains a significant number of missing values.
- Fare contains potential outliers.
- Passenger Class 3 represents a large proportion of passengers.
- Male passengers are more numerous than female passengers.
- More passengers did not survive than survived.
- Passenger characteristics show differences across survival groups.

---

## 🛠️ Technologies Used

- **R**
- **RStudio**
- **R Base Functions**
- **ggplot2**
- **dplyr**
- **tidyr**
- **caret**

---

## 📂 Project Structure

```text
R-Data-Analyst-week1/
│
├── titanic.csv
├── cleaned_titanic.csv
├── titanic.txt
├── cleaned_titanic.txt
├── week1_analysis.R
├── Week1_Data_Cleaning_R_Report.docx
│
└── screenshot/
    └── Analysis screenshots

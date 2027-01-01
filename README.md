Cybercrime in India – State-wise Analysis (2020–2024)

Project Overview

Cybercrime in India – State-wise Analysis is an R programming project that examines reported cybercrime cases across Indian States and Union Territories between 2020 and 2024.

The project focuses on identifying year-wise trends, geographical distribution, crime-category patterns and changes in the contribution of individual States and Union Territories to the national total.

It uses data analysis, statistical summaries, advanced analysis and data visualization techniques to extract meaningful insights from official cybercrime statistics.

Project Objectives

- Analyze the growth of reported cybercrime cases between 2020 and 2024.
- Identify States and Union Territories with the highest and lowest reported cases.
- Examine changes in state-wise contribution to national cybercrime cases.
- Analyze the distribution of different cybercrime categories.
- Identify the major crime categories contributing to reported cases.
- Present analytical findings through meaningful visualizations.

Technology Stack

Technology| Purpose
R| Data analysis and programming
RStudio| Development environment
ggplot2| Data visualization
scales| Chart label formatting
Git| Version control
GitHub| Repository hosting

Dataset Information

The project uses official cybercrime statistics published by the National Crime Records Bureau (NCRB), Ministry of Home Affairs, Government of India.

The five-year consolidated data was obtained from the Ministry of Home Affairs publication released through the Press Information Bureau.

Official Source: "National Cyber Crime Data – Ministry of Home Affairs (21 July 2026)" (https://www.pib.gov.in/PressReleasePage.aspx?PRID=2287039)

The source contains two relevant annexures:

1. State/UT-wise Cybercrime Data

- Source: Annexure I
- Coverage: 2020–2024
- 36 States and Union Territories.

2. Crime Head-wise Cybercrime Data

- Source: Annexure II
- Coverage: 2020–2024
- 31 individual crime categories and summary categories.

Data Preparation

The official statistics were structured into two CSV files for analysis:

- "india_cybercrime_statewise_2020_2024.csv"
- "india_cybercrime_crimehead_2020_2024.csv"

The datasets were imported, inspected and validated using R.

Data Note: Five individual crime categories contain unavailable values for 2020–2023. These values were retained as missing values rather than automatically replaced with zero.

Project Structure

Cybercrime_India/
│
├── data/
│   ├── india_cybercrime_statewise_2020_2024.csv
│   └── india_cybercrime_crimehead_2020_2024.csv
│
├── Scripts/
│   ├── 01_import_data.R
│   ├── 02_exploratory_data_analysis.R
│   ├── 03_data_visualization.R
│   ├── 04_analytical_findings.R
│   ├── 05_advanced_analysis.R
│   └── 06_final_insights.R
│
└── README.md

Analysis Workflow

Script| Description
01 – Data Import| Data importing, inspection and validation
02 – Exploratory Data Analysis| Year-wise, state-wise and crime-category analysis
03 – Data Visualization| Creation of seven analytical charts
04 – Analytical Findings| Interpretation of major findings
05 – Advanced Analysis| State contribution, classification and dominance analysis
06 – Final Insights| Consolidated findings and project conclusion

Key Findings

1. Overall Cybercrime Growth

- Reported cases increased from 50,035 in 2020 to 101,928 in 2024.
- This represents an overall increase of approximately 103.71%.
- The highest year-on-year growth occurred in 2023, at approximately 31.15%.

2. State-wise Analysis

- Telangana recorded the highest number of reported cases in 2024, with 27,230 cases.
- Karnataka ranked second with 21,993 cases.
- The top five States contributed approximately 75.15% of reported cases in 2024.
- Telangana was the dominant State in three of the five years analyzed.

3. Crime Category Analysis

The three leading crime categories in 2024 were:

Crime Category| Reported Cases
Computer Related Offences| 36,920
Fraud| 29,758
Cheating| 19,296

Together, these three categories accounted for approximately 84.35% of reported cases in 2024.

4. Advanced State Contribution Analysis

- 16 States/UTs increased their contribution to national cybercrime cases between 2020 and 2024.
- 20 States/UTs experienced a decrease in their contribution.
- Telangana recorded the highest national contribution in 2024, at approximately 26.71%.

## Data Visualizations

### 1. Top 10 Cybercrime Categories (2024)
![Top 10 Crime Categories](Plots/01_top_crime_categories.png)

### 2. Year-wise Cybercrime Trend (2020–2024)
![Yearly Cybercrime Trend](Plots/02_yearly_cybercrime_trend.png)

### 3. Top 10 States/UTs (2024)
![Top 10 States](Plots/03_top_10_states.png)

### 4. Year-wise Cybercrime Growth Rate
![Cybercrime Growth Rate](Plots/04_yearly_growth_rate.png)

### 5. Top 5 Increasing Crime Categories
![Increasing Crime Categories](Plots/05_increasing_crime_categories.png)

### 6. Top 5 Decreasing Crime Categories
![Decreasing Crime Categories](Plots/06_decreasing_crime_categories.png)

### 7. Crime Category Contribution (2024)
![Crime Category Contribution](Plots/07_crime_category_contribution.png)
Data Quality and Limitations

- The analysis is based on reported cybercrime cases, not the actual total incidence of cybercrime.
- Changes in reporting and registration practices may influence recorded figures.
- Five crime categories have missing data for 2020–2023.
- Missing values were not automatically replaced with zero.
- The analysis covers the period from 2020 to 2024 only.

How to Run the Project

Prerequisites

- R
- RStudio

Required Packages

Install the required packages using:

install.packages("ggplot2")
install.packages("scales")

Execution Steps

1. Clone or download this repository.
2. Open the "Cybercrime_India" project in RStudio.
3. Ensure that both CSV files are available inside the "data" folder.
4. Run the scripts in numerical order, starting with "01_import_data.R".
5. Continue through "06_final_insights.R" to reproduce the analysis.

Conclusion

This project demonstrates the application of R programming in analyzing real-world cybercrime statistics.

Through exploratory data analysis, data visualization, statistical summaries and advanced state-wise contribution analysis, the project identifies important geographical and crime-category patterns in reported cybercrime across India between 2020 and 2024.

It also highlights the importance of data quality, missing-value treatment and careful interpretation when working with official crime statistics.

---

Project: Cybercrime in India – State-wise Analysis
Data Period: 2020–2024
Programming Language: R
Development Environment: RStudio
Data Source: National Crime Records Bureau (NCRB), Ministry of Home Affairs, Government of India

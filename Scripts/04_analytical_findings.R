# Script 04: Analytical Finding & Interpretation
#-------------------------------------------------------

# 01. Overall Cybercrime Growth from 2020 to 2024

# calculate absolute increase
overall_increase <- total_2024 - total_2020
#calculate percentage
overall_growth <- (overall_increase/total_2020) * 100

#display
overall_increase
overall_growth

# adding findings 
# Interpretation
cat("Overall Findings:\n")
cat("Cybercrime cases increased by",overall_increase,"between 2020 and 2024.\n")
cat("This represents a growth of",round(overall_growth,2),"percentage\n")

# 02. State-wise Cybercrime Concentration
# select top 5 states
top_5_state <- head(
  cyber_state[order(-cyber_state$Year_2024),],5
)

# Calculate total cases in top 5 State
top_5_state_total <- sum(top_5_state$Year_2024)

# calculate percentage contribution
top_5_state_share <- (
  top_5_state_total/total_2024)*100

# display
top_5_state[,c("State_UT","Year_2024")]
top_5_state_total
top_5_state_share

# Interpretation

cat("State-wise Concentration Findings:\n")
cat("The Top 5 States reported",top_5_state_total,"cybercrime cases in 2024.\n")
cat("Their combined contribution was",round(top_5_state_share),"% of total repored cases.\n")

# 03. Major crime categories
# select top 3 crime category
top_3_crimes <- head(
  individual_crimes[order(-individual_crimes$Year_2024),],3
)
# display
top_3_crimes
top_3_crimes_share
# interpretation
cat("Major Crime Category Finding:\n")
cat("The top 3 crime categories reported",sum(top_3_crimes$Year_2024),"cases in 2024.\n")
cat("Their combined contribution was",
    round(top_3_crimes_share,2),
    "% of total reported cases.\n")

# 04. Increasing vs Decreasing crime categories

# display FInding
cat("Crime Category Trend:\n")
cat("Number of increasing crime categories:",
    nrow(increased_crimes_list),"\n")
cat("Number of decreasing crime categories:",
    nrow(decreased_crimes_list),"\n")
cat("Number of unchanged crime categories:",
    nrow(unchanged_crimes_list),"\n")
cat("Five crime categories are excluded from the compairison",
    "because their 2020 data is missng.\n")

# 05. Data Quality and Limitations

#display missing data findings

cat("Data Quality Finding:\n")
cat(" Total missing values:",
    total_missing_values,"\n")
cat("Crime categories with missing 2020 data:",
    missing_2020_count,"\n")
cat("Percentage of crime categories with missing 2020 data:",
    round(missing_2020_percentage,2),"%\n")
cat("Crime categories with complete 2024 data:",
    complete_2024_crimes,"\n")

# 06. Final Key Findings

cat("       FINAL PROJECT FINDINGS\n")

cat("1. Overall Growth:\n")
cat("Cybercrime cases increased by",
    round(overall_growth, 2), "% between 2020 and 2024.\n\n")

cat("2. State-wise Concentration:\n")
cat("The top 5 states contributed",
    round(top_5_state_share, 2),
    "% of reported cases in 2024.\n\n")

cat("3. Crime Category Concentration:\n")
cat("The top 3 crime categories contributed",
    round(top_3_crimes_share, 2),
    "% of reported cases in 2024.\n\n")

cat("4. Crime Trends:\n")
cat(nrow(increased_crimes_list),
    "crime categories increased, while",
    nrow(decreased_crimes_list),
    "decreased between 2020 and 2024.\n\n")

cat("5. Data Quality:\n")
cat(total_missing_values,
    "missing values were identified in the crime-category dataset.\n")

# 07. Project Conclusion

cat("          PROJECT CONCLUSION\n")

cat("The analysis of cybercrime data in India from 2020 to 2024\n")
cat("shows a significant increase in reported cybercrime cases,\n")
cat("with an overall growth of", round(overall_growth, 2), "%.\n\n")

cat("The analysis also reveals that reported cases are concentrated\n")
cat("in a small number of states and crime categories.\n")

cat("The top 5 states account for",
    round(top_5_state_share, 2), "% of reported cases,\n")

cat("while the top 3 crime categories account for",
    round(top_3_crimes_share, 2), "% of reported cases in 2024.\n\n")

cat("The findings highlight the importance of understanding\n")
cat("regional patterns and major cybercrime categories.\n")

cat("However, missing historical values and differences in\n")
cat("crime reporting practices should be considered when\n")
cat("interpreting the results.\n\n")

cat("This project demonstrates how R programming can be used\n")
cat("for data cleaning, exploratory analysis, visualization,\n")
cat("and analytical interpretation of real-world data.\n")
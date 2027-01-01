# Script 06: Final Insights & Project Summary
# 01. Overall Cybercrime Growth

cat("OVERALL CYBERCRIME GROWTH (2020-2024)\n")

cat("Total reported cases in 2020:", total_2020, "\n")

cat("Total reported cases in 2024:", total_2024, "\n")

cat("Absolute increase in cases:", overall_increase, "\n")

cat("Overall percentage growth:",
    round(overall_growth, 2), "%\n")


# 02. State-wise Major Findings

cat("\nSTATE-WISE MAJOR FINDINGS\n")

cat("Top State in 2024: Telangana\n")

cat("Reported cases in the top State: 27230\n")

cat("Top 5 States' contribution to national cases:",
    round(top_5_state_share, 2), "%\n")

cat("States with increased contribution:",
    increased_share_count, "\n")

cat("States with decreased contribution:",
    decreased_share_count, "\n")

cat("Dominant State in 2020:",
    dominant_2020$State_UT, "\n")

cat("Dominant State in 2024:",
    dominant_2024$State_UT, "\n")


# 03. Crime Category Major Findings

cat("\nCRIME CATEGORY MAJOR FINDINGS\n")

cat("Total individual crime categories:",
    nrow(individual_crimes), "\n")

cat("Top crime category in 2024: Computer Related Offence\n")

cat("Reported cases in the top category: 36920\n")

cat("Top 3 crime categories' contribution: 84.35%\n")

cat("Crime categories with increased cases: 13 \n")

cat("Crime categories with decreased cases: 12\n")


# 04. Data Quality and Limitations

cat("\nDATA QUALITY AND LIMITATIONS\n")

cat("Total missing values in crime category data:",
    sum(is.na(cyber_type)), "\n")

cat("Categories with missing values in 2020:",
    sum(is.na(cyber_type$Year_2020)), "\n")

cat("Categories with complete 2024 data:",
    sum(!is.na(cyber_type$Year_2024)), "\n")

cat("Total individual crime categories:",
    nrow(individual_crimes), "\n")

cat("\nLimitations:\n")

cat("1. Five crime categories have missing data from 2020 to 2023.\n")

cat("2. Analysis is based on reported cybercrime cases.\n")

cat("3. Changes in reporting and registration practices may influence the recorded figures.\n")

cat("4. Missing values have not been treated as zero.\n")


# 05. Final Project Conclusion

cat("\nFINAL PROJECT CONCLUSION\n")

cat("1. Reported cybercrime cases increased by",
    round(overall_growth, 2),
    "% between 2020 and 2024.\n")

cat("2. Telangana was the dominant State in 2024.\n")

cat("3. The top five States contributed",
    round(top_5_state_share, 2),
    "% of reported cases in 2024.\n")

cat("4. Computer Related Offences, Fraud and Cheating were the leading crime categories in 2024.\n")

cat("5. The analysis highlights the concentration and changing distribution of reported cybercrime across States and crime categories.\n")

cat("\nEND OF PROJECT ANALYSIS\n")


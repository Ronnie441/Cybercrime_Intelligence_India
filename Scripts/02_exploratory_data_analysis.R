# SCRIPT 2: EXPLORATORY DATA ANALYSIS
#=================================================
  
# 1. calculate year-wise total cybercrime cases

total_2020 <- sum(cyber_state$Year_2020)
total_2021 <- sum(cyber_state$Year_2021)
total_2022 <- sum(cyber_state$Year_2022)
total_2023 <- sum(cyber_state$Year_2023)
total_2024 <- sum(cyber_state$Year_2024)

#display yearly total
total_2020
total_2021
total_2022
total_2023
total_2024

# 2. calculate year-wise percentage growth

growth_2021 <- ((total_2021 - total_2020) / total_2020) * 100
growth_2022 <- ((total_2022 - total_2021) / total_2021) * 100
growth_2023 <- ((total_2023 - total_2022) / total_2022) * 100
growth_2024 <- ((total_2024 - total_2023) / total_2023) * 100

#display percentage growth

growth_2021
growth_2022
growth_2023
growth_2024

# 3. indentify the highest and lowest reporting states

# find maximum cybercrime case in 2024

max_cases <- max(cyber_state$Year_2024)

# find minimum cybercrime cases in 2024

min_cases <- min(cyber_state$Year_2024)

# identify corresponding states

cyber_state[cyber_state$Year_2024 == max_cases, ]
cyber_state[cyber_state$Year_2024 == min_cases, ]

# 4. Find top 10 States/UTs in 2024

# sort database in descending order

sorted_states <- cyber_state[order(cyber_state$Year_2024, decreasing = TRUE),]

# display top 10 states

top_10_states <- head(sorted_states,10)
top_10_states[,c("State_UT","Year_2024")]

# 5. bottom 10 States/UTs in 2024

# sort dataset in ascending order

sorted_states_ascending <- cyber_state[order(cyber_state$Year_2024, decreasing = FALSE),]

#display bottom 10 States

bottom_10_states <- head(sorted_states_ascending,10)
bottom_10_states[,c("State_UT","Year_2024")]

# 6. State-wise comparison 2020 vs 2024

# calculate change in reported cases

cyber_state$Change_2020_2024 <- cyber_state$Year_2024 - cyber_state$Year_2020

#display state-wise comparison

cyber_state[,c("State_UT","Year_2020","Year_2024","Change_2020_2024")]

# 7.Top 5 State/UTs with highest increase

# Sorted state by highest increase

sorted_increase <- cyber_state[order(cyber_state$Change_2020_2024, decreasing = TRUE),]

# select top 5

top_5_increase <- head(sorted_increase,5)

# display results

top_5_increase[, c("State_UT","Change_2020_2024")]

# 8. Top 5 State/UTs with highest decrease

# sorted state by highest decrease

sorted_decrease <- cyber_state[order(cyber_state$Change_2020_2024, decreasing = FALSE),]

# select bottom 5

top_5_decrease <- head(sorted_decrease,5)

#display result

top_5_decrease[,c("State_UT","Change_2020_2024")]

# 9. Percentage change (2020-2024)

# Calculate Percentage change

cyber_state$Percentage_Change <- ifelse(
  cyber_state$Year_2020 == 0, NA , (cyber_state$Change_2020_2024/ cyber_state$Year_2020) * 100
)

#display result

cyber_state[, c("State_UT","Year_2020","Year_2024","Percentage_Change")]

# 10. Top 5 States/UT by Percentage change

# sort by percentage change

sorted_percentage <- cyber_state[order(cyber_state$Percentage_Change, decreasing = TRUE),]

# select top 5

top_5_percentage <- head(sorted_percentage,5)

# display result

top_5_percentage[,c("State_UT","Percentage_Change")]

# 11. Top 5 States/UTs by percentage decrease

# sorted by percentage change

sorted_percentage_decrease <- cyber_state[order(cyber_state$Percentage_Change, decreasing = FALSE),]

# select bottom 5

top_5_percentage_decrease <- head(sorted_percentage_decrease,5)

#display result
top_5_percentage_decrease[,c("State_UT","Percentage_Change")]

# 12. Count no. of increase, decrease and no change 

# Count State/Uts with a increase

increased_states <- sum(cyber_state$Change_2020_2024 > 0)

# Count State/Uts with a decrease

decreased_states <- sum(cyber_state$Change_2020_2024 < 0)

# Count State/Uts with no change

unchanged_states <- sum(cyber_state$Change_2020_2024 == 0)

# display result
increased_states
decreased_states
unchanged_states

# 13. percentage distribution of State/UTs

# Calculate percentage distribution

increase_percentage <- (increased_states/nrow(cyber_state)) * 100
decrease_percentage <- (decreased_states/nrow(cyber_state)) * 100
unchanged_percentage <- (unchanged_states/nrow(cyber_state)) * 100

#display results

increase_percentage
decrease_percentage
unchanged_percentage

# 14. identify State/UTs with an increased cases

# select States/UTs  

increased_states_list <- cyber_state[cyber_state$Change_2020_2024 > 0,]

#display state name and change
increased_states_list[,c("State_UT","Change_2020_2024")]

# 15. identify State/UTs with an decreased cases

# select States/UTs  

decreased_states_list <- cyber_state[cyber_state$Change_2020_2024 < 0,]

#display state name and change
decreased_states_list[,c("State_UT","Change_2020_2024")]

# 16. identify State/UTs with an unchange cases

# select States/UTs  

unchanged_states_list <- cyber_state[cyber_state$Change_2020_2024 == 0,]

#display state name and change
unchanged_states_list[,c("State_UT","Change_2020_2024")]

# 17. Year-wise totals by crime category

# extract overall total row
total_cyber_crimes <- cyber_type[cyber_type$Crime_Head == "Total Cyber Crimes",]

# display yearly total
total_cyber_crimes[,c("Year_2020","Year_2021","Year_2022","Year_2023","Year_2024")]

# Identify summary row in crime category dataset
cyber_type[grepl("^Total",cyber_type$Crime_Head),"Crime_Head"]

# 18. Extract individual crime categories

#exclude summary rows
individual_crimes <- cyber_type[!grepl("^Total",cyber_type$Crime_Head),]

# check extract data
dim(individual_crimes)
head(individual_crimes)

# 19. Year-wise Total Individual crimes

individual_total_2020 <- sum(individual_crimes$Year_2020,na.rm = TRUE)
individual_total_2021 <- sum(individual_crimes$Year_2021,na.rm = TRUE)
individual_total_2022 <- sum(individual_crimes$Year_2022,na.rm = TRUE)
individual_total_2023 <- sum(individual_crimes$Year_2023,na.rm = TRUE)
individual_total_2024 <- sum(individual_crimes$Year_2024,na.rm = TRUE)

#display result
individual_total_2020
individual_total_2021
individual_total_2022
individual_total_2023
individual_total_2024

# 20. Top 10 Crime categories in 2024

#sort crime category in descending order
sorted_crimes <- individual_crimes[order(individual_crimes$Year_2024, decreasing=TRUE),]

#Extract Top 10
top_10_crimes <- head(sorted_crimes,10)

#display result
top_10_crimes[,c("Crime_Head","Year_2024")]

# 21. Bottom 10 Crime category in 2024

# Sort in ascending order
sorted_crimes_ascending <- individual_crimes[order(individual_crimes$Year_2024, decreasing = FALSE),]

# Extract Bottom 10
bottom_10_crimes <- head(sorted_crimes_ascending,10)

#display result
bottom_10_crimes[,c("Crime_Head","Year_2024")]

# 22. crime category comparison (2020-2024)

# Calculate change
individual_crimes$Change_2020_2024 <- individual_crimes$Year_2024 - individual_crimes$Year_2020

# display result
individual_crimes[,c("Crime_Head","Year_2020","Year_2024","Change_2020_2024")]

# 23. top 5 crime category by increase

#sort by change in descending order
sorted_crimes_increase <- individual_crimes[order(individual_crimes$Change_2020_2024, decreasing = TRUE),]

# select top 5
top_5_crimes_increase <- head(sorted_crimes_increase,5)

#display result
top_5_crimes_increase[,c("Crime_Head","Change_2020_2024")]


# 24. top 5 crime category by decrease

#sort by change in ascending order
sorted_crimes_decrease <- individual_crimes[order(individual_crimes$Change_2020_2024, decreasing = FALSE),]

# select top 5
top_5_crimes_decrease <- head(sorted_crimes_decrease,5)

#display result
top_5_crimes_decrease[,c("Crime_Head","Change_2020_2024")]

# 25. percentage change in crime category
individual_crimes$Percentage_Change <- ifelse(
  individual_crimes$Year_2020 == 0 , NA,(individual_crimes$Change_2020_2024/individual_crimes$Year_2020) * 100
)

# display result
individual_crimes[,c("Crime_Head","Year_2020","Year_2024","Change_2020_2024","Percentage_Change")]

# 26. top 5 crimes by increase percentage

# sort percent change in decreasing order
sorted_crimes_percentage <- individual_crimes[order(individual_crimes$Percentage_Change , decreasing = TRUE),]

# select top 5
top_5_crimes_percentage <- head(sorted_crimes_percentage,5)

# display result
top_5_crimes_percentage[,c("Crime_Head","Percentage_Change")]

# 27. top 5 crimes by decrease percentage

# sort percent change in decreasing order
sorted_crimes_percentage_decrease <- individual_crimes[order(individual_crimes$Percentage_Change , decreasing = FALSE),]

# select top 5
top_5_crimes_percentage_decrease <- head(sorted_crimes_percentage_decrease,5)

# display result
top_5_crimes_percentage_decrease[,c("Crime_Head","Percentage_Change")]

# 28. Count crime categories by trend

increased_crimes <- sum(individual_crimes$Change_2020_2024 > 0,na.rm = TRUE)
decreased_crimes <- sum(individual_crimes$Change_2020_2024 < 0,na.rm = TRUE)
unchanged_crimes <- sum(individual_crimes$Change_2020_2024 == 0,na.rm = TRUE)

# display result
increased_crimes
decreased_crimes
unchanged_crimes

# 29. Percentage distribution of crime trends

# total categories with valid comparison
total_compared_crimes <- increased_crimes + decreased_crimes + unchanged_crimes

# calculate percentages
increase_crime_percentage <- (increased_crimes/total_compared_crimes) * 100
decrease_crime_percentage <- (decreased_crimes/total_compared_crimes) * 100
unchanged_crime_percentage <- (unchanged_crimes/total_compared_crimes) * 100

# display result
increase_crime_percentage
decrease_crime_percentage
unchanged_crime_percentage

# 30. identify crime category with increased cases

increased_crimes_list <- individual_crimes[!is.na(individual_crimes$Change_2020_2024)&individual_crimes$Change_2020_2024 > 0,]

#display
increased_crimes_list[,c("Crime_Head","Change_2020_2024")]

# 31. identify crime category with decreased cases

decreased_crimes_list <- individual_crimes[!is.na(individual_crimes$Change_2020_2024)&individual_crimes$Change_2020_2024 < 0,]

#display
decreased_crimes_list[,c("Crime_Head","Change_2020_2024")]

# 32. identify crime category with no change cases

unchanged_crimes_list <- individual_crimes[!is.na(individual_crimes$Change_2020_2024)&individual_crimes$Change_2020_2024 == 0,]

#display
unchanged_crimes_list[,c("Crime_Head","Change_2020_2024")]

# 33. identify crime category with missing  2020 data

missing_2020_crimes <- individual_crimes[is.na(individual_crimes$Year_2020),]

#display result
missing_2020_crimes[,c("Crime_Head","Year_2020","Year_2024")]

# 34. count missing crime data in 2020
missing_2020_count <- sum(is.na(individual_crimes$Year_2020))

#display
missing_2020_count

# 35. calculate percentage of missing data in year 2020
missing_2020_percentage <- (missing_2020_count / nrow(individual_crimes)*100)

#display
missing_2020_percentage

# 36. count missing data across all year

colSums(is.na(individual_crimes[,2:6]))

# 37. calculate total missing values
total_missing_values <- sum(is.na(individual_crimes[,2:6]))

#display
total_missing_values

# 38. calculate missing data percentage by year

missing_percentage_by_year <- (colSums(is.na(individual_crimes[,2:6]))/nrow(individual_crimes)) * 100

#display result
missing_percentage_by_year

# 39. verify missing category across year
missing_all_four_years <- individual_crimes[is.na(individual_crimes$Year_2020)&
                                              is.na(individual_crimes$Year_2021)&
                                              is.na(individual_crimes$Year_2022)&
                                              is.na(individual_crimes$Year_2023),]
#display
missing_all_four_years[,"Crime_Head"]

# 40. verify 2024 data is complete
complete_2024_crimes <- sum(!is.na(individual_crimes$Year_2024))

#display result
complete_2024_crimes

# 41. calculate completeness percentage
complete_2024_percentage <- (complete_2024_crimes / nrow(individual_crimes))*100

#display result
complete_2024_percentage

# 42. calculate percentage share of each crime category in 2024

individual_crimes$Percentage_Share_2024 <- (individual_crimes$Year_2024 / total_cyber_crimes$Year_2024)*100

# display top 10 category
sorted_crimes_share <- individual_crimes[order(individual_crimes$Percentage_Share_2024, decreasing = TRUE),]

top_10_crimes_share <- head(sorted_crimes_share,10)
top_10_crimes_share[,c("Crime_Head","Year_2024","Percentage_Share_2024")]

# 43. calculate cumulative share of top 3 category
top_3_crimes_share <- sum(top_10_crimes_share$Percentage_Share_2024[1:3])

#display
top_3_crimes_share

# 44. calculate cumulative share of top 5 category
top_5_crimes_share <- sum(top_10_crimes_share$Percentage_Share_2024[1:5])

#display
top_5_crimes_share

# 45. calculate share of remaining category
remaining_crime_share <- 100 - top_5_crimes_share

#display
remaining_crime_share
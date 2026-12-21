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
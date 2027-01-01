# 01. State-wise Contribution to National Cybercrime

# calculate percentage contribution
cyber_state$Percentage_Share_2024 <- (
  cyber_state$Year_2024 / total_2024
) * 100

# sort states by percentage contribution
state_contribution <- cyber_state[
  order(-cyber_state$Percentage_Share_2024),
]

# display top 10 state
head(state_contribution[,c(
  "State_UT","Year_2024","Percentage_Share_2024"
)],10)

# calculate top 5 state contribution
top_5_contribution <- sum(
  head(state_contribution$Percentage_Share_2024,5)
)

#display
top_5_contribution

# 02. State-wise Contribution Classification
cyber_state$Contribution_level <- cut(
  cyber_state$Percentage_Share_2024,
  breaks = c(-Inf,1,5,10,Inf),
  labels = c("Low","Moderate","High","Very High"),
  right = FALSE
)
options(scipen = 999)
# Display state-wise classification
state_classification <- cyber_state[
  order(-cyber_state$Percentage_Share_2024),
  c("State_UT","Percentage_Share_2024","Contribution_level")
]

state_classification

# count states in each contribution level
contribution_summary <- table(
  cyber_state$Contribution_level
)

# display 
contribution_summary

# 03. Year-wise Change in State Contribution
# calculate percentage contribution for 2020
cyber_state$Percentage_Share_2020 <- (
  cyber_state$Year_2020 / total_2020
)*100

# calculate change in Percentage contribution
cyber_state$Share_Change_2020_2024 <- (
  cyber_state$Percentage_Share_2024 -
    cyber_state$Percentage_Share_2020
)

# sort by share change
state_share_change <- cyber_state[
  order(-cyber_state$Share_Change_2020_2024),
  c("State_UT","Percentage_Share_2020","Percentage_Share_2024","Share_Change_2020_2024")
]

# display top 10 state with highest share increase
head(state_share_change,10)

# identify states with highest share decrease
head(state_share_change[order(
  state_share_change$Share_Change_2020_2024),],10)

# count state with increase and decrease contribution

increased_share_count <- sum(
  cyber_state$Share_Change_2020_2024 > 0
)
decreased_share_count <- sum(
  cyber_state$Share_Change_2020_2024 <0
)
unchanged_share_count <- sum(
  cyber_state$Share_Change_2020_2024 == 0
)

# display
cat("State with increased contribution:",increased_share_count,"\n")
cat("State with decreased contribution:",decreased_share_count,"\n")
cat("State with unchanged contribution:",unchanged_share_count,"\n")

# 04. Year-wise state contribution Analysis

# calculate percentage contribution for each year
cyber_state$Share_2020 <- (
  cyber_state$Year_2020 / total_2020
)*100
cyber_state$Share_2021 <- (
  cyber_state$Year_2021 / total_2021
)*100
cyber_state$Share_2022 <- (
  cyber_state$Year_2022 / total_2022
)*100
cyber_state$Share_2023 <- (
  cyber_state$Year_2023 / total_2023
)*100
cyber_state$Share_2024 <- (
  cyber_state$Year_2024 / total_2024
)*100
# verify total share contribution for each year
colSums(cyber_state[,c("Share_2020",
                       "Share_2021",
                       "Share_2022",
                       "Share_2023",
                       "Share_2024")])

# 05. Identify dominant State for each year
# indentify state with highest contribution
dominant_2020<- cyber_state[
  which.max(cyber_state$Share_2020),
  c("State_UT","Share_2020")
]
dominant_2021<- cyber_state[
  which.max(cyber_state$Share_2021),
  c("State_UT","Share_2021")
]
dominant_2022<- cyber_state[
  which.max(cyber_state$Share_2022),
  c("State_UT","Share_2022")
]
dominant_2023<- cyber_state[
  which.max(cyber_state$Share_2023),
  c("State_UT","Share_2023")
]
dominant_2024<- cyber_state[
  which.max(cyber_state$Share_2024),
  c("State_UT","Share_2024")
]

# display
dominant_2020
dominant_2021
dominant_2022
dominant_2023
dominant_2024

# 06. Create dominant state summary
dominant_state_summary <- data.frame(
  Year = 2020:2024,
  State_UT = c(
    dominant_2020$State_UT,
    dominant_2021$State_UT,
    dominant_2022$State_UT,
    dominant_2023$State_UT,
    dominant_2024$State_UT
  ),
  Contribution = c(
    dominant_2020$Share_2020,
    dominant_2021$Share_2021,
    dominant_2022$Share_2022,
    dominant_2023$Share_2023,
    dominant_2024$Share_2024
  )
)

# display
dominant_state_summary

# 07. Frequency of Dominant States/UTs

# count appearances of each state
dominant_state_frequency <- as.data.frame(
  table(dominant_state_summary$State_UT)
)

# rename columns
names(dominant_state_frequency) <- c(
  "State_UT",
  "Years_as_Dominant"
)

# sort by frequency
dominant_state_frequency <- dominant_state_frequency[
  order(-dominant_state_frequency$Years_as_Dominant),
]

# display results
dominant_state_frequency

# 08. Advanced Analysis Summary

cat("ADVANCED ANALYSIS SUMMARY\n")

cat("Total States/UTs analysed:", nrow(cyber_state), "\n")

cat("States with increased national contribution:",
    increased_share_count, "\n")

cat("States with decreased national contribution:",
    decreased_share_count, "\n")

cat("Dominant State in 2020:",
    dominant_2020$State_UT, "\n")

cat("Dominant State in 2024:",
    dominant_2024$State_UT, "\n")

cat("Most frequent dominant State:",
    as.character(dominant_state_frequency$State_UT[1]), "\n")

cat("Number of years as dominant:",
    dominant_state_frequency$Years_as_Dominant[1], "\n")
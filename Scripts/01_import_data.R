#script 1: data import and inspection

# import dataset

cyber_state <- read.csv("data/india_cybercrime_statewise_2020_2024.csv")
cyber_type <- read.csv("data/india_cybercrime_crimehead_2020_2024.csv")

# display first six records
head(cyber_state)
head(cyber_type)

# check dataset dimensions
dim(cyber_state)
dim(cyber_type)

#check column names
names(cyber_state)
names(cyber_type)

# understand dataset structure
str(cyber_state)
str(cyber_type)

# check summary statistics
summary(cyber_state)
summary(cyber_type)

# missing value analysis

#count missing values in each column
colSums(is.na(cyber_state))
colSums(is.na(cyber_type))

#display rows containing missing values
cyber_type[!complete.cases(cyber_type), ]

#find exact positions of missing values
which(is.na(cyber_type), arr.ind = TRUE)

#clean column names

#rename yearly column
names(cyber_state) <- c("State_UT","Year_2020","Year_2021","Year_2022","Year_2023","Year_2024")
names(cyber_type) <- c("Crime_Head","Year_2020","Year_2021","Year_2022","Year_2023","Year_2024")

#verify updated column names
names(cyber_state)
names(cyber_type)

#data validation

#check duplicate records
sum(duplicated(cyber_state$State_UT))
sum(duplicated(cyber_type$Crime_Head))

#check for negative values
sum(cyber_state[, 2:6] < 0, na.rm = TRUE)
sum(cyber_type[, 2:6] < 0, na.rm = TRUE)

#check data types
sapply(cyber_state, class)
sapply(cyber_type, class)

#verify dataset dimensions
dim(cyber_state)
dim(cyber_type)

#display all State and UT names
cyber_state$State_UT
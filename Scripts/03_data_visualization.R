# Script 03: Data Visualization

# Load required library
library(ggplot2)

# top 10 cybercrime categories in 2024
top_10_crimes[,c("Crime_Head","Year_2024")]

# Create horizontal bar chart

plot_01<- ggplot(top_10_crimes,aes(
  x = reorder(Crime_Head,Year_2024),
  y = Year_2024
)) + 
  geom_col(fill = "#6A0DAD") +
  geom_text(
    aes(label = scales :: comma (Year_2024)),
    hjust = -0.2,
    size = 3.5
  )+
  coord_flip() +
  labs(
    title = "Top 10 CyberCrime Category in  India 2024",
    x = "Crime Category",
    y = "Number of Reported Cases"
  ) +
  expand_limits(y = max(top_10_crimes$Year_2024) * 1.08) +
  theme_minimal()

# 02. Year-wise Cybercrime trend (2020-2024)

# Prepare Year wise total case
yearly_trend <- data.frame(
  Year = c(2020,2021,2022,2023,2024),
  Total_Cases = c(50035,52974,65893,86420,101928)
)

# display data for varification
yearly_trend

# Create Year-wise trend line chart
plot_02<-ggplot(yearly_trend,aes(
  x = Year,
  y = Total_Cases
)) +
  geom_line(
     color = "#6A0DAD",
     linewidth = 1.2
  )+
  geom_point(
    colour = "#8A2BE2",
    size = 3
  ) +
  geom_text(
    aes(label = scales::comma(Total_Cases)),
    vjust = -1,
    size = 3.5
  ) +
  labs(
    title = "Year-wise Cybercrime Trend in India(2020-2024)",
    x = "Year",
    y = "Total Reported Cases"
  ) +
  scale_x_continuous(breaks = yearly_trend$Year)+
  scale_y_continuous(labels = scales::comma)+
  theme_minimal()

# 03. Top 10 States/UTs by cybercrime 2024

# display top 10 states/uts
top_10_states[,c("State_UT","Year_2024")]

# Create horizontal bar chart

plot_03<-ggplot(top_10_states,aes(
  x = reorder(State_UT, Year_2024),
  y = Year_2024
))+
  geom_col(fill = "#6A0DAD")+
  geom_text(
     aes(label = scales:: comma(Year_2024)),
     hjust = -0.2,
     size = 3.5
  )+
  coord_flip()+
  labs(
    title = "Top 10 State/UTs by CyberCrime Cases(2024)",
    x = "State/UTs",
    y = "Number of Reported Cases"
  )+
  expand_limits(y = max(top_10_states$Year_2024)*1.08)+
  scale_y_continuous(labels = scales::comma)+
  theme_minimal()

# 04. Year-wise Cybercrime growth rate
yearly_growth <- data.frame(
  Year = yearly_trend$Year[-1],
  Growth_Rate = diff(yearly_trend$Total_Cases) / 
  head(yearly_trend$Total_Cases,-1) * 100
)

# display growth rate data
yearly_growth

# Create yearly growth  rate bar chart
plot_04<-ggplot(yearly_growth,aes(
  x = Year,
  y = Growth_Rate
))+
  geom_col(fill = "#6A0DAD",
           width = 0.6)+
  geom_text(
     aes(label = paste0(round(Growth_Rate,2),"%")),
     vjust = -0.5,
     size = 3.5
  )+
  labs(
    title = "Year-wise CyberCrime Growth Rate in India(2021-2024)",
    x = "Year",
    y = "Growth Rate(%)"
  )+
  expand_limits(y = max(yearly_growth$Growth_Rate) * 1.15)+
  theme_minimal()

# 05. Top 5 Increasing Crime Categories
top_5_crimes_increase[,c("Crime_Head","Year_2020","Year_2024","Change_2020_2024")]

# Create top 5 increasing crime chart
plot_05<-ggplot(top_5_crimes_increase,aes(
  x = reorder(Crime_Head,Change_2020_2024),
  y = Change_2020_2024
))+
  geom_col(fill = "#6A0DAD")+
  geom_text(
    aes(label = scales::comma(Change_2020_2024)),
    hjust = -0.2,
    size = 3.5
  )+
  coord_flip()+
  labs(
    title = "Top 5 Increasing Cybercrime Categories (2020-2024)",
    x = "Crime Category",
    y = "Increase in Reported Cases"
  )+
  expand_limits(y = max(top_5_crimes_increase$Change_2020_2024)+1.15)+
  scale_y_continuous(labels = scales::comma)+
  theme_minimal()

# 06. Top 5 decreasing crime categories
top_5_crimes_decrease[,c("Crime_Head","Year_2020","Year_2024","Change_2020_2024")]

# create chart
plot_06<-ggplot(top_5_crimes_decrease,aes(
  x = reorder(Crime_Head,Change_2020_2024),
  y = Change_2020_2024
))+
  geom_col(fill = "#8A2BE2")+
  geom_text(
    aes(label = scales::comma(Change_2020_2024)),
    hjust = 1.2,
    size = 3.5
  )+
  coord_flip()+
  labs(
    title = "Top 5 Decreasing Cybercrime Categories(2020-2024)",
    x = "Crime Category",
    y = "Change in Reported Cases"
  )+
  theme_minimal()

# 07. crime category contribution 2024
# prepare data
crime_share <- individual_crimes[individual_crimes$Year_2024 > 0,
                                 c("Crime_Head","Year_2024")]

#display top 5
head(crime_share[order(-crime_share$Year_2024),],5)

# prepare donut chart
#calculate percentage contribution
total_cases_2024 <- sum(individual_crimes$Year_2024)
top_5_share <- head(crime_share[order(-crime_share$Year_2024),],5)

#calculate remaining category
other_cases <- total_cases_2024 - sum(top_5_share$Year_2024)

# combine data
donut_data <- rbind(
  top_5_share,
  data.frame(
    Crime_Head = "Other category",
    Year_2024 = other_cases
  )
)

#calculate percentage
donut_data$Percentage <- (donut_data$Year_2024/ total_cases_2024) * 100

#display final data
donut_data

# create donut chart
plot_07<-ggplot(donut_data,aes(
  x = 2,
  y = Percentage,
  fill = Crime_Head
))+
  geom_col(width = 0.8, colour = "white")+
  coord_polar(theta = "y")+
  xlim(0.5,2.5)+
  geom_text(
     aes(label = paste0(round(Percentage,1),"%")),
     position = position_stack(vjust = 0.5),
     size = 3
  )+
  scale_fill_manual(values = c(
    "#6A0DAD",
    "#8A2BE2",
    "#4B0082",
    "#9B5DE5",
    "#4A0A7A",
    "#DCC6FF"
  ))+
  labs(
    title = "Contribution of Cybercrime categories in India 2024",
    fill = "Crime Category"
  )+
  theme_minimal()
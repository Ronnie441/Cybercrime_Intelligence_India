# Script 03: Data Visualization

# Load required library
library(ggplot2)

# top 10 cybercrime categories in 2024
top_10_crimes[,c("Crime_Head","Year_2024")]

# Create horizontal bar chart

ggplot(top_10_crimes,aes(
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
ggplot(yearly_trend,aes(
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

ggplot(top_10_states,aes(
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
ggplot(yearly_growth,aes(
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
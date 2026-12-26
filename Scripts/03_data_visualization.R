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
  geom_col(fill = "steelblue") +
  coord_flip() +
  labs(
    title = "Top 10 CyberCrime Category in  India 2024",
    x = "Crime Category",
    y = "Number of Reported Cases"
  ) +
  theme_minimal()
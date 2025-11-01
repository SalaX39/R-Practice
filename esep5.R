library(dplyr)

x=1
result <- case_when(
x > 10 ~ "x bigger than 10",
x < 10 ~ "x smaller than 10",
TRUE ~ "x equal 10"
)
print(result)
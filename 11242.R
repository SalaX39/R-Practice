library(dplyr)
library(mapview)

data(storms, package = "dplyr")

cyclone_names <- unique(storms$name)

selected_cyclone <- sample(cyclone_names, 1)

selected_cyclone_data <- storms %>%
  filter(name == selected_cyclone)

selected_cyclone_data_sf <- st_as_sf(selected_cyclone_data, coords = c("longitude", "latitude"), crs = 4326)
mapview(selected_cyclone_data_sf, zcol = "wind")
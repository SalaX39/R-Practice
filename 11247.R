library(sf)
library(tmap)
library(rnaturalearth)


africa_admin <- ne_countries(scale = "medium", continent = "Africa", returnclass = "sf")

africa_political <- ne_download(category = "cultural", type = "admin_0_boundary_lines_land", continent = "Africa", returnclass = "sf")

africa_physical <- ne_download(category = "physical", type = "geography_regions_polys", continent = "Africa", returnclass = "sf")

tm_base <- tm_shape(africa_admin) +
  tm_borders() +
  tm_layout(frame = FALSE)

tm_admin <- tm_shape(africa_admin) +
  tm_borders(lwd = 1, col = "gray") +
  tm_layout(frame = FALSE)

tm_political <- tm_shape(africa_political) +
  tm_borders(lwd = 1, col = "blue") +
  tm_layout(frame = FALSE)

tm_physical <- tm_shape(africa_physical) +
  tm_borders(lwd = 1, col = "green") +
  tm_layout(frame = FALSE)

tm_combined <- tm_base + tm_admin + tm_political + tm_physical
tm_combined

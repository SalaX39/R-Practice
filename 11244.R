library (ggplot2)
library(ggrepel)

ggplot (africountries) +
    geom_sf(aes(fill = pop_est)) +
    scale_fill_viridis c() +
    theme_void() +
    geom_text_repel(aes(label=name_long, geometry-geometry),
                    stat="sf_coordinates",
                    point.padding = NA,
                    colour='darkgrey', size=3
                   ）+
    labs(title = "Population by country 2000", fill = "Population Estimate")
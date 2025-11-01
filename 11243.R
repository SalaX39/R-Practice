library(maps)
library(mapview)

data(quack)

coordinates(quakes) <- c("long", "lat")

plot(quakes$long, quakes$lat, pch = 19, col = heat.colors(10)[cut(quakes$mag, breaks = 10)])

quakes_map <- quakes
quakes_map$color <- cut(quakes_map$mag, breaks = 10)

zcol <- colorFactor(topo.colors(10), domain = quakes_map$color)

mapview(quakes_map, zcol = zcol, col.regions = NULL)

library(ggmap)
    library(mapproj)
    map <- get_map(location = 'China', zoom = 4)
    ggmap(map)
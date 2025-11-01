library(XML)
library(ggmap)

Url <-"	https://www.dzdz.ac.cn/CN/rss_lm_133_0253-4967.xml"
Data <- readHTMLTable(Url, stringsAsFactors = FALSE)
D <- Data[c(1,3,4,6)]

China <- c(left = 73, bottom = 17, right = 135, top = 50)

Day_Plot <- function(x){
  D2 <- subset(Date == x)
  ggmap(Map, extent = "device") +
    geom_point(data = D2, aes(x = Lon, y = Lat), color = "red", size = D2$Level, alpha = 0.4) +
    labs(title = as.Date(x, origin = "1970-01-01"))
}



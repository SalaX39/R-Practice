x1 <- 0
y1 <- 0

x2 <- 10
y2 <- 10

delta_x <- x2 - x1
delta_y <- y2 - y1

azimuth_rad <- atan2(delta_y, delta_x)

azimuth_deg <- azimuth_rad * 180 / pi

cat("oryn A & B:", azimuth_deg, "gradus\n")
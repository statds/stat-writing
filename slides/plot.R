draw <- function() {
  par(mar = c(3.3, 3.5, 0.5, 0.5), mgp = c(2, 0.6, 0))
  plot(c(50, 100, 200), c(0.42, 0.29, 0.20),
       type = "b", lwd = 2, pch = 19, col = "#215B83",
       xlab = "Sample size", ylab = "RMSE")
}

pdf("line.pdf", width = 4, height = 2.4)
draw()
invisible(dev.off())

png("line.png", width = 4, height = 2.4, units = "in", res = 300)
draw()
invisible(dev.off())

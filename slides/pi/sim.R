set.seed(5361)

sizes <- c(100, 1000, 10000)
reps <- 100
estimate_pi <- function(n) {
  x <- runif(n)
  y <- runif(n)
  4 * mean(x^2 + y^2 <= 1)
}

estimates <- vapply(sizes, function(n) replicate(reps, estimate_pi(n)),
                    numeric(reps))
errors <- estimates - pi
rmse <- sqrt(colMeans(errors^2))

table_rows <- sprintf(
  "%d & %.9f & %.7f & %.5f & %.4f & %.9f %s",
  sizes, colMeans(estimates), apply(errors, 2, min),
  apply(errors, 2, max), rmse, pi, "\\\\ \\hline"
)
writeLines(table_rows, "results.tex")

draw <- function() {
  par(mfrow = c(1, 2), mar = c(4, 4, 1, 1))
  boxplot(errors, names = sizes, xlab = "n", ylab = "Estimate minus pi")
  abline(h = 0, lty = 2)
  plot(sizes, rmse, type = "b", log = "xy", xlab = "n", ylab = "RMSE")
}

png("errors.png", width = 6, height = 180 / 70, units = "in", res = 300)
draw()
invisible(dev.off())

pdf("errors.pdf", width = 6, height = 180 / 70)
draw()
invisible(dev.off())

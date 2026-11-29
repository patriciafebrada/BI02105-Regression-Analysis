# ==============================================================================
# BI02105: Formative Assessment 12 - Regression Analysis
# ==============================================================================

# ------------------------------------------------------------------------------
# PART I: Black Cherry Trees (trees, n = 31)
# ------------------------------------------------------------------------------
data(trees)
n_trees <- nrow(trees)

# Task 1 & 2: Scatter plot of Volume vs. Girth with OLS line
fit_trees <- lm(Volume ~ Girth, data = trees)
plot(
  trees$Girth, trees$Volume,
  main = "Black Cherry Trees: Girth vs. Timber Volume (n = 31)",
  xlab = "Tree Girth (inches)",
  ylab = "Timber Volume (cubic feet)",
  pch = 19,
  col = "steelblue",
  cex = 1.2
)
grid(col = "gray80")
abline(fit_trees, col = "darkorange", lwd = 2)
legend(
  "topleft",
  legend = c("Observed Trees", "OLS Regression Line"),
  pch = c(19, NA),
  lty = c(NA, 1),
  col = c("steelblue", "darkorange"),
  lwd = c(NA, 2)
)

# Task 3: Pearson correlation via cor(), manual formula, and cor.test()
x <- trees$Girth
y <- trees$Volume
r_builtin <- cor(x, y)

x_bar <- mean(x)
y_bar <- mean(y)
s_x <- sd(x)
s_y <- sd(y)
r_manual <- (1 / (n_trees - 1)) * sum(((x - x_bar) / s_x) * ((y - y_bar) / s_y))

cat("Task 3 - r (cor()):  ", round(r_builtin, 6), "\n")
cat("Task 3 - r (manual):", round(r_manual, 6), "\n")
print(cor.test(x, y))

# Task 4: Invariance under positive linear transformation (in -> cm, ft^3 -> L)
girth_cm <- 2.54 * x
volume_L <- 28.3168 * y
r_metric <- cor(girth_cm, volume_L)

cat("Task 4 - Original r:", round(r_builtin, 6), "\n")
cat("Task 4 - Metric r:  ", round(r_metric, 6), "\n\n")

# Task 5: OLS coefficients, b1 = r * (sy / sx), and centroid pass-through
b0 <- coef(fit_trees)[1]
b1 <- coef(fit_trees)[2]
b1_from_r <- r_builtin * (s_y / s_x)
y_hat_at_xbar <- b0 + b1 * x_bar

cat(sprintf("Task 5 - Equation: Volume_hat = %.4f + %.4f * Girth\n", b0, b1))
cat("Task 5 - b1 (lm):          ", round(b1, 6), "\n")
cat("Task 5 - b1 (r * sy/sx):   ", round(b1_from_r, 6), "\n")
cat("Task 5 - y_bar:            ", round(y_bar, 6), "\n")
cat("Task 5 - y_hat(x_bar):     ", round(y_hat_at_xbar, 6), "\n\n")

# Task 6: R^2 and r^2
r_squared_trees <- summary(fit_trees)$r.squared
cat("Task 6 - R^2:              ", round(r_squared_trees, 6), "\n")
cat("Task 6 - r^2:              ", round(r_builtin^2, 6), "\n\n")

# Task 7: Slope inference, 95% CI for beta_1, and 95% CI vs. PI
print(summary(fit_trees))
print(confint(fit_trees, level = 0.95))

new_trees <- data.frame(Girth = c(10, 14, 18))
print(round(predict(fit_trees, newdata = new_trees, interval = "confidence", level = 0.95), 3))
print(round(predict(fit_trees, newdata = new_trees, interval = "prediction", level = 0.95), 3))

# ------------------------------------------------------------------------------
# PART II: American Women Height & Weight (women, n = 15)
# ------------------------------------------------------------------------------
data(women)

# Task 8: Fit linear model and plot
fit_women <- lm(weight ~ height, data = women)
print(summary(fit_women))

plot(
  women$height, women$weight,
  main = "American Women (Ages 30-39): Height vs. Weight (n = 15)",
  xlab = "Height (inches)",
  ylab = "Weight (lbs)",
  pch = 19,
  col = "steelblue",
  cex = 1.2
)
grid(col = "gray80")
abline(fit_women, col = "darkorange", lwd = 2)
legend(
  "topleft",
  legend = c("Observed Data", "OLS Regression Line"),
  pch = c(19, NA),
  lty = c(NA, 1),
  col = c("steelblue", "darkorange"),
  lwd = c(NA, 2)
)

# Task 9: ANOVA table and sum of squares decomposition
print(anova(fit_women))

y_obs <- women$weight
y_hat <- fitted(fit_women)
res <- residuals(fit_women)
y_mean <- mean(y_obs)

ss_total <- sum((y_obs - y_mean)^2)
ss_reg <- sum((y_hat - y_mean)^2)
ss_error <- sum(res^2)

cat("Task 9 - SS_Total:         ", round(ss_total, 4), "\n")
cat("Task 9 - SS_Reg:           ", round(ss_reg, 4), "\n")
cat("Task 9 - SS_Error:         ", round(ss_error, 4), "\n")
cat("Task 9 - SS_Reg + SS_Error:", round(ss_reg + ss_error, 4), "\n")
cat("Task 9 - R^2 (SS_Reg/SS_Tot):", round(ss_reg / ss_total, 6), "\n\n")

# Task 10: Diagnostic plots
par(mfrow = c(2, 2))
plot(fit_women)
par(mfrow = c(1, 1))

plot(
  fitted(fit_women), residuals(fit_women),
  main = "Residuals vs. Fitted Values (women_model)",
  xlab = "Fitted Values (lbs)",
  ylab = "Residuals (lbs)",
  pch = 19,
  col = "steelblue",
  cex = 1.2
)
grid(col = "gray80")
abline(h = 0, col = "red", lty = 2, lwd = 2)

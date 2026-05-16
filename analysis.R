# Load required libraries
library(dplyr)
library(ggplot2)
library(car)  # For Levene's test
library(multcomp)  # For Tukey's test

# Load the data
# Replace 'marathon_women_berlin.csv' with the correct file path
data <- read.csv("marathon_women_berlin.csv")

# Check the structure of the data
str(data)
summary(data)

# Check for missing values in the dataset
missing_summary <- colSums(is.na(data))
print("Summary of Missing Values:")
print(missing_summary)

# Check the total number of missing values
total_missing <- sum(is.na(data))
print(paste("Total Missing Values:", total_missing))
### Task 1: Descriptive Statistics

# Count observations in each age group
age_counts <- data %>%
  group_by(agegroup) %>%
  summarise(count = n())
print("Counts of Age Groups:")
print(age_counts)

# Summary statistics for finish times (time) by age group
time_summary <- data %>%
  group_by(agegroup) %>%
  summarise(
    mean_time = mean(time, na.rm = TRUE),
    median_time = median(time, na.rm = TRUE),
    sd_time = sd(time, na.rm = TRUE),
    n = n()
  )
print("Summary Statistics for Finish Times by Age Group:")
print(time_summary)

# Visualize the data: Histogram of finish times
ggplot(data, aes(x = time)) +
  geom_histogram(binwidth = 500, fill = "blue", alpha = 0.7, color = "black") +
  labs(title = "Histogram of Finish Times", x = "Time (seconds)", y = "Frequency")

# Boxplot of finish times by age group
ggplot(data, aes(x = factor(agegroup), y = time)) +
  geom_boxplot() +
  labs(title = "Boxplot of Finish Times by Age Group", x = "Age Group", y = "Time (seconds)")

### Task 2: Global Test - ANOVA

# Perform ANOVA
anova_model <- aov(time ~ factor(agegroup), data = data)
anova_summary <- summary(anova_model)
print("ANOVA Results:")
print(anova_summary)

# Check assumptions of ANOVA
# Normality: Q-Q plot of residuals
qqnorm(residuals(anova_model))
qqline(residuals(anova_model), col = "red")


# Homogeneity of variances: Levene's Test
levene_test <- leveneTest(time ~ factor(agegroup), data = data)
print("Levene's Test for Homogeneity of Variance:")
print(levene_test)

### Task 3: Pairwise Comparisons

# Pairwise t-tests with Bonferroni adjustment
pairwise_bonferroni <- pairwise.t.test(data$time, data$agegroup, p.adjust.method = "bonferroni")
print("Pairwise Comparisons with Bonferroni Adjustment:")
print(pairwise_bonferroni)

# Tukey's Honest Significant Difference (HSD)
tukey_result <- TukeyHSD(anova_model)
print("Tukey HSD Results:")
print(tukey_result)

# Visualize Tukey's results
plot(tukey_result)

### Task 4: Comparison of Adjusted and Non-Adjusted Results

# Unadjusted pairwise t-tests
pairwise_unadjusted <- pairwise.t.test(data$time, data$agegroup, p.adjust.method = "none")
print("Unadjusted Pairwise Comparisons:")
print(pairwise_unadjusted)

# Summary: Compare adjusted and unadjusted results
print("Comparison of Adjusted and Unadjusted Results:")
comparison <- data.frame(
  Pairwise_Comparison = rownames(pairwise_bonferroni$p.value),
  Unadjusted_p = pairwise_unadjusted$p.value,
  Bonferroni_p = pairwise_bonferroni$p.value,
  Significant_Bonferroni = pairwise_bonferroni$p.value < 0.05,
  Tukey_p = tukey_result$`factor(agegroup)`[, "p adj"],
  Significant_Tukey = tukey_result$`factor(agegroup)`[, "p adj"] < 0.05
)
print(comparison)

### Save Outputs

# Save descriptive statistics to CSV
write.csv(age_counts, "age_counts.csv")
write.csv(time_summary, "time_summary.csv")
write.csv(comparison, "comparison_results.csv")


# Load required libraries
library(car)  # For Levene's Test
library(ggplot2)  # For visualizations

# Assumption Check: Homogeneity of Variances (Levene's Test)
levene_test <- leveneTest(time ~ factor(agegroup), data = data)
print("Levene's Test for Homogeneity of Variances:")
print(levene_test)

# Assumption Check: Normality of Residuals (Q-Q Plot)
anova_model <- aov(time ~ factor(agegroup), data = data)
qqnorm(residuals(anova_model))
qqline(residuals(anova_model), col = "red")

# One-Way ANOVA
anova_results <- summary(anova_model)
print("ANOVA Results:")
print(anova_results)






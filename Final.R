# Brasileirao 2024 - Home Field Advantage

library(tidyverse)

matches <- read_csv(
  "Partidas_Realizadas.csv",
  na = c("", "NA", "X"),
  col_types = cols(Hora = col_character())
)

head(matches)
str(matches)
summary(matches)

matches <- matches %>%
  rename(
    home_team = Mandante,
    away_team = Visitante,
    home_goals = Placar_Mandante,
    away_goals = Placar_Visitante
  ) %>%
  filter(!is.na(home_goals), !is.na(away_goals)) %>%
  mutate(goal_difference = home_goals - away_goals)

head(matches)
summary(matches)

descriptive_stats <- matches %>%
  summarise(
    total_matches = n(),
    total_home_goals = sum(home_goals),
    total_away_goals = sum(away_goals),
    mean_home_goals = mean(home_goals),
    mean_away_goals = mean(away_goals),
    median_home_goals = median(home_goals),
    median_away_goals = median(away_goals),
    sd_home_goals = sd(home_goals),
    sd_away_goals = sd(away_goals),
    mean_goal_difference = mean(goal_difference)
  )

matches <- matches %>%
  mutate(outcome = case_when(
    goal_difference > 0 ~ "Home Win",
    goal_difference < 0 ~ "Away Win",
    goal_difference == 0 ~ "Draw"
  ))

# Calculate outcome frequencies and percentages
outcome_stats <- matches %>%
  group_by(outcome) %>%
  summarise(count = n()) %>%
  mutate(percentage = round(count / sum(count) * 100, 2))

print(outcome_stats)

ggplot(outcome_stats, aes(x = outcome, y = percentage,
                         fill = outcome)) +
  geom_col() +
  geom_text(aes(label = paste0(percentage, "%")),
            vjust = -0.5) +
  labs(
    title = "Match Outcomes in the 2024 Brasileirao",
    x = "Match Outcome",
    y = "Percentage of Matches"
  ) +
  ylim(0, 100) +
  theme_minimal() +
  theme(legend.position = "none")


print(descriptive_stats, width = Inf)

goals_long <- matches %>%
  select(home_goals, away_goals) %>%
  pivot_longer(
    cols = everything(),
    names_to = "location",
    values_to = "goals"
  ) %>%
  mutate(location = recode(location,
    home_goals = "Home",
    away_goals = "Away"
  ))

  ggplot(goals_long, aes(x = goals, fill = location)) +
  geom_histogram(binwidth = 1, boundary = -0.5,
                 position = "dodge", color = "black") +
  labs(
    title = "Home vs. Away Goal Distribution",
    x = "Goals Scored",
    y = "Frequency",
    fill = "Location"
  ) +
  theme_minimal()

  ggplot(goals_long, aes(x = location, y = goals,
                       fill = location)) +
  geom_boxplot() +
  labs(
    title = "Home vs. Away Goals per Match",
    x = "Location",
    y = "Goals Scored"
  ) +
  theme_minimal() +
  theme(legend.position = "none")

  paired_test <- t.test(
  matches$home_goals,
  matches$away_goals,
  paired = TRUE,
  alternative = "greater",
  conf.level = 0.95
)

print(paired_test)

confidence_interval <- t.test(
  matches$goal_difference,
  conf.level = 0.95
)

print(confidence_interval$conf.int)

if (paired_test$p.value < 0.05) {
  print("Reject the null hypothesis.")
  print("Home teams score significantly more goals.")
} else {
  print("Fail to reject the null hypothesis.")
  print("Insufficient evidence of a home scoring advantage.")
}

ggplot(matches, aes(x = goal_difference)) +
  geom_histogram(
    binwidth = 1,
    boundary = -0.5,
    fill = "steelblue",
    color = "black"
  ) +
  geom_vline(
    xintercept = 0,
    color = "red",
    linetype = "dashed"
  ) +
  geom_vline(
    xintercept = mean(matches$goal_difference),
    color = "darkgreen",
    linewidth = 1
  ) +
  labs(
    title = "Distribution of Goal Differences",
    subtitle = "Home Goals Minus Away Goals",
    x = "Goal Difference",
    y = "Number of Matches"
  ) +
  theme_minimal()

  cat("\nBrasileirao 2024 - Home Field Advantage\n")
cat("--------------------------------------\n")

cat("Total matches:", nrow(matches), "\n")

cat("Average home goals:",
    round(mean(matches$home_goals), 3), "\n")

cat("Average away goals:",
    round(mean(matches$away_goals), 3), "\n")

cat("Average goal difference:",
    round(mean(matches$goal_difference), 3), "\n")

# Match outcome summary
print(outcome_stats)

# Hypothesis test results
cat("T-statistic:", round(paired_test$statistic, 4), "\n")
cat("Degrees of freedom:", paired_test$parameter, "\n")
cat("P-value:", format.pval(paired_test$p.value), "\n")

cat("95% confidence interval:",
    round(confidence_interval$conf.int, 4), "\n")

# Final conclusion
if (paired_test$p.value < 0.05) {
  cat("Conclusion: There is statistically significant",
      "evidence that home teams score more goals",
      "than away teams.\n")
} else {
  cat("Conclusion: There is insufficient evidence",
      "that home teams score more goals",
      "than away teams.\n")
}

# Limitations
cat("\nLimitations:\n")
cat("- The dataset may not include the entire season.\n")
cat("- Team strength and injuries are not controlled.\n")
cat("- Repeated appearances by teams may affect independence.\n")
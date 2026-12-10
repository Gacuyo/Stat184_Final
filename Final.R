# Brasileirao 2024 - Home Field Advantage

library(tidyverse)

matches <- read_csv("Partidas_Realizadas.csv")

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

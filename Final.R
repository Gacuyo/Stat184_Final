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


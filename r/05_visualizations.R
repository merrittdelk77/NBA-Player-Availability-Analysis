# Merritt Delk | SOARS research, 2026
# Run from repository root; see r/README.md.
b2b_counts <- table(
  NBA$BACK_TO_BACK[NBA$BACK_TO_BACK != ""]
)

b2b_labels <- paste0(
  names(b2b_counts),
  "\n",
  round(prop.table(b2b_counts) * 100, 1),
  "%"
)

pie(
  b2b_counts,
  labels = b2b_labels,
  main = "Distribution of Back-to-Back Games",
  col = c("tomato", "skyblue")
)
boxplot(
  PREV_GAME_MIN ~ AVAILABILITY,
  data = availability_clean,
  main = "Previous Game Minutes by Availability",
  xlab = "Availability",
  ylab = "Previous Game Minutes",
  col = c("tomato", "skyblue")
)
prev_min_data <- aggregate(
  PREV_GAME_MIN ~ AVAILABILITY,
  data = availability_clean,
  mean,
  na.rm = TRUE
)

barplot(
  prev_min_data$PREV_GAME_MIN,
  names.arg = c("Became Unavailable", "Remained Available"),
  main = "Previous Game Minutes by Availability",
  ylab = "Average Previous Game Minutes",
  col = c("tomato", "skyblue"),
  ylim = c(0, 40)
)

text(
  x = c(0.7, 1.9),
  y = prev_min_data$PREV_GAME_MIN + 1,
  labels = round(prev_min_data$PREV_GAME_MIN, 2)
)
rolling_data <- aggregate(
  ROLLING_5_MIN ~ AVAILABILITY,
  data = availability_clean,
  mean,
  na.rm = TRUE
)

barplot(
  rolling_data$ROLLING_5_MIN,
  names.arg = c("Became\nUnavailable", "Remained\nAvailable"),
  main = "Average Rolling 5-Game Minutes",
  ylab = "Minutes",
  col = c("tomato", "skyblue"),
  ylim = c(0, 40)
)

text(
  x = c(0.7, 1.9),
  y = rolling_data$ROLLING_5_MIN + 1,
  labels = round(rolling_data$ROLLING_5_MIN, 2)
)
rest_data <- aggregate(
  REST_DAYS_SINCE_PLAYED ~ AVAILABILITY,
  data = availability_clean,
  mean,
  na.rm = TRUE
)

barplot(
  rest_data$REST_DAYS_SINCE_PLAYED,
  names.arg = c("Became\nUnavailable", "Remained\nAvailable"),
  main = "Average Rest Days Since Last Played",
  ylab = "Days",
  col = c("tomato", "skyblue"),
  ylim = c(0, 4)
)

text(
  x = c(0.7, 1.9),
  y = rest_data$REST_DAYS_SINCE_PLAYED + 0.15,
  labels = round(rest_data$REST_DAYS_SINCE_PLAYED, 2)
library(ggplot2)

ggplot(NBA, aes(x = ROLLING_5_MIN, y = MIN)) +
  geom_point(alpha = 0.4, color = "gray40") +
  geom_smooth(method = "lm", color = "red", linewidth = 1.2, se = FALSE) +
  labs(
    title = "Current Minutes vs. Rolling 5-Game Average Minutes",
    x = "Rolling 5-Game Average Minutes",
    y = "Current Game Minutes"
  ) +
  theme_minimal()

library(ggplot2)
library(dplyr)
library(tidyr)

availability_model

top20_coef <- summary(availability_model)$coefficients

top20_plot_data <- data.frame(
  Predictor = rownames(top20_coef),
  Estimate = top20_coef[, "Estimate"],
  SE = top20_coef[, "Std. Error"],
  P_Value = top20_coef[, "Pr(>|z|)"]
)

top20_plot_data <- top20_plot_data %>%
  filter(Predictor != "(Intercept)") %>%
  mutate(
    Odds_Ratio = exp(Estimate),
    CI_Lower = exp(Estimate - 1.96 * SE),
    CI_Upper = exp(Estimate + 1.96 * SE),
    Predictor = recode(
      Predictor,
      "PREV_GAME_MIN" = "Previous Game Minutes",
      "ROLLING_5_MIN" = "Rolling 5-Game Minutes",
      "REST_DAYS_SINCE_PLAYED" = "Rest Days Since Played",
      "TEAM_BACK_TO_BACKTrue" = "Team Back-to-Back"
    ),
    Significant = ifelse(P_Value < 0.05, "Significant", "Not Significant")
  )

top20_or_plot <- ggplot(
  top20_plot_data,
  aes(
    x = Odds_Ratio,
    y = reorder(Predictor, Odds_Ratio)
  )
) +
  geom_vline(
    xintercept = 1,
    linetype = "dashed",
    color = "gray50"
  ) +
  geom_errorbarh(
    aes(
      xmin = CI_Lower,
      xmax = CI_Upper
    ),
    height = 0.18,
    linewidth = 0.8
  ) +
  geom_point(
    aes(shape = Significant),
    size = 4
  ) +
  scale_shape_manual(
    values = c(
      "Significant" = 16,
      "Not Significant" = 1
    )
  ) +
  labs(
    title = "Top-20 Availability Model",
    subtitle = "Odds ratios with 95% confidence intervals",
    x = "Odds Ratio",
    y = NULL,
    shape = NULL
  ) +
  theme_minimal(base_size = 13) +
  theme(
    legend.position = "bottom",
    plot.title = element_text(face = "bold")
  )

top20_or_plot
non_top20_means <- data.frame(
  Variable = c("Previous Game Minutes", "Rolling 5-Game Minutes", "Rest Days Since Played"),
  Available = sapply(non_top20_availability_clean[non_top20_availability_clean$AVAILABILITY == "True", c("PREV_GAME_MIN", "ROLLING_5_MIN", "REST_DAYS_SINCE_PLAYED")], mean, na.rm = TRUE),
  First_Missed = sapply(non_top20_availability_clean[non_top20_availability_clean$AVAILABILITY == "False", c("PREV_GAME_MIN", "ROLLING_5_MIN", "REST_DAYS_SINCE_PLAYED")], mean, na.rm = TRUE)
)
non_top20_minutes <- non_top20_means %>%
  filter(
    Variable %in% c(
      "Previous Game Minutes",
      "Rolling 5-Game Minutes"
    )
  ) %>%
  pivot_longer(
    cols = c(Available, First_Missed),
    names_to = "Availability_Group",
    values_to = "Mean"
  ) %>%
  mutate(
    Availability_Group = recode(
      Availability_Group,
      "Available" = "Available",
      "First_Missed" = "First Missed"
    )
  )

non_top20_minutes_plot <- ggplot(
  non_top20_minutes,
  aes(
    x = Variable,
    y = Mean,
    fill = Availability_Group
  )
) +
  geom_col(
    position = position_dodge(width = 0.75),
    width = 0.65
  ) +
  geom_text(
    aes(label = round(Mean, 2)),
    position = position_dodge(width = 0.75),
    vjust = -0.4,
    size = 4
  ) +
  labs(
    title = "Non-Top-20 Workload Before Availability Outcomes",
    x = NULL,
    y = "Mean Minutes",
    fill = NULL
  ) +
  ylim(0, 34) +
  theme_minimal(base_size = 13) +
  theme(
    legend.position = "bottom",
    plot.title = element_text(face = "bold"),
    axis.text.x = element_text(size = 11)
  )

non_top20_minutes_plot

non_top20_rest <- non_top20_means %>%
  filter(Variable == "Rest Days Since Played") %>%
  pivot_longer(
    cols = c(Available, First_Missed),
    names_to = "Availability_Group",
    values_to = "Mean"
  ) %>%
  mutate(
    Availability_Group = recode(
      Availability_Group,
      "Available" = "Available",
      "First_Missed" = "First Missed"
    )
  )
non_top20_rest_plot <- ggplot(
  non_top20_rest,
  aes(
    x = Availability_Group,
    y = Mean,
    fill = Availability_Group
  )
) +
  geom_col(width = 0.6) +
  geom_text(
    aes(label = round(Mean, 2)),
    vjust = -0.5,
    size = 4.5
  ) +
  labs(
    title = "Rest Days Before Availability Outcomes",
    x = NULL,
    y = "Mean Rest Days"
  ) +
  ylim(0, 3) +
  theme_minimal(base_size = 13) +
  theme(
    legend.position = "none",
    plot.title = element_text(face = "bold")
  )

non_top20_rest_plot

non_top20_coef <- summary(
  non_top20_availability_model
)$coefficients

non_top20_plot_data <- data.frame(
  Predictor = rownames(non_top20_coef),
  Estimate = non_top20_coef[, "Estimate"],
  SE = non_top20_coef[, "Std. Error"],
  P_Value = non_top20_coef[, "Pr(>|z|)"]
)

non_top20_plot_data <- non_top20_plot_data %>%
  filter(Predictor != "(Intercept)") %>%
  mutate(
    Odds_Ratio = exp(Estimate),
    CI_Lower = exp(Estimate - 1.96 * SE),
    CI_Upper = exp(Estimate + 1.96 * SE),
    Predictor = recode(
      Predictor,
      "PREV_GAME_MIN" = "Previous Game Minutes",
      "ROLLING_5_MIN" = "Rolling 5-Game Minutes",
      "REST_DAYS_SINCE_PLAYED" = "Rest Days Since Played",
      "TEAM_BACK_TO_BACKTrue" = "Team Back-to-Back"
    ),
    Significant = case_when(
      P_Value < 0.05 ~ "Significant",
      P_Value < 0.10 ~ "Marginal",
      TRUE ~ "Not Significant"
    )
  )
non_top20_or_plot <- ggplot(
  non_top20_plot_data,
  aes(
    x = Odds_Ratio,
    y = reorder(Predictor, Odds_Ratio)
  )
) +
  geom_vline(
    xintercept = 1,
    linetype = "dashed",
    color = "gray50"
  ) +
  geom_errorbarh(
    aes(
      xmin = CI_Lower,
      xmax = CI_Upper
    ),
    height = 0.18,
    linewidth = 0.8
  ) +
  geom_point(
    aes(shape = Significant),
    size = 4
  ) +
  scale_shape_manual(
    values = c(
      "Significant" = 16,
      "Marginal" = 17,
      "Not Significant" = 1
    )
  ) +
  labs(
    title = "Non-Top-20 Availability Model",
    subtitle = "Odds ratios with 95% confidence intervals",
    x = "Odds Ratio",
    y = NULL,
    shape = NULL
  ) +
  theme_minimal(base_size = 13) +
  theme(
    legend.position = "bottom",
    plot.title = element_text(face = "bold")
  )

non_top20_or_plot

top20_comparison <- top20_plot_data %>%
  select(
    Predictor,
    Odds_Ratio,
    CI_Lower,
    CI_Upper,
    P_Value
  ) %>%
  mutate(Group = "Top-20")

non_top20_comparison <- non_top20_plot_data %>%
  select(
    Predictor,
    Odds_Ratio,
    CI_Lower,
    CI_Upper,
    P_Value
  ) %>%
  mutate(Group = "Non-Top-20")

comparison_plot_data <- bind_rows(
  top20_comparison,
  non_top20_comparison
)

comparison_or_plot <- ggplot(
  comparison_plot_data,
  aes(
    x = Odds_Ratio,
    y = Predictor,
    shape = Group
  )
) +
  geom_vline(
    xintercept = 1,
    linetype = "dashed",
    color = "gray50"
  ) +
  geom_errorbarh(
    aes(
      xmin = CI_Lower,
      xmax = CI_Upper
    ),
    position = position_dodge(width = 0.5),
    height = 0.15,
    linewidth = 0.7
  ) +
  geom_point(
    position = position_dodge(width = 0.5),
    size = 4
  ) +
  labs(
    title = "Comparison of Availability Models",
    subtitle = "Top-20 and Non-Top-20 odds ratios",
    x = "Odds Ratio",
    y = NULL,
    shape = "Player Group"
  ) +
  theme_minimal(base_size = 13) +
  theme(
    legend.position = "bottom",
    plot.title = element_text(face = "bold")
  )

comparison_or_plot

# Merritt Delk | SOARS research, 2026
# Run from repository root; see r/README.md.
availability_clean$AVAILABILITY <-
  factor(
    availability_clean$AVAILABILITY,
    levels = c("True", "False")
  )
availability_model <- glm(
  AVAILABILITY ~
    PREV_GAME_MIN +
    ROLLING_5_MIN +
    REST_DAYS_SINCE_PLAYED +
    TEAM_BACK_TO_BACK,
  data = availability_clean,
  family = binomial
)

summary(availability_model)
exp(coef(availability_model))

non_top20_availability_clean <- read.csv(file.path(data_dir, "non_top20_availability_clean.csv"))
# Check the Non-Top-20 dataset
names(non_top20_availability_clean)
str(non_top20_availability_clean)
summary(non_top20_availability_clean)

# Make AVAILABILITY a factor
# With levels True, False, the model predicts the second level: False
non_top20_availability_clean$AVAILABILITY <-
  factor(
    non_top20_availability_clean$AVAILABILITY,
    levels = c("True", "False")
  )

# Make sure TEAM_BACK_TO_BACK is a factor
non_top20_availability_clean$TEAM_BACK_TO_BACK <-
  factor(non_top20_availability_clean$TEAM_BACK_TO_BACK)

table(non_top20_availability_clean$AVAILABILITY)
table(non_top20_availability_clean$TEAM_BACK_TO_BACK)

aggregate(
  cbind(
    PREV_GAME_MIN,
    ROLLING_5_MIN,
    REST_DAYS_SINCE_PLAYED
  ) ~ AVAILABILITY,
  data = non_top20_availability_clean,
  FUN = mean,
  na.rm = TRUE
)
non_top20_prev_min_test <- t.test(
  PREV_GAME_MIN ~ AVAILABILITY,
  data = non_top20_availability_clean
)

non_top20_prev_min_test

non_top20_rolling_test <- t.test(
  ROLLING_5_MIN ~ AVAILABILITY,
  data = non_top20_availability_clean
)

non_top20_rolling_test

non_top20_rest_test <- t.test(
  REST_DAYS_SINCE_PLAYED ~ AVAILABILITY,
  data = non_top20_availability_clean
)

non_top20_rest_test

non_top20_availability_model <- glm(
  AVAILABILITY ~
    PREV_GAME_MIN +
    ROLLING_5_MIN +
    REST_DAYS_SINCE_PLAYED +
    TEAM_BACK_TO_BACK,
  data = non_top20_availability_clean,
  family = binomial
)

summary(non_top20_availability_model)

exp(coef(non_top20_availability_model))

non_top20_results <- data.frame(
  Predictor = names(coef(non_top20_availability_model)),
  Coefficient = coef(non_top20_availability_model),
  Odds_Ratio = exp(coef(non_top20_availability_model)),
  P_Value = summary(non_top20_availability_model)$coefficients[, 4]
)

non_top20_results
rolling_model <- lm(
  MIN ~ ROLLING_5_MIN,
  data = NBA
)

summary(rolling_model)

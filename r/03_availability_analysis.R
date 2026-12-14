# Merritt Delk | SOARS research, 2026
# Run from repository root; see r/README.md.
availability <- read.csv(file.path(data_dir, "availability_restructured.csv"))
availability$AVAILABILITY <- as.character(availability$AVAILABILITY)
aggregate(
  PREV_GAME_MIN ~ AVAILABILITY,
  data = availability,
  mean,
  na.rm = TRUE
)
aggregate(
  ROLLING_5_MIN ~ AVAILABILITY,
  data = availability,
  mean,
  na.rm = TRUE
)
aggregate(
  REST_DAYS_SINCE_PLAYED ~ AVAILABILITY,
  data = availability,
  mean,
  na.rm = TRUE
)

summary(
  availability$REST_DAYS_SINCE_PLAYED[
    availability$AVAILABILITY == "False"
  ]
)
quantile(
  availability$REST_DAYS_SINCE_PLAYED[
    availability$AVAILABILITY == "False"
  ],
  probs = c(0.25, 0.5, 0.75, 0.90, 0.95, 0.99),
  na.rm = TRUE
)
table(
  cut(
    availability$REST_DAYS_SINCE_PLAYED,
    breaks = c(0, 2, 5, 10, 20, 40, Inf)
  ),
  availability$AVAILABILITY
)
availability <- availability[order(
  availability$PLAYER_NAME,
  availability$GAME_DATE
), ]
availability$PREV_AVAILABILITY <-
  ave(
    availability$AVAILABILITY,
    availability$PLAYER_NAME,
    FUN = function(x)
      c(NA, head(x, -1))
  )
availability$FIRST_MISSED_GAME <-
  availability$AVAILABILITY == "False" &
  (
    availability$PREV_AVAILABILITY == "True" |
      is.na(availability$PREV_AVAILABILITY)
  )
table(availability$FIRST_MISSED_GAME)

availability_clean <-
  availability[
    availability$AVAILABILITY == "True" |
      availability$FIRST_MISSED_GAME,
  ]
table(availability_clean$AVAILABILITY)

aggregate(
  PREV_GAME_MIN ~ AVAILABILITY,
  data = availability_clean,
  mean,
  na.rm = TRUE
)
aggregate(
  ROLLING_5_MIN ~ AVAILABILITY,
  data = availability_clean,
  mean,
  na.rm = TRUE
)
aggregate(
  REST_DAYS_SINCE_PLAYED ~ AVAILABILITY,
  data = availability_clean,
  mean,
  na.rm = TRUE
)
t.test(
  PREV_GAME_MIN ~ AVAILABILITY,
  data = availability_clean
)
t.test(
  ROLLING_5_MIN ~ AVAILABILITY,
  data = availability_clean
)
t.test(
  REST_DAYS_SINCE_PLAYED ~ AVAILABILITY,
  data = availability_clean
)

# Merritt Delk | SOARS research, 2026
# Run from repository root; see r/README.md.
data_dir <- Sys.getenv("NBA_DATA_DIR", unset = "data")
NBA <- read.csv(file.path(data_dir, "NBA_Workload_Availability_Master_Dataset_06_05_26.csv"))
NBA$AVAILABILITY <- as.character(NBA$AVAILABILITY)
NBA$BACK_TO_BACK <- as.character(NBA$BACK_TO_BACK)
library(ggplot2)
#Initial Data Checks
names(NBA)
head(NBA)
dim(NBA)
str(NBA)

#Back-to-Back Performance Analysis
table(NBA$AVAILABILITY)
table(NBA$BACK_TO_BACK)
1316 / 1638
322 / 1638
aggregate(
  MIN ~ BACK_TO_BACK,
  data = NBA,
  mean,
  na.rm = TRUE
)
table(
  NBA$BACK_TO_BACK,
  NBA$AVAILABILITY
)
t.test(
  MIN ~ BACK_TO_BACK,
  data = NBA
)
# Original availability t-test omitted: unavailable rows lack prior minutes.
#Compating points, rebounds, and assists to back to back games
aggregate(PTS ~ BACK_TO_BACK, data = NBA, mean, na.rm = TRUE)
aggregate(REB ~ BACK_TO_BACK, data = NBA, mean, na.rm = TRUE)
aggregate(AST ~ BACK_TO_BACK, data = NBA, mean, na.rm = TRUE)
#Comparing minutes and rest days
aggregate(MIN ~ REST_DAYS, data = NBA, mean, na.rm = TRUE)

summary(NBA$REST_DAYS)

table(NBA$REST_DAYS)

NBA$REST_GROUP <- ifelse(
  NBA$REST_DAYS <= 1,
  "Short Rest",
  "Long Rest"
)
aggregate(
  MIN ~ REST_GROUP,
  data = NBA,
  mean,
  na.rm = TRUE
)
t.test(
  MIN ~ REST_GROUP,
  data = NBA
)
#Comparing rolling average 5 game minutes to minuttes
summary(NBA$ROLLING_5_MIN)
aggregate(
  MIN ~ ROLLING_5_MIN,
  data = NBA,
  mean,
  na.rm = TRUE
)
cor(
  NBA$MIN,
  NBA$ROLLING_5_MIN,
  use = "complete.obs"
)
NBA$WORKLOAD_GROUP <- ifelse(
  NBA$ROLLING_5_MIN >= median(NBA$ROLLING_5_MIN, na.rm = TRUE),
  "High",
  "Low"
)
aggregate(
  MIN ~ WORKLOAD_GROUP,
  data = NBA,
  mean,
  na.rm = TRUE
)
t.test(
  MIN ~ WORKLOAD_GROUP,
  data = NBA
)
#Making graphs for each

b2b_data <- aggregate(
  MIN ~ BACK_TO_BACK,
  data = NBA,
  mean,
  na.rm = TRUE
)

ggplot(b2b_data,
       aes(x = BACK_TO_BACK, y = MIN)) +
  geom_col() +
  labs(
    title = "Average Minutes by Back-to-Back Status",
    x = "Back-to-Back",
    y = "Average Minutes"
  )

workload_data <- aggregate(
  MIN ~ WORKLOAD_GROUP,
  data = NBA,
  mean,
  na.rm = TRUE
)
ggplot(workload_data,
       aes(x = WORKLOAD_GROUP,
           y = MIN)) +
  geom_col() +
  labs(
    title = "Average Minutes by Workload Group",
    x = "Workload Group",
    y = "Average Minutes"
  )
rest_data <- aggregate(
  MIN ~ REST_GROUP,
  data = NBA,
  mean,
  na.rm = TRUE
)

ggplot(rest_data,
       aes(x = REST_GROUP, y = MIN)) +
  geom_col() +
  labs(
    title = "Average Minutes by Rest Group",
    x = "Rest Group",
    y = "Average Minutes"
  )
sum(is.na(NBA$PREV_GAME_MIN))
sum(is.na(NBA$ROLLING_5_MIN))
sum(is.na(NBA$REST_DAYS))
table(
  NBA$AVAILABILITY,
  is.na(NBA$PREV_GAME_MIN)
)
table(
  NBA$AVAILABILITY,
  is.na(NBA$REST_DAYS)
)
table(
  NBA$AVAILABILITY,
  is.na(NBA$ROLLING_5_MIN)
)
ggplot(
  NBA,
  aes(x = ROLLING_5_MIN,
      y = MIN)
) +
  geom_point(alpha = 0.5) +
  labs(
    title = "Current Minutes vs Rolling 5-Game Average Minutes",
    x = "Rolling 5-Game Average Minutes",
    y = "Current Game Minutes"
  )
aggregate(
  MIN ~ PLAYER_NAME,
  data = NBA,
  mean,
  na.rm = TRUE
)
player_avg <- aggregate(
  MIN ~ PLAYER_NAME,
  data = NBA,
  mean,
  na.rm = TRUE
)
#Average minutes of each player
player_avg[order(-player_avg$MIN), ]
#Quantifying availability
table(NBA$AVAILABILITY)
#calculating availability percentage across the 20 players
prop.table(table(NBA$AVAILABILITY))

class(NBA$AVAILABILITY)

unique(NBA$AVAILABILITY)

NBA$AVAILABLE_NUM <- ifelse(
  NBA$AVAILABILITY == "True",
  1,
  0
)
availability_rate <- aggregate(
  AVAILABLE_NUM ~ PLAYER_NAME,
  data = NBA,
  mean,
  na.rm = TRUE
)
availability_rate[order(-availability_rate$AVAILABLE_NUM), ]

player_minutes <- aggregate(
  MIN ~ PLAYER_NAME,
  data = NBA,
  mean,
  na.rm = TRUE
)
player_minutes[order(-player_minutes$MIN), ]

cor_data <- NBA[, c(
  "MIN",
  "PREV_GAME_MIN",
  "ROLLING_5_MIN",
  "REST_DAYS"
)]

cor(cor_data, use = "complete.obs")

table( NBA$BACK_TO_BACK,
   NBA$AVAILABILITY
   )
t.test(PTS ~ BACK_TO_BACK, data = NBA)
t.test(REB ~ BACK_TO_BACK, data = NBA)
t.test(AST ~ BACK_TO_BACK, data = NBA)

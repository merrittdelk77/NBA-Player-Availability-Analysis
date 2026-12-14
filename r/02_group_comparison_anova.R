# Merritt Delk | SOARS research, 2026
# Run from repository root; see r/README.md.
non_top20 <- read.csv(file.path(data_dir, "non_top20_analysis.csv"))
non_top20$BACK_TO_BACK <- as.character(non_top20$BACK_TO_BACK)
names(non_top20)
names(NBA)
NBA_ANOVA <- NBA[, c(
  "PLAYER_NAME",
  "MIN",
  "PTS",
  "REB",
  "AST",
  "REST_DAYS",
  "BACK_TO_BACK",
  "PREV_GAME_MIN",
  "ROLLING_5_MIN"
)]
NBA_ANOVA$PLAYER_GROUP <- "Top-20"
NBA_ANOVA <- NBA_ANOVA[, c(
  "PLAYER_NAME",
  "PLAYER_GROUP",
  "MIN",
  "PTS",
  "REB",
  "AST",
  "REST_DAYS",
  "BACK_TO_BACK",
  "PREV_GAME_MIN",
  "ROLLING_5_MIN"
)]
non_top20_ANOVA <- non_top20[, c(
  "PLAYER_NAME",
  "PLAYER_GROUP",
  "MIN",
  "PTS",
  "REB",
  "AST",
  "REST_DAYS",
  "BACK_TO_BACK",
  "PREV_GAME_MIN",
  "ROLLING_5_MIN"
)]
names(NBA_ANOVA)

names(non_top20_ANOVA)
combined <- rbind(
  NBA_ANOVA,
  non_top20_ANOVA
)
dim(combined)

table(combined$PLAYER_GROUP)
combined_valid <- combined[
  combined$BACK_TO_BACK != "",
]
dim(combined_valid)
combined_valid$ANALYSIS_GROUP <- ifelse(
  combined_valid$PLAYER_GROUP == "Top-20" &
    combined_valid$BACK_TO_BACK == "True",
  "Top20_B2B",
  
  ifelse(
    combined_valid$PLAYER_GROUP == "Top-20" &
      combined_valid$BACK_TO_BACK == "False",
    "Top20_NonB2B",
    
    ifelse(
      combined_valid$PLAYER_GROUP == "Non-Top-20" &
        combined_valid$BACK_TO_BACK == "True",
      "NonTop20_B2B",
      
      "NonTop20_NonB2B"
    )
  )
)
table(combined_valid$ANALYSIS_GROUP)
anova_min <- aov(
  MIN ~ ANALYSIS_GROUP,
  data = combined_valid
)
summary(anova_min)

anova_min_data <- aggregate(
  MIN ~ ANALYSIS_GROUP,
  data = combined_valid,
  mean
)
ggplot(
  anova_min_data,
  aes(x = ANALYSIS_GROUP, y = MIN)
) +
  geom_col() +
  labs(
    title = "Average Minutes by Player Group and Back-to-Back Status",
    x = "Group",
    y = "Average Minutes"
  )
# ANOVA
anova_pts <- aov(
  PTS ~ ANALYSIS_GROUP,
  data = combined_valid
)

summary(anova_pts)

# Group averages
aggregate(
  PTS ~ ANALYSIS_GROUP,
  data = combined_valid,
  mean
)

# Graph
pts_data <- aggregate(
  PTS ~ ANALYSIS_GROUP,
  data = combined_valid,
  mean
)

ggplot(
  pts_data,
  aes(x = ANALYSIS_GROUP, y = PTS)
) +
  geom_col() +
  labs(
    title = "Average Points by Group",
    x = "Group",
    y = "Points"
  )
# ANOVA
anova_reb <- aov(
  REB ~ ANALYSIS_GROUP,
  data = combined_valid
)

summary(anova_reb)

# Group averages
aggregate(
  REB ~ ANALYSIS_GROUP,
  data = combined_valid,
  mean
)

# Graph
reb_data <- aggregate(
  REB ~ ANALYSIS_GROUP,
  data = combined_valid,
  mean
)

ggplot(
  reb_data,
  aes(x = ANALYSIS_GROUP, y = REB)
) +
  geom_col() +
  labs(
    title = "Average Rebounds by Group",
    x = "Group",
    y = "Rebounds"
  )
# ANOVA
anova_ast <- aov(
  AST ~ ANALYSIS_GROUP,
  data = combined_valid
)

summary(anova_ast)

# Group averages
aggregate(
  AST ~ ANALYSIS_GROUP,
  data = combined_valid,
  mean
)

# Graph
ast_data <- aggregate(
  AST ~ ANALYSIS_GROUP,
  data = combined_valid,
  mean
)

ggplot(
  ast_data,
  aes(x = ANALYSIS_GROUP, y = AST)
) +
  geom_col() +
  labs(
    title = "Average Assists by Group",
    x = "Group",
    y = "Assists"
  )
TukeyHSD(anova_min)

TukeyHSD(anova_pts)

TukeyHSD(anova_reb)

TukeyHSD(anova_ast)

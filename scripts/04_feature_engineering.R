students$average_score <- rowMeans(
  students[, c("math", "reading", "writing")]
)

summary(students$average_score)

students$performance_level <- cut(
  students$average_score,
  breaks = c(0, 60, 75, 100),
  labels = c("Low", "Medium", "High")
)
students$performance_level <- as.factor(students$performance_level)
table(students$performance_level)

head(students[, c("math", "reading", "writing", "average_score", "performance_level")])
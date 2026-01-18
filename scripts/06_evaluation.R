predicted_levels <- predict(model, students)
conf_matrix <- table(
  Predicted = predicted_levels,
  Actual = students$performance_level
)
conf_matrix


accuracy <- sum(diag(conf_matrix)) / sum(conf_matrix)
accuracy

prop.table(conf_matrix, 2)
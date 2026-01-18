table(students$performance_level)
library(nnet)

model <- multinom(
  performance_level ~ gender + parent_education +
    lunch + test_prep + math + reading + writing,
  data = students
)

summary(model)
head(students)
colnames(students) <- c(
  "gender",
  "ethnicity",
  "parent_education",
  "lunch",
  "test_prep",
  "math",
  "reading",
  "writing"
)
str(students)
colSums(is.na(students))
students <- na.omit(students)
students$gender <- as.factor(students$gender)
students$ethnicity <- as.factor(students$ethnicity)
students$parent_education <- as.factor(students$parent_education)
students$lunch <- as.factor(students$lunch)
students$test_prep <- as.factor(students$test_prep)
str(students)

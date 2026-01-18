library(ggplot2)
dim(students)
summary(students)

ggplot(students, aes(math)) +
  geom_histogram(bins = 10, fill = "steelblue") +
  labs(title = "Distribution of Math Scores",
       x = "Math Score",
       y = "Count")
ggplot(students, aes(reading)) +
  geom_histogram(bins = 10, fill = "darkgreen") +
  labs(title = "Distribution of Reading Scores")

ggplot(students, aes(writing)) +
  geom_histogram(bins = 10, fill = "purple") +
  labs(title = "Distribution of Writing Scores")

ggplot(students, aes(gender, math, fill = gender)) +
  geom_boxplot() +
  labs(title = "Math Scores by Gender")

students$average <- rowMeans(students[, c("math", "reading", "writing")])


ggplot(students, aes(lunch, average, fill = lunch)) +
  geom_boxplot() +
  labs(title = "Average Score by Lunch Type")

ggplot(students, aes(test_prep, average, fill = test_prep)) +
  geom_boxplot() +
  labs(title = "Effect of Test Preparation on Performance")


cor(students[, c("math", "reading", "writing")])
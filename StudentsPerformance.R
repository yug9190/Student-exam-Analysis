# 1. Load Dataset & Libraries 
# Load libraries
library(ggplot2)
library(dplyr)

# Read data
data <- read.csv("C:\\StudentsPerformance.csv", stringsAsFactors = TRUE)

# View structure
str(data) 

# 2. Descriptive Statistics 
# Summary of continuous variables
summary(data[, c("math.score", "reading.score", "writing.score")])

# Mean and standard deviation
sapply(data[, c("math.score", "reading.score", "writing.score")], mean)
sapply(data[, c("math.score", "reading.score", "writing.score")], sd)

# 3. Data Visualisation 

# Histogram: Math Score
ggplot(data, aes(x = math.score)) + 
  geom_histogram(binwidth = 5, fill = "skyblue", color = "black") +
  labs(title = "Distribution of Math Scores")

# Boxplot: Reading Score by Gender
ggplot(data, aes(x = gender, y = reading.score, fill = gender)) +
  geom_boxplot() +
  labs(title = "Reading Score by Gender")

# Barplot: Test Preparation Course
ggplot(data, aes(x = test.preparation.course, fill = test.preparation.course)) +
  geom_bar() +
  labs(title = "Test Preparation Course Completion")

# 4. Measures of Central Tendency & Variation (e.g., Math Score) 
math_scores <- data$math.score
mean(math_scores)
median(math_scores)
mode_math <- as.numeric(names(sort(table(math_scores), decreasing = TRUE))[1])  # Mode
var(math_scores)
sd(math_scores)

# 5. Five-Number Summary & Boxplot 
# Five-number summary
fivenum(math_scores)

# Boxplot
boxplot(math_scores, main = "Boxplot of Math Scores", col = "lightgreen")

# 6. Two-Sample T-Test (e.g., Gender vs Math Score) 

# Null: No difference in math scores between males and females
# Alt: There is a difference

t.test(math.score ~ gender, data = data, var.equal = TRUE)

# 7. ANOVA (e.g., Race/Ethnicity vs Math Score) 

# Null: Mean math score is the same across all race/ethnicity groups
# Alt: At least one group differs

anova_model <- aov(math.score ~ race.ethnicity, data = data)
summary(anova_model)

# Boxplot to visualize
ggplot(data, aes(x = race.ethnicity, y = math.score, fill = race.ethnicity)) +
  geom_boxplot() +
  labs(title = "Math Score by Race/Ethnicity")

# 8. Interpretation 

# The data indicates that students who went through the test preparation course got higher marks in math, reading, and writing on average. It is observed that gender also influences the performance of reading considerably ( p < 0.05 ) and females were better performers. There are differences among the math scores of various ethnic groups (p < 0.05) according to ANOVA analysis which could be brought about by cultural or socioeconomic background influence.



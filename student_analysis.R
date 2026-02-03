# =====================================
# Student Performance Analysis in R
# =====================================

# ----------------------------
# 1. Create sample dataset
# ----------------------------
students <- data.frame(
  name = c("Ali", "Sara", "John", "Emma", "Luca"),
  age = c(22, 24, 23, 21, 25),
  attendance = c(85, 90, 78, 88, 92),
  marks = c(80, 92, 75, 85, 95)
)

print(students)

# ----------------------------
# 2. Basic exploration
# ----------------------------
print(nrow(students))     # number of rows
print(ncol(students))     # number of columns
print(summary(students)) # summary statistics

# ----------------------------
# 3. Add derived column
# ----------------------------
students$passed <- students$marks >= 80
print(students)

# ----------------------------
# 4. Filtering data
# ----------------------------
high_performers <- students[students$marks >= 85, ]
print(high_performers)

# ----------------------------
# 5. Basic statistics
# ----------------------------
print(mean(students$marks))
print(median(students$marks))
print(max(students$marks))
print(min(students$marks))

# ----------------------------
# 6. Base R visualizations
# ----------------------------

# Histogram of marks
hist(
  students$marks,
  main = "Marks Distribution",
  xlab = "Marks"
)

# Scatter plot: Attendance vs Marks
plot(
  students$attendance,
  students$marks,
  main = "Attendance vs Marks",
  xlab = "Attendance %",
  ylab = "Marks"
)

# Bar plot: Marks by student
barplot(
  students$marks,
  names.arg = students$name,
  main = "Marks by Student",
  ylab = "Marks"
)

# ----------------------------
# 7. Simple insight logic
# ----------------------------
if (mean(students$marks) > 80) {
  print("Overall performance is good")
} else {
  print("Overall performance needs improvement")
}

# ----------------------------
# 8. Save results to CSV
# ----------------------------
write.csv(students, "students_analysis.csv", row.names = FALSE)

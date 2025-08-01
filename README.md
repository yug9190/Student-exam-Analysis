# Student Exam Performance Analysis in R

This repository contains an R-based analysis of the "StudentsPerformance.csv" dataset, focusing on academic performance across math, reading, and writing scores with respect to gender, test preparation, and race/ethnicity.

## 📁 Dataset

* Source: Local file (`StudentsPerformance.csv`)
* Size: 1000 student records
* Columns include: `gender`, `race.ethnicity`, `parental.level.of.education`, `lunch`, `test.preparation.course`, `math.score`, `reading.score`, `writing.score`

## 🔧 Tools Used

* R
* RStudio
* Libraries: `ggplot2`, `dplyr`

## 📊 Analysis Steps

1. **Data Loading & Inspection**

   * Used `read.csv()` to import data
   * Inspected structure with `str()`

2. **Descriptive Statistics**

   * Calculated mean, SD, and summary for math, reading, and writing scores

3. **Data Visualization**

   * **Histogram** of Math Scores
   * **Boxplot** of Reading Scores by Gender
   * **Barplot** of Test Preparation Participation
   * **Boxplot** of Math Scores by Race/Ethnicity

4. **Measures of Central Tendency & Variation**

   * Mean, Median, Mode, Variance, SD for Math Scores

5. **Five-Number Summary**

   * Used `fivenum()` and `boxplot()` for Math Scores

6. **Hypothesis Testing**

   * **T-Test**: Gender vs Math Score
   * **ANOVA**: Race/Ethnicity vs Math Score

<img width="916" height="439" alt="image" src="https://github.com/user-attachments/assets/c108e6eb-6e16-492e-963d-d64a61885c96" />
<img width="975" height="645" alt="image" src="https://github.com/user-attachments/assets/2ed8b12c-d6d4-48c1-bb13-8a7676a31765" />
<img width="975" height="649" alt="image" src="https://github.com/user-attachments/assets/3dae13d7-169b-4a7e-b8ac-c168fa3a683f" />
<img width="975" height="642" alt="image" src="https://github.com/user-attachments/assets/1d25e39c-c358-410e-a232-80ec29b4b9a5" />

## 🧠 Key Insights

* Math scores are normally distributed (bell-shaped histogram)
* Female students outperformed in reading (boxplot analysis)
* Majority (\~56%) did not complete the test prep course
* Students with test prep performed better across all scores
* Significant differences in math performance across race/ethnicity groups (p < 0.05)

## 📌 Conclusion

This project demonstrates how R and statistical methods (t-tests, ANOVA) can uncover meaningful insights into educational performance trends. It also emphasizes the role of demographic factors and preparatory resources in influencing student outcomes.

## 📂 File Structure

* `StudentsPerformance.csv` - Dataset
* `student_analysis.R` - R script with full code
* `README.md` - Project overview (this file)


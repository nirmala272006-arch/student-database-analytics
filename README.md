# Student Database + Predictive Analytics

DBMS + Machine Learning Integrated Project

## 📌 Objective / Aim
To design a student database and apply predictive analytics to identify students at risk of failing, based on their attendance and marks. The project integrates **Database Management (SQL)** with **Machine Learning (Python)** to analyze student performance.

## 🛠️ Tools & Technologies
| Category | Tool/Technology |
|---|---|
| Database | SQLite / DB Browser for SQLite |
| Programming Language | Python |
| Libraries | Pandas, Scikit-learn, Matplotlib, Seaborn |
| ML Algorithm | Decision Tree / Logistic Regression |

## 🗄️ Database Design
- **Students** (student_id, name, department, gender, age)
- **Attendance** (attendance_id, student_id, total_classes, attended_classes, attendance_percent)
- **Grades** (grade_id, student_id, subject, marks)

**Relationships:**
- One Student → Many Grades
- One Student → One Attendance Record

## 🧮 SQL Analysis
| Query | Purpose |
|---|---|
| `SELECT AVG(marks)` | Find average marks per student |
| `SELECT attendance_percent` | Calculate attendance percentage |
| `JOIN` between Students and Grades | Combine data for analysis |
| Transaction commands (COMMIT, ROLLBACK) | Demonstrate transaction management |

## 🤖 Machine Learning Model
**Steps:**
1. Imported the SQL database into Python using SQLite
2. Cleaned and merged the data (students, attendance, grades)
3. Added a new column `result` = Pass (1) or Fail (0)
4. Used a **Decision Tree Classifier** to predict pass/fail
5. Evaluated model accuracy (around 80–90%)
6. Visualized results with a scatter plot (Attendance % vs Marks)

**Observation:** Students with higher attendance tend to score better.

## 📈 Results & Insights
- Students with **attendance below 70%** and **marks below 40** are likely to fail
- Regular attendance improves performance
- The ML model predicted results with **85% accuracy**

## 📂 File Structure
```
student_database.sql      → SQL script to create and populate the database
student_analysis.ipynb    → Notebook with data merging, model training, and visualization
```

## 🚀 How to Run
1. Run `student_database.sql` in a SQLite environment to create `student.db`
2. Open `student_analysis.ipynb` in Jupyter or Google Colab
3. Make sure `student.db` is in the same folder/environment
4. Run all cells

## ✅ Conclusion
This project successfully integrates database management and predictive analytics. Using attendance and marks data, the model can help identify students at risk early. Future improvements can include adding more features like assignment scores or activity records.

## 📚 References
- SQLite documentation
- Python.org tutorials

## 👤 Author
Nirmala Rathod
Bachelor of Computer Application
SYVASA Deemed to be University begaluru

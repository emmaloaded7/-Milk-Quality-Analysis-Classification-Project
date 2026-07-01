# 🥛 Milk Quality Analysis & Classification

![R](https://img.shields.io/badge/R-276DC3?style=for-the-badge\&logo=r\&logoColor=white)
![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge\&logo=python\&logoColor=white)
![Machine Learning](https://img.shields.io/badge/Machine_Learning-FF6F00?style=for-the-badge)
![Logistic Regression](https://img.shields.io/badge/Logistic_Regression-Supervised_Learning-green?style=for-the-badge)
![Random Forest](https://img.shields.io/badge/Random_Forest-Ensemble_Model-darkgreen?style=for-the-badge)
![Status](https://img.shields.io/badge/Project-Completed-success?style=for-the-badge)

---

# 📌 Project Overview

This project investigates the factors influencing **milk quality** and develops machine learning models capable of classifying milk
as **Good Quality (1)** or **Poor Quality (0)**.

The project combines:

* **Statistical Analysis in R**
* **Machine Learning Modeling in Python**
* **Exploratory Data Analysis (EDA)**
* **Logistic Regression**
* **Random Forest Classification**
* **Model Evaluation and Comparison**

The workflow was intentionally divided into two phases:

| Phase                | Software | Purpose                                         |
| -------------------- | -------- | ----------------------------------------------- |
| Statistical Analysis | R        | Feature significance testing and model building |
| Machine Learning     | Python   | Prediction and model comparison                 |

---

# 📂 Dataset

The dataset contains **500 milk samples** with the following variables:

| Feature        | Description                          |
| -------------- | ------------------------------------ |
| Protein        | Protein content in milk              |
| Fat            | Fat content in milk                  |
| pH             | Acidity level                        |
| Lactose        | Lactose concentration                |
| Solids_Not_Fat | Non-fat solids                       |
| Density        | Milk density                         |
| Quality        | Target Variable (0 = Poor, 1 = Good) |

---

# 🔍 Exploratory Data Analysis

The following analyses were conducted:

### Protein vs Quality

* Good quality milk generally showed higher protein content.

### Fat vs Quality

* Fat content displayed noticeable differences between quality groups.

### pH vs Quality

* pH showed weaker separation between classes.

### Correlation Analysis

A correlation matrix was generated to investigate relationships among numerical variables.

---

# 📊 Example Project Visualization

### Model Comparison Accuracy

---

# 📈 Statistical Modeling in R

## Logistic Regression Model Building

A sequence of logistic regression models was developed using stepwise feature inclusion.

### Model 1

```R
quality ~ protein
```

### Model 2

```R
quality ~ protein + pH
```

### Model 3

```R
quality ~ protein + pH + fat
```

### Model 4

```R
quality ~ protein + pH + fat + lactose
```

### Model 5

```R
quality ~ protein + pH + fat + lactose + solids_not_fat
```

### Model 6 (Full Model)

```R
quality ~ protein + pH + fat + lactose + solids_not_fat + density
```

---

# 📌 Significant Predictors

Based on logistic regression analysis:

| Variable       | Significance    |
| -------------- | --------------- |
| Protein        | Significant     |
| Fat            | Significant     |
| Solids Not Fat | Significant     |
| Density        | Significant     |
| pH             | Not Significant |
| Lactose        | Not Significant |

---

# 📊 Odds Ratio Interpretation (Full Model)

| Variable       | Odds Ratio Interpretation                                                    |
| -------------- | ---------------------------------------------------------------------------- |
| Protein        | A 1-unit increase multiplies odds of good quality milk by approximately 7.68 |
| pH             | A 1-unit increase multiplies odds by approximately 2.67                      |
| Fat            | A 1-unit increase multiplies odds by approximately 2.22                      |
| Lactose        | A 1-unit increase multiplies odds by approximately 1.75                      |
| Solids Not Fat | A 1-unit increase multiplies odds by approximately 3.61                      |
| Density        | Associated with higher odds of good quality milk                             |

---

# 🔬 Multicollinearity Assessment

Variance Inflation Factor (VIF) was used to evaluate multicollinearity.

```R
vif(model6)
```

Interpretation:
* There was no multicollinearity among variables
* VIF < 5 → Acceptable
* VIF > 10 → Potential multicollinearity problem

---

# 📉 Model Selection Using AIC

| Model   | AIC    |
| ------- | ------ |
| Model 1 | 530.97 |
| Model 2 | 530.00 |
| Model 3 | 510.23 |
| Model 4 | 510.91 |
| Model 5 | 477.53 |
| Model 6 | 470.19 |

### Best Model

✅ Model 6 achieved the lowest AIC value.

---

# 🤖 Machine Learning Models (Python)

Two machine learning algorithms were implemented.

## 1. Logistic Regression

### Features Used

```python
protein
fat
solids_not_fat
```

### Data Preparation

* Train/Test Split: 80/20
* Stratified Sampling
* Standardization using StandardScaler

---

## Logistic Regression Results

### Classification Report

| Metric    | Class 0 | Class 1 |
| --------- | ------- | ------- |
| Precision | 0.80    | 0.70    |
| Recall    | 0.96    | 0.28    |
| F1 Score  | 0.87    | 0.40    |

### Overall Accuracy

```text
79%
```

### Observation

The model performed well on the majority class (Class 0) but struggled to identify positive quality milk samples (Class 1).

---

## 2. Random Forest Classifier

Parameters:

```python
n_estimators = 100
max_depth = 10
min_samples_split = 5
min_samples_leaf = 2
```

---

## Random Forest Results

### Classification Report

| Metric    | Class 0 | Class 1 |
| --------- | ------- | ------- |
| Precision | 0.94    | 0.72    |
| Recall    | 0.89    | 0.84    |
| F1 Score  | 0.92    | 0.78    |

### Overall Accuracy

```text
88%
```

### Observation

Random Forest significantly improved:

* Recall
* F1 Score
* Minority class detection
* Overall predictive performance

---

# 🏆 Final Model Comparison

| Model               | Test Accuracy |
| ------------------- | ------------- |
| Logistic Regression | 79%           |
| Random Forest       | 88%           |

### Winner

🥇 Random Forest Classifier

Reasons:

* Higher Accuracy
* Better Recall
* Better F1 Score
* Improved Minority Class Prediction

---

# 🔮 Sample Prediction

Example Input:

```python
protein = 3.96
fat = 3.90
solids_not_fat = 8.47
```

Prediction Output:

```text
Not a Good Quality Milk
```

---

# 🛠 Technologies Used

### Statistical Analysis

* R
* corrplot
* car

### Machine Learning

* Python
* Pandas
* NumPy
* Matplotlib
* Seaborn
* Scikit-Learn

---

# 📚 Key Learning Outcomes

✔ Logistic Regression Modeling

✔ Odds Ratio Interpretation

✔ Model Selection Using AIC

✔ Multicollinearity Testing (VIF)

✔ Exploratory Data Analysis

✔ Feature Selection

✔ Classification Metrics Interpretation

✔ Random Forest Classification

✔ Model Comparison

✔ Machine Learning Deployment Preparation

---

# 👨‍💻 Author

**Ometoro Emmanuel**

Animal Science | Data Science | Machine Learning | Computer Vision Research Enthusiast

Interested in applying Artificial Intelligence and Machine Learning techniques to livestock production, 
animal health monitoring, precision agriculture, and food quality assessment.

---

⭐ If you found this project useful, consider starring the repository.

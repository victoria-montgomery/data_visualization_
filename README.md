# 📈Exploring Relationships with Regression Models

In this project, I use **Linear Regression and Multiple Linear Regression** to predict bill payment amount for customers based on several features such as limit balance, age, education, and previous payments. The models were evaluated to determine the best fitting model. The dataset is publicly available at the UCI Machine Learning Repository.

---

## 💡Project Overview

This project is a beginner-friendly data science project that works through the machine learning workflow:
- Data loading & exploration
- Data cleaning and preprocessing
- Building a linear and multiple linear regression model
- Data visualization
- Model evaluation

The goal is to predict bill payment based on features. 

---

## 🎯Skills Demonstrated

- Data preparation & visualization 
-  Machine learning
-  Clean and well documented R code

---

## 📂The Dataset

The dataset is converted filename is called credit_default.csv and is a public dataset from the UCI Machine Learning Repository. It includes:
- ID
- Limit Balance (Amount of the given credit (NT dollar))
- Sex (1 = male; 2 = female)
- Education (1 = graduate school; 2 = university; 3 = high school; 4 = others)
- Marriage (1 = married; 2 = single; 3 = others)
- Age
- PAY 0, 2, 3, 4, 5, 6 (History of past payment)
- Bill Amount 1, 2, 3, 4, 5, 6 (Amount of bill statement)
- Payment Amount 1, 2, 3, 4, 5, 6 (Amount of previous payment)
- Default Payment Next Month

## ✅Results

- The simple linear regression model’s main strength and limitation was its use of Limit Balance as the sole predictor.
- Limit Balance was statistically significant; however, relying on one predictor limited the model’s ability to explain variation in the dependent variable.
- Multiple linear regression model performed better by including additional predictors; however, its residual plot showed a funnel-shaped pattern, suggesting that prediction accuracy varied across different predicted values.

# Load and prepare data
credit_data <- read.csv("credit_default.csv")
colnames(credit_data) <- as.character(credit_data[1, ])
credit_data <- credit_data[-1, ]
View(credit_data)
credit_data <- credit_data[, -c(1, 3, 5, 9:12, 15:24)]
View(credit_data)
names(credit_data)[names(credit_data) == "PAY_0"] <- "PAY_1"
names(credit_data)[names(credit_data) == "default payment next month"] <- "default_payment_next_month"
View(credit_data)
str(credit_data)
# Convert credit_data$default_payment_next_month variable to a factor variable
credit_data$default_payment_next_month <- factor(credit_data$default_payment_next_month, levels = c("0", "1"),
                                                 labels = c("No Default", "Default"))

# Convert LIMIT_BAL, AGE, PAY_1, and PAY_2 to numeric  
credit_data$LIMIT_BAL <- as.numeric(credit_data$LIMIT_BAL)
credit_data$AGE <- as.numeric(credit_data$AGE)
credit_data$BILL_AMT1 <- as.numeric(credit_data$BILL_AMT1)
credit_data$BILL_AMT2 <- as.numeric(credit_data$BILL_AMT2)

# Convert EDUCATION, PAY_1, AND PAY_2 to a factor variable
credit_data$EDUCATION <- factor(credit_data$EDUCATION)
credit_data$PAY_1 <- factor(credit_data$PAY_1)
credit_data$PAY_2 <- factor(credit_data$PAY_2)
str(credit_data)

# Check for missing values
anyNA(credit_data)

# Build a simple linear regression model to predict BILL_AMT1 using LIMIT_BAL
simple_model <- lm(BILL_AMT1 ~ LIMIT_BAL, data = credit_data)

# Turn off scientific notation
options(scipen = 999)

# Report coefficients from simple linear regression model
summary(simple_model)

# Visualize the data
plot(credit_data$LIMIT_BAL,
     credit_data$BILL_AMT1,
     main = "Bill Amount 1 vs. Limit Balance",
     xlab = "Limit Balance",
     ylab = "Bill Amount 1",
     pch = 19,
     col = "royalblue2")
abline(simple_model,
       col = "red",
       lxd = 2)

# Build a multiple linear regression model to predict BILL_AMT1 using LIMIT_BAL, AGE, EDU, PAY_1, and PAY_2
mlr_model <- lm(BILL_AMT1 ~ LIMIT_BAL + AGE + EDUCATION + PAY_1 + PAY_2, data = credit_data)

# Report coefficients and R-squared from multiple linear regression model
summary(mlr_model)

# R-squared: 0.3721   Adjusted R-squared: 0.3715 
# The model explains approximately 37.21% of the variation in the bill amount 1.
# The model explains approximately 37.15% of the variation in the bill amount 1, adjusting for the number of predictors. 
# Variables showed significance for predicting bill amount 1. 

#Residual plot
par(mfrow = c(2,2))
plot(mlr_model)

#Calculate correlations
cor(credit_data[c("BILL_AMT1", "LIMIT_BAL", "AGE")])


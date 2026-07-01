########################################################
# MILK QUALITY ANALYSIS - LOGISTIC REGRESSION PROJECT
########################################################

# Load required libraries
library(corrplot)
library(car)

########################################################
# DATA LOADING & EXPLORATION
########################################################

# Load dataset
dataset <- read.csv(file.choose())

# Basic structure checks
dim(dataset)
names(dataset)
head(dataset)
tail(dataset)

# Missing values check
colSums(is.na(dataset))

# Summary statistics
summary(dataset)

# Convert target variable to factor (classification task)
dataset$quality <- as.factor(dataset$quality)

# Check class distribution
table(dataset$quality)

########################################################
# EXPLORATORY DATA ANALYSIS (EDA)
########################################################

# Relationship between features and quality
boxplot(protein ~ quality,
        data = dataset,
        main = "Quality Comparison Based on Protein",
        xlab = "Quality",
        ylab = "Protein Content")

boxplot(fat ~ quality,
        data = dataset,
        main = "Quality Comparison Based on Fat",
        xlab = "Quality",
        ylab = "Fat Content")

boxplot(pH ~ quality,
        data = dataset,
        main = "Quality Comparison Based on pH",
        xlab = "Quality",
        ylab = "Acidity Content")

########################################################
# CORRELATION ANALYSIS
########################################################

# Correlation between protein and fat
correlation <- cor(dataset$protein, dataset$fat)
print(correlation)

# Correlation matrix (numeric features only)
correlation_matrix <- cor(dataset[, sapply(dataset, is.numeric)])

# Visualize correlations
corrplot(correlation_matrix,
         method = "color",
         type = "upper",
         tl.col = "black",
         tl.srt = 45,
         col = colorRampPalette(c("blue", "white", "red"))(200))

########################################################
# LOGISTIC REGRESSION MODELS (STEPWISE ADDITION)
########################################################

# MODEL 1: Protein only
model1 = glm(quality ~ protein, data = dataset, family = binomial())
summary(model1)
coef(model1)
exp(coef(model1))

# MODEL 2: Protein + pH
model2 = glm(quality ~ protein + pH, data = dataset, family = binomial())
summary(model2)
coef(model2)
exp(coef(model2))

# MODEL 3: Protein + pH + Fat
model3 = glm(quality ~ protein + pH + fat, data = dataset, family = binomial())
summary(model3)
coef(model3)
exp(coef(model3))

# MODEL 4: + Lactose
model4 = glm(quality ~ protein + pH + fat + lactose,
             data = dataset, family = binomial())
summary(model4)
coef(model4)
exp(coef(model4))

# MODEL 5: + Solids not fat
model5 = glm(quality ~ protein + pH + fat + lactose + solids_not_fat,
             data = dataset, family = binomial())
summary(model5)
coef(model5)
exp(coef(model5))

# MODEL 6: Full model
model6 = glm(quality ~ protein + pH + fat + lactose + solids_not_fat + density,
             data = dataset, family = binomial())
summary(model6)
coef(model6)
exp(coef(model6))

########################################################
# MULTICOLLINEARITY CHECK
########################################################

# Check VIF values
vif(model6)

########################################################
# MODEL COMPARISON (AIC)
########################################################

AIC(model1, model2, model3, model4, model5, model6)

# model1 = 530.9663
# model2 = 530.0026
# model3 = 510.2315
# model4 = 510.9128
# model5 = 477.5291   <- best
# model6 = 470.1930   <- best (lowest AIC)

########################################################
# TRAIN-TEST SPLIT & FINAL MODEL
########################################################

set.seed(123)

# Split dataset (80% train, 20% test)
train_index <- sample(1:nrow(dataset), 0.8 * nrow(dataset))
train <- dataset[train_index, ]
test  <- dataset[-train_index, ]

# Train final logistic regression model
final_model <- glm(
  quality ~ protein + pH + fat + lactose + solids_not_fat + density,
  data = train,
  family = binomial()
)

########################################################
# MODEL PREDICTION & EVALUATION
########################################################

# Predict probabilities
pred_prob <- predict(final_model, newdata = test, type = "response")

# Convert probabilities to class labels
pred_class <- ifelse(pred_prob > 0.5, "1", "0")

# Convert to factor (best practice)
pred_class <- as.factor(pred_class)
actual <- as.factor(test$quality)

# Confusion matrix
conf_matrix <- table(Predicted = pred_class, Actual = actual)
print(conf_matrix)

# Accuracy calculation
accuracy <- mean(pred_class == actual)
print(accuracy)

########################################################
# END OF PROJECT
########################################################
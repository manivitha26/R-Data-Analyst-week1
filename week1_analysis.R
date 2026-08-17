setwd("C:/Users/use/OneDrive/Desktop/Week1")

library(ggplot2)
library(dplyr)
library(tidyr)
library(caret)

titanic <- read.csv("titanic.txt")

head(titanic)
str(titanic)
summary(titanic)
dim(titanic)
names(titanic)
sapply(titanic, class)

colSums(is.na(titanic))

median_age <- median(titanic$Age, na.rm=TRUE)
titanic$Age[is.na(titanic$Age)] <- median_age

mode_embarked <- names(sort(table(titanic$Embarked), decreasing=TRUE))[1]
titanic$Embarked[is.na(titanic$Embarked)] <- mode_embarked

titanic$Cabin <- NULL

colSums(is.na(titanic))

boxplot(titanic$Fare, main="Fare Outliers")

titanic$Fare <- scale(titanic$Fare)

titanic$Sex <- as.numeric(as.factor(titanic$Sex))
titanic$Embarked <- as.numeric(as.factor(titanic$Embarked))

summary(titanic)

correlation <- cor(titanic[, sapply(titanic, is.numeric)])
print(correlation)

hist(titanic$Age,
     col="skyblue",
     main="Age Distribution",
     xlab="Age")

hist(titanic$Fare,
     col="green",
     main="Fare Distribution",
     xlab="Fare")

ggplot(titanic, aes(x=as.factor(Survived))) +
  geom_bar(fill="steelblue") +
  labs(title="Survival Count")

ggplot(titanic, aes(x=as.factor(Pclass))) +
  geom_bar(fill="orange") +
  labs(title="Passenger Class")

ggplot(titanic, aes(x=as.factor(Sex))) +
  geom_bar(fill="purple") +
  labs(title="Gender Distribution")

plot(titanic$Age,
     titanic$Fare,
     main="Age vs Fare",
     xlab="Age",
     ylab="Fare",
     pch=19)

write.csv(titanic,
          "cleaned_titanic.txt",
          row.names=FALSE)
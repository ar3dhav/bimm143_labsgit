## Architha Dhavala
## BIMM 143: Extra-Credit Intro to R/Lab 4
## 10/12/2026
source("https://thegrantlab.org/misc/cdc.R")
tail(cdc$weight,n = 20)
plot(cdc$height, cdc$weight)

cor(cdc$height, cdc$weight)
hist(cdc$weight)
hist(cdc$height)
weight_kg <- cdc$weight * 0.454

height_m <- cdc$height * 0.0254
weight_kg <- cdc$weight * 0.454
bmi <- weight_kg / (height_m^2)
plot(cdc$height, bmi)
cor(cdc$height, bmi)

head(bmi >= 30, 100)
eg <- c(TRUE, TRUE, FALSE, FALSE)
sum(eg)
sum(bmi >= 30)
sum(bmi >= 30)/length(bmi)
(sum(bmi >= 30)/length(bmi)) * 100
round( (sum(bmi >= 30)/length(bmi)) * 100, 1)


cdc[567, 6]
cdc[1:10, 6]
cdc[1:10, ]
plot(cdc[1:100, "height"], cdc[1:100, "weight"])
# how many indidividuals are male (optional but gonna try)
table(cdc$gender[bmi >= 30])

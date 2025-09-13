#Q1
#a
hist(iris$Sepal.Width)
#b
#I expect the mean to be higher because looking at the histogram there are 
#more outlier values to the right of the graph then the left. Right skewed.
#c
mean(iris$Sepal.Width)
median(iris$Sepal.Width)
#Correct
#d
quantile(iris$Sepal.Width, c(1- 0.27))
length(iris$Sepal.Width[iris$Sepal.Width > 3.3])/length(iris$Sepal.Width)
length(iris$Sepal.Width[iris$Sepal.Width > 3.2])/length(iris$Sepal.Width)
#3.2

#e
pairs(iris)
#f
#Petal Length and Petal Width appear to have the strongest relationship. Appears
#close to a linear line
#Petal width and Sepal width appears to have the weakest relationship since 
#the plot looks like random noise. 

#Q2
#a
hist(PlantGrowth$weight, breaks = c(11:22)*0.3)

#b
attach(PlantGrowth)
boxplot(weight~group)

#c
# Eyeballing it, I would say 75% minimum the vast majority are below the min of trt2

#d
trt2_min = min(PlantGrowth[PlantGrowth$group == 'trt2',]$weight)
trt1 = PlantGrowth[PlantGrowth$group == 'trt1',]
(length(trt1[trt1$weight < trt2_min,]$weight)/length(trt1$weight))*100
#80%


#e
big_plants = PlantGrowth[PlantGrowth$weight > 5.5,]

barplot(table(big_plants), col = heat.colors(n= 8)) 



library(readr)
data<-read_delim("data.csv")
dim(data)
summary(data)
names(data)

sd(data$wildfires, na.rm=TRUE)
sd(data$wildfires_cost, na.rm=TRUE)


linear_model <-lm(wildfires_cost ~ wildfires ,data=data)
summary(linear_model)


#create scatter plot
plot(data$wildfires, data$wildfires_cost)

#####  add line to scatter plot
abline(linear_model, col = "red")



# add x line and y line for means
meany <- mean(data$wildfires_cost)
meanx <- mean(data$wildfires)

abline(h = meany, col = "black")
abline(v = meanx, col = "black")



#####  Plot the residuals

# Plot the residuals
plot(data$wildfires, residuals(linear_model))

# Add a horizontal line at zero to indicate the baseline
abline(h = 0, col = "red")

# histogram of residuals
hist(residuals(linear_model))


# Read data correctly
df <- read.table("C:/Users/Riya/Downloads/individual+household+electric+power+consumption/household_power_consumption.txt",
                 header = TRUE,
                 sep = ";",
                 na.strings = "?",
                 stringsAsFactors = FALSE)

# Use sqldf correctly
measurements <- sqldf("
SELECT * 
FROM df 
WHERE Date = '1/2/2007' OR Date = '2/2/2007'
")

# Check result
head(measurements)

install.packages("ggplot2")
library(ggplot2)

#png("plot1.", width = 480, height = 480)

hist(measurements$Global_active_power,
     col = "red",
     main = "Global Active Power",
     xlab = "Global Active Power (kilowatts)")
getwd()
dev.off()

print(getwd())
list.files()
browseURL(getwd())
install.packages("lubridate")
library(lubridate)


# Load data
df <- read.table("C:/Users/Riya/Downloads/individual+household+electric+power+consumption/household_power_consumption.txt",
                 header = TRUE,
                 sep = ";",
                 na.strings = "?",
                 stringsAsFactors = FALSE)

# Subset required dates
measurements <- subset(df, Date %in% c("1/2/2007", "2/2/2007"))

# Create DateTime
measurements$DateTime <- strptime(paste(measurements$Date, measurements$Time),
                                  "%d/%m/%Y %H:%M:%S")

# Save plot
png("plot2.png", width = 480, height = 480)

plot(measurements$DateTime,
     measurements$Global_active_power,
     type = "l",
     xlab = "",
     ylab = "Global Active Power (kilowatts)")

dev.off()

print(getwd())
browseURL(getwd())

# Load data
df <- read.table("C:/Users/Riya/Downloads/individual+household+electric+power+consumption/household_power_consumption.txt",
                 header = TRUE,
                 sep = ";",
                 na.strings = "?",
                 stringsAsFactors = FALSE)

# Subset required dates
measurements <- subset(df, Date %in% c("1/2/2007", "2/2/2007"))

# Create DateTime
measurements$DateTime <- strptime(paste(measurements$Date, measurements$Time),
                                  "%d/%m/%Y %H:%M:%S")

# Save plot
png("plot3.png", width = 480, height = 480)

plot(measurements$DateTime,
     measurements$Sub_metering_1,
     type = "l",
     col = "black",
     ylab = "Energy sub metering",
     xlab = "")

lines(measurements$DateTime,
      measurements$Sub_metering_2,
      col = "red")

lines(measurements$DateTime,
      measurements$Sub_metering_3,
      col = "blue")

legend("topright",
       legend = c("Sub_metering_1", "Sub_metering_2", "Sub_metering_3"),
       col = c("black", "red", "blue"),
       lty = 1)

dev.off()

print(getwd())
browseURL(getwd())


# Load data
df <- read.table("C:/Users/Riya/Downloads/individual+household+electric+power+consumption/household_power_consumption.txt",
                 header = TRUE,
                 sep = ";",
                 na.strings = "?",
                 stringsAsFactors = FALSE)

# Subset required dates
measurements <- subset(df, Date %in% c("1/2/2007", "2/2/2007"))

# Create DateTime
measurements$DateTime <- strptime(paste(measurements$Date, measurements$Time),
                                  "%d/%m/%Y %H:%M:%S")

# Save plot
png("plot4.png", width = 480, height = 480)

par(mfrow = c(2, 2))

# Plot 1: Global Active Power
plot(measurements$DateTime,
     measurements$Global_active_power,
     type = "l",
     xlab = "",
     ylab = "Global Active Power")

# Plot 2: Voltage
plot(measurements$DateTime,
     measurements$Voltage,
     type = "l",
     xlab = "datetime",
     ylab = "Voltage")

# Plot 3: Sub metering
plot(measurements$DateTime,
     measurements$Sub_metering_1,
     type = "l",
     col = "black",
     xlab = "",
     ylab = "Energy sub metering")

lines(measurements$DateTime, measurements$Sub_metering_2, col = "red")
lines(measurements$DateTime, measurements$Sub_metering_3, col = "blue")

legend("topright",
       legend = c("Sub_metering_1", "Sub_metering_2", "Sub_metering_3"),
       col = c("black", "red", "blue"),
       lty = 1)

# Plot 4: Global Reactive Power
plot(measurements$DateTime,
     measurements$Global_reactive_power,
     type = "l",
     xlab = "datetime",
     ylab = "Global Reactive Power")

dev.off()

print(getwd())
browseURL(getwd())
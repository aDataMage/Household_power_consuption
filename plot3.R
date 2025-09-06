# plot3.R

# Read dataset
data <- read.table("household_power_consumption.txt", header = TRUE, sep = ";",
                   na.strings = "?", stringsAsFactors = FALSE)

# Convert Date
data$Date <- as.Date(data$Date, format = "%d/%m/%Y")

# Subset
subset_data <- subset(data, Date >= as.Date("2007-02-01") & Date <= as.Date("2007-02-02"))

# Combine Date and Time
subset_data$DateTime <- strptime(paste(subset_data$Date, subset_data$Time),
                                 format = "%Y-%m-%d %H:%M:%S")

# Create PNG
png("plot3.png", width = 480, height = 480)

# Plot Sub Metering
plot(subset_data$DateTime, subset_data$Sub_metering_1, type = "l",
     ylab = "Energy sub metering", xlab = "")
lines(subset_data$DateTime, subset_data$Sub_metering_2, col = "red")
lines(subset_data$DateTime, subset_data$Sub_metering_3, col = "blue")

legend("topright", legend = c("Sub_metering_1", "Sub_metering_2", "Sub_metering_3"),
       col = c("black", "red", "blue"), lty = 1)

dev.off()

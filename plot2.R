# plot2.R

# Read dataset
data <- read.table("household_power_consumption.txt", header = TRUE, sep = ";",
                   na.strings = "?", stringsAsFactors = FALSE)

# Convert Date
data$Date <- as.Date(data$Date, format = "%d/%m/%Y")

# Subset data
subset_data <- subset(data, Date >= as.Date("2007-02-01") & Date <= as.Date("2007-02-02"))

# Combine Date and Time
subset_data$DateTime <- strptime(paste(subset_data$Date, subset_data$Time),
                                 format = "%Y-%m-%d %H:%M:%S")

# Create PNG
png("plot2.png", width = 480, height = 480)

# Line plot
plot(subset_data$DateTime, subset_data$Global_active_power, type = "l",
     xlab = "", ylab = "Global Active Power (kilowatts)")

dev.off()

# plot3.R: Energy sub metering over the two days
# Read the data (missing values are coded as "?")
data <- read.table("household_power_consumption.txt", header = TRUE, sep = ";",
                   na.strings = "?", stringsAsFactors = FALSE)

# Keep only 2007-02-01 and 2007-02-02 (dates are d/m/yyyy)
data <- subset(data, Date %in% c("1/2/2007", "2/2/2007"))

# Combine Date and Time into one date-time column
data$DateTime <- as.POSIXct(strptime(paste(data$Date, data$Time),
                                     "%d/%m/%Y %H:%M:%S"))
Sys.setlocale("LC_TIME", "C")   # English weekday labels

png("plot3.png", width = 480, height = 480)
plot(data$DateTime, data$Sub_metering_1,
     type = "l",
     xlab = "",
     ylab = "Energy sub metering")
lines(data$DateTime, data$Sub_metering_2, col = "red")
lines(data$DateTime, data$Sub_metering_3, col = "blue")
legend("topright",
       legend = c("Sub_metering_1", "Sub_metering_2", "Sub_metering_3"),
       col = c("black", "red", "blue"),
       lty = 1)
dev.off()

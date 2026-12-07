# plot2.R: Global Active Power over the two days
# Read the data (missing values are coded as "?")
data <- read.table("household_power_consumption.txt", header = TRUE, sep = ";",
                   na.strings = "?", stringsAsFactors = FALSE)

# Keep only 2007-02-01 and 2007-02-02 (dates are d/m/yyyy)
data <- subset(data, Date %in% c("1/2/2007", "2/2/2007"))

# Combine Date and Time into one date-time column
data$DateTime <- as.POSIXct(strptime(paste(data$Date, data$Time),
                                     "%d/%m/%Y %H:%M:%S"))
Sys.setlocale("LC_TIME", "C")   # English weekday labels

png("plot2.png", width = 480, height = 480)
plot(data$DateTime, data$Global_active_power,
     type = "l",
     xlab = "",
     ylab = "Global Active Power (kilowatts)")
dev.off()

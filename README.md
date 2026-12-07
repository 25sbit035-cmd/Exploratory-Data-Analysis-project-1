# Exploratory Data Analysis - Course Project 1

This repository contains my solution for Course Project 1 of the Exploratory Data Analysis course. The goal is to examine how household energy usage varies over a 2-day period (2007-02-01 and 2007-02-02) using the base plotting system in R.

## Dataset

**Individual household electric power consumption Data Set**, from the [UC Irvine Machine Learning Repository](https://archive.ics.uci.edu/).

- 2,075,259 rows and 9 variables
- One-minute sampling rate over almost 4 years
- Missing values are coded as `?`
- Only data from 2007-02-01 and 2007-02-02 is used

| Variable | Description |
|---|---|
| Date | Date in format dd/mm/yyyy |
| Time | Time in format hh:mm:ss |
| Global_active_power | Household global minute-averaged active power (kilowatts) |
| Global_reactive_power | Household global minute-averaged reactive power (kilowatts) |
| Voltage | Minute-averaged voltage (volts) |
| Global_intensity | Household global minute-averaged current intensity (amperes) |
| Sub_metering_1 | Kitchen: dishwasher, oven, microwave (watt-hours) |
| Sub_metering_2 | Laundry room: washing machine, tumble-drier, refrigerator, light (watt-hours) |
| Sub_metering_3 | Electric water heater and air conditioner (watt-hours) |

## Repository Contents

| File | Description |
|---|---|
| `plot1.R` / `plot1.png` | Histogram of Global Active Power |
| `plot2.R` / `plot2.png` | Global Active Power over time (Thu-Sat) |
| `plot3.R` / `plot3.png` | Energy sub-metering 1, 2 and 3 over time, with legend |
| `plot4.R` / `plot4.png` | 2x2 panel: Global Active Power, Voltage, Energy sub-metering, Global Reactive Power |

## How to Reproduce

1. Clone this repository:
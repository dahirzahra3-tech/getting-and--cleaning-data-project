# Getting and Cleaning Data Project

## What this project does
It takes phone sensor data recorded from 30 people doing
6 activities and turns it into a small, tidy data set.

## Files in this repository
- run_analysis.R: the script that cleans the data
- tidy_data.txt: the final tidy data set
- CodeBook.md: explains the data and variables

## How to run the script
In R, run source("run_analysis.R"). It downloads the data,
cleans it and saves tidy_data.txt.

## Steps the script follows
1. Joins the training and test data.
2. Keeps only the mean and standard deviation measurements.
3. Replaces activity numbers with activity names.
4. Gives the columns clearer names.
5. Averages each measurement for each person and activity.

url <- "https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip"
download.file(url, "data.zip", mode = "wb")
unzip("data.zip")

path <- "UCI HAR Dataset"
rd <- function(f) read.table(file.path(path, f))

features <- rd("features.txt")
activities <- rd("activity_labels.txt")

# 1. Merge training and test sets
load_set <- function(s) {
  cbind(rd(paste0(s, "/subject_", s, ".txt")),
        rd(paste0(s, "/y_", s, ".txt")),
        rd(paste0(s, "/X_", s, ".txt")))
}
data <- rbind(load_set("train"), load_set("test"))
names(data) <- c("subject", "activity", features$V2)

# 2. Keep only mean() and std()
keep <- grep("mean\\(\\)|std\\(\\)", features$V2)
data <- data[, c(1, 2, keep + 2)]

# 3. Descriptive activity names
data$activity <- factor(data$activity,
                        levels = activities$V1, labels = activities$V2)

# 4. Descriptive variable names
n <- names(data)
n <- gsub("^t", "Time", n)
n <- gsub("^f", "Frequency", n)
n <- gsub("Acc", "Accelerometer", n)
n <- gsub("Gyro", "Gyroscope", n)
n <- gsub("Mag", "Magnitude", n)
n <- gsub("BodyBody", "Body", n)
n <- gsub("-mean\\(\\)", "Mean", n)
n <- gsub("-std\\(\\)", "Std", n)
names(data) <- gsub("-", "", n)

# 5. Average per subject and activity
tidy <- aggregate(. ~ subject + activity, data = data, FUN = mean)
write.table(tidy, "tidy_data.txt", row.names = FALSE)

dim(tidy)
head(names(tidy))

library(dplyr)

dataDir <- "UCI HAR Dataset"

features <- read.table(file.path(dataDir, "features.txt"), stringsAsFactors = FALSE)
featureNames <- features[, 2]

activityLabels <- read.table(file.path(dataDir, "activity_labels.txt"), stringsAsFactors = FALSE)
colnames(activityLabels) <- c("ActivityID", "Activity")

read_split <- function(split) {
  x <- read.table(file.path(dataDir, split, paste0("X_", split, ".txt")))
  y <- read.table(file.path(dataDir, split, paste0("y_", split, ".txt")))
  s <- read.table(file.path(dataDir, split, paste0("subject_", split, ".txt")))
  
  colnames(x) <- featureNames
  colnames(y) <- "ActivityID"
  colnames(s) <- "Subject"
  
  bind_cols(s, y, x)
}

trainDF <- read_split("train")
testDF  <- read_split("test")
allDF <- bind_rows(trainDF, testDF)

meanStdCols <- grep("mean\\(\\)|std\\(\\)", names(allDF), value = TRUE)
allDF2 <- allDF %>% select(Subject, ActivityID, all_of(meanStdCols))

allDF3 <- allDF2 %>%
  left_join(activityLabels, by = "ActivityID") %>%
  select(Subject, Activity, everything(), -ActivityID)

clean_names <- function(nm) {
  nm %>%
    gsub("\\(\\)", "", .) %>%
    gsub("-", "_", .) %>%
    gsub("^t", "Time_", .) %>%
    gsub("^f", "Freq_", .) %>%
    gsub("Acc", "Accelerometer", .) %>%
    gsub("Gyro", "Gyroscope", .) %>%
    gsub("Mag", "Magnitude", .) %>%
    gsub("BodyBody", "Body", .)
}

names(allDF3) <- c("Subject", "Activity", clean_names(names(allDF3)[-(1:2)]))

tidyData <- allDF3 %>%
  group_by(Subject, Activity) %>%
  summarise(across(where(is.numeric), mean), .groups = "drop")

write.table(tidyData, "tidyData.txt", row.names = FALSE)

cat("Done! Output written to tidyData.txt\n")
cat("Rows:", nrow(tidyData), "Cols:", ncol(tidyData), "\n")

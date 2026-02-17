# CodeBook

## Project Description
This project uses the Human Activity Recognition Using Smartphones Dataset.
The goal is to create a tidy dataset with the average of each variable for each activity and each subject.

## Source Data
Original dataset:
http://archive.ics.uci.edu/ml/datasets/Human+Activity+Recognition+Using+Smartphones

Files used:
- features.txt
- activity_labels.txt
- train/X_train.txt, train/y_train.txt, train/subject_train.txt
- test/X_test.txt, test/y_test.txt, test/subject_test.txt

## Transformations Performed
1. Merged the training and test datasets into one dataset.
2. Extracted only the measurements containing mean() and std().
3. Replaced activity IDs with descriptive activity names.
4. Cleaned variable names by:
   - Removing parentheses ()
   - Replacing "-" with "_"
   - Expanding abbreviations (Acc -> Accelerometer, Gyro -> Gyroscope, Mag -> Magnitude)
   - Renaming prefixes (t -> Time_, f -> Freq_)
5. Created a tidy dataset with the average of each measurement variable grouped by Subject and Activity.

## Output Data
The output file is:
- tidyData.txt

### Variables
- Subject: ID of the subject (1-30)
- Activity: activity name (WALKING, SITTING, etc.)
- All other variables: average values of the selected mean() and std() measurements.

## Units
All measurements are normalized and unitless, as provided in the original dataset documentation.

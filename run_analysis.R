training <- read.table("UCI HAR Dataset/train/X_train.txt")
testing <- read.table("UCI HAR Dataset/test/X_test.txt")
combined <- rbind(training, testing)
training_ids <- read.table("UCI HAR Dataset/train/subject_train.txt")
testing_ids <- read.table("UCI HAR Dataset/test/subject_test.txt")
combined_ids <- rbind(training_ids, testing_ids)
training_activities <- read.table("UCI HAR Dataset/train/y_train.txt")
testing_activities <- read.table("UCI HAR Dataset/test/y_test.txt")
combined_activities <- rbind(training_activities, testing_activities)
measurement_names <- read.table("UCI HAR Dataset/features.txt")
mean_cols <- grep("mean()", measurement_names$V2, fixed = TRUE)
std_cols <- grep("std()", measurement_names$V2, fixed = TRUE)
selected_cols <- sort(c(mean_cols, std_cols))
selected_measurements <- combined[, selected_cols]
activity_key <- read.table("UCI HAR Dataset/activity_labels.txt")
activity_rows <- match(combined_activities$V1, activity_key$V1)
activity_names <- activity_key$V2[activity_rows]
column_labels <- measurement_names$V2[selected_cols]
column_labels <- sub("^t", "Time", column_labels)
column_labels <- sub("^f", "Frequency", column_labels)
column_labels <- gsub("BodyBody", "Body", column_labels, fixed = TRUE)
column_labels <- gsub("Acc", "Acceleration", column_labels, fixed = TRUE)
column_labels <- gsub("Gyro", "Gyroscope", column_labels, fixed = TRUE)
column_labels <- gsub("Mag", "Magnitude", column_labels, fixed = TRUE)
column_labels <- gsub("mean()", "Mean", column_labels, fixed = TRUE)
column_labels <- gsub("std()", "StandardDeviation", column_labels, fixed = TRUE)
column_labels <- gsub("-", "", column_labels, fixed = TRUE)
names(selected_measurements) <- column_labels
head(names(selected_measurements))
final_data <- aggregate(
  selected_measurements,
  by = list(Subject = combined_ids$V1, Activity = activity_names),
  FUN = mean
)

print(dim(final_data))
write.table(final_data, "tidy_data_final.txt", row.names = FALSE)
Code book for tidy_data_final.txt
The dataset contains 180 rows and 68 columns. Each row represents one participant performing one activity.
- Subject is the participant ID, from 1 to 30.
- Activity is one of six labels: WALKING, WALKING_UPSTAIRS, WALKING_DOWNSTAIRS, SITTING, STANDING, or LAYING.
- The remaining 66 columns contain averages of the selected UCI HAR features for each participant and activity. The script keeps features marked mean() or std() in the original dataset. The source features are normalized, so the values are unitless.
Column names describe the signal and statistic. Time and Frequency identify the signal domain. Acceleration and Gyroscope identify the type of measurement. X, Y, or Z identifies the axis where applicable. For example, TimeBodyAccelerationMeanX is the average of the time-domain body acceleration mean feature on the X axis for that participant and activity.

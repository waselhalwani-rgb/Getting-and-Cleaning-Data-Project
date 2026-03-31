# CodeBook

## Dataset
Data originates from the UCI HAR Dataset.

## Variables

### subject
Participant ID from 1 to 30.

### activity
Activity performed, one of:
- Walking  
- Walking Upstairs  
- Walking Downstairs  
- Sitting  
- Standing  
- Laying  

### Measurement Variables
All measurements represent:

- Time / Frequency domain signals  
- Accelerometer / Gyroscope  
- Mean or Std deviation  

Examples:
- TimeBodyAccelerometerMeanX  
- TimeBodyAccelerometerStdY  
- FrequencyBodyGyroscopeMeanZ  

## Transformations
1. Merged training and test data  
2. Extracted only mean() and std() variables  
3. Replaced activity IDs with descriptive names  
4. Cleaned variable names for readability  
5. Created tidy dataset of averages per subject and activity  

## Output
`t_idy_dataset.txt`
``
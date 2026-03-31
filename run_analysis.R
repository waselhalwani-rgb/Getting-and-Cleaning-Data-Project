library(dplyr)

# 1. تحميل البيانات
path <- "UCI HAR Dataset"

features <- read.table(file.path(path, "features.txt"))
activities <- read.table(file.path(path, "activity_labels.txt"),
                         col.names = c("activity_id", "activity"))

subject_train <- read.table(file.path(path, "train", "subject_train.txt"),
                            col.names = "subject")
x_train <- read.table(file.path(path, "train", "X_train.txt"))
y_train <- read.table(file.path(path, "train", "y_train.txt"),
                      col.names = "activity_id")

subject_test <- read.table(file.path(path, "test", "subject_test.txt"),
                           col.names = "subject")
x_test <- read.table(file.path(path, "test", "X_test.txt"))
y_test <- read.table(file.path(path, "test", "y_test.txt"),
                     col.names = "activity_id")

# 2. دمج بيانات التدريب والاختبار
X <- rbind(x_train, x_test)
Y <- rbind(y_train, y_test)
Subject <- rbind(subject_train, subject_test)

colnames(X) <- features$V2
data <- cbind(Subject, Y, X)

# 3. اختيار متغيرات mean() و std()
mean_std <- grep("mean\\(\\)|std\\(\\)", features$V2, value = TRUE)

selected_data <- data %>% 
  select(subject, activity_id, all_of(mean_std))

# 4. استبدال أرقام النشاط بالأسماء
selected_data <- merge(selected_data, activities,
                       by = "activity_id")

selected_data <- selected_data %>%
  select(subject, activity, everything(), -activity_id)

# 5. تنظيف أسماء المتغيرات
names(selected_data) <- gsub("^t", "Time", names(selected_data))
names(selected_data) <- gsub("^f", "Frequency", names(selected_data))
names(selected_data) <- gsub("Acc", "Accelerometer", names(selected_data))
names(selected_data) <- gsub("Gyro", "Gyroscope", names(selected_data))
names(selected_data) <- gsub("Mag", "Magnitude", names(selected_data))
names(selected_data) <- gsub("BodyBody", "Body", names(selected_data))
names(selected_data) <- gsub("-mean\\(\\)", "Mean", names(selected_data))
names(selected_data) <- gsub("-std\\(\\)", "Std", names(selected_data))
names(selected_data) <- gsub("-", "", names(selected_data))

# 6. إنشاء مجموعة البيانات النهائية (tidy data)
tidy_data <- selected_data %>%
  group_by(subject, activity) %>%
  summarise_all(mean)

# 7. حفظ الملف النهائي
write.table(tidy_data, "tidy_dataset.txt", row.names = FALSE)
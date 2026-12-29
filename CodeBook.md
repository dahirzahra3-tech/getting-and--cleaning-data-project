# CodeBook

## Source
Human Activity Recognition Using Smartphones (UCI).
30 people did 6 activities while wearing a Samsung Galaxy S.

## Cleaning steps
1. Merged the training and test sets.
2. Kept only mean() and std() measurements.
3. Replaced activity numbers with names.
4. Made the variable names descriptive.
5. Averaged each variable per subject and activity.

## Data set
tidy_data.txt has 180 rows and 68 columns.

## Variables
- subject: person ID (1 to 30)
- activity: WALKING, WALKING_UPSTAIRS, WALKING_DOWNSTAIRS,
  SITTING, STANDING, LAYING

The other 66 columns are averages. Each name is a signal,
then Mean or Std, then an axis (X, Y, Z) where listed.

Signals with X, Y and Z:
- TimeBodyAccelerometer
- TimeGravityAccelerometer
- TimeBodyAccelerometerJerk
- TimeBodyGyroscope
- TimeBodyGyroscopeJerk
- FrequencyBodyAccelerometer
- FrequencyBodyAccelerometerJerk
- FrequencyBodyGyroscope

Signals without an axis:
- TimeBodyAccelerometerMagnitude
- TimeGravityAccelerometerMagnitude
- TimeBodyAccelerometerJerkMagnitude
- TimeBodyGyroscopeMagnitude
- TimeBodyGyroscopeJerkMagnitude
- FrequencyBodyAccelerometerMagnitude
- FrequencyBodyAccelerometerJerkMagnitude
- FrequencyBodyGyroscopeMagnitude
- FrequencyBodyGyroscopeJerkMagnitude

## Units
Values were normalised to between -1 and 1, so they have no units.

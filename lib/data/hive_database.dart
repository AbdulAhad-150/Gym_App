// import 'package:hive/hive.dart';
// import 'package:fitness_tracking_app/datetime/date_time.dart';
// import 'package:fitness_tracking_app/models/workout.dart';
// import 'package:fitness_tracking_app/models/exercise.dart' hide Exercise;

// class HiveDatabase {
//   final _myBox = Hive.box("workout_database1");

//   // original method name kept for compatibility
//   bool previousDtaExists() {
//     if (_myBox.isEmpty) {
//       _myBox.put("START_DATE", todaysDateYYYYMMDD());
//       return false;
//     } else {
//       return true;
//     }
//   }

//   String getStartDate() {
//     return _myBox.get("START_DATE", defaultValue:todaysDateYYYYMMDD());
//   }

//   void saveToDtabase(List<Workout> workouts) {
//     final workoutList = convertObjectToWorkoutList(workouts);
//     final exerciseList = converObjectToExerciseList(workouts);

//     if (exerciseCompleted(workouts)) {
//       _myBox.put("COMPLETION_STATUS_${todaysDateYYYYMMDD()}", 1);
//     } else {
//       _myBox.put("COMPLETION_STATUS_${todaysDateYYYYMMDD()}", 0);
//     }

//     _myBox.put("WORKOUTS", workoutList);
//     _myBox.put("EXERCISES", exerciseList);
//   }

//   List<Workout> readFromDatabase() {
//     List<Workout> mySavedWorkouts = [];
//     final List<String> workoutNames = (_myBox.get("WORKOUTS") ?? [])
//         .cast<String>();
//     final List<dynamic> exerciseDetails = (_myBox.get("EXERCISES") ?? []);

//     for (int i = 0; i < workoutNames.length; i++) {
//       List<Exercise> exercisesInEachWorkout = [];
//       for (int j = 0; j < exerciseDetails[i].length; j++) {
//         exercisesInEachWorkout.add(
//           Exercise(
//             name: exerciseDetails[i][j][0],
//             weight: exerciseDetails[i][j][1],
//             reps: exerciseDetails[i][j][2],
//             sets: exerciseDetails[i][j][3],
//             isCompleted: exerciseDetails[i][j][4] == "true",
//           ),
//         );
//       }
//       mySavedWorkouts.add(
//         Workout(name: workoutNames[i], exercises: exercisesInEachWorkout),
//       );
//     }
//     return mySavedWorkouts;
//   }

//   bool exerciseCompleted(List<Workout> workouts) {
//     for (var workout in workouts) {
//       for (var exercise in workout.exercises) {
//         if (exercise.isCompleted) return true;
//       }
//     }
//     return false;
//   }

//   int getCompletionStatus(String yyyymmdd) {
//     return _myBox.get("COMPLETION_STATUS_$yyyymmdd") ?? 0;
//   }

//   /// Helper for migration: returns all completion statuses as { 'yyyyMMdd' : 0|1 }
//   Map<String, int> getAllCompletionStatuses() {
//     final result = <String, int>{};
//     for (final key in _myBox.keys) {
//       if (key is String && key.startsWith("COMPLETION_STATUS_")) {
//         final date = key.replaceFirst("COMPLETION_STATUS_", "");
//         result[date] = _myBox.get(key) ?? 0;
//       }
//     }
//     return result;
//   }

//   void clearAllDataOnce() {
//     _myBox.clear();
//   }
// }

// // helpers (unchanged)
// List<String> convertObjectToWorkoutList(List<Workout> workouts) {
//   final list = <String>[];
//   for (final w in workouts) {
//     list.add(w.name);
//   }
//   return list;
// }// List<List<List<String>>> converObjectToExerciseList(List<Workout> workouts) {
//   final exerciseList = <List<List<String>>>[];
//   for (final w in workouts) {
//     final individualWorkout = <List<String>>[];
//     for (final ex in w.exercises) {
//       individualWorkout.add([
//         ex.name,
//         ex.weight,
//         ex.reps,
//         ex.sets,
//         ex.isCompleted.toString(),
//       ]);
//     }
//     exerciseList.add(individualWorkout);
//   }
//   return exerciseList;
// }

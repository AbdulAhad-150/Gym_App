import 'package:fitness_tracking_app/data/firestore_database_service.dart';
import 'package:flutter/foundation.dart';
// import 'package:fitness_tracking_app/data/hive_database.dart';
import 'package:fitness_tracking_app/models/workout.dart';
import 'package:fitness_tracking_app/models/exercise.dart' hide Exercise;
import 'package:fitness_tracking_app/datetime/date_time.dart';

class WorkoutData extends ChangeNotifier {
  final FirestoreDatabaseService db;
  List<Workout> workoutList = [];
  Map<DateTime, int> heatMapDataSets = {};
  String startDate = todaysDateYYYYMMDD();

  WorkoutData(String uid) : db = FirestoreDatabaseService(uid) {
    _init();
  }
  Future<void> _init() async {
    if (!await db.previousDataExists()) {
      workoutList = [];
      await db.saveWorkouts(workoutList);
    } else {
      workoutList = await db.readWorkouts();
    }
    startDate = await db.getStartDate();
    await loadHeatMap();
  }

  void save() async {
    await db.saveWorkouts(workoutList);
    notifyListeners();
  }

  // ---- Workouts ----
  List<Workout> getWorkoutList() {
    return workoutList;
  }

  void addWorkout(String name) {
    workoutList.add(Workout(name: name, exercises: []));
    save();
  }

  void deleteWorkout(String workoutName) {
    workoutList.removeWhere((workoutList) => workoutList.name == workoutName);
    save();
  }

  // ---- Exercises ----
  void addExercise(
    String workoutName,
    String exerciseName,
    String weight,
    String reps,
    String sets,
  ) {
    final workout = getRelevantWorkout(workoutName);
    if (workout == null) return;

    workout.exercises.add(
      Exercise(name: exerciseName, weight: weight, reps: reps, sets: sets),
    );

    save();
  }

  void deleteExercise(String workoutName, String exerciseName) {
    final workout = getRelevantWorkout(workoutName);
    workout?.exercises.removeWhere((e) => e.name == exerciseName);
    save();
  }

  void checkOffExercise(String workoutName, String exerciseName) {
    final exercise = getRelevantExercise(workoutName, exerciseName);
    if (exercise == null) return;

    exercise.isCompleted = !exercise.isCompleted;
    save();
    loadHeatMap();
  }

  // ---- Helpers ----
  Workout? getRelevantWorkout(String workoutName) {
    try {
      return workoutList.firstWhere((w) => w.name == workoutName);
    } catch (_) {
      return null;
    }
  }

  Exercise? getRelevantExercise(String workoutName, String exerciseName) {
    final workout = getRelevantWorkout(workoutName);
    if (workout == null) return null;
    try {
      return workout.exercises.firstWhere((e) => e.name == exerciseName);
    } catch (_) {
      return null;
    }
  }

  int numberOfExercisesInWorkout(String workoutName) {
    return getRelevantWorkout(workoutName)?.exercises.length ?? 0;
  }

  String getStartDate() => startDate;

  bool exerciseCompleted() {
    for (var workout in workoutList) {
      for (var exercise in workout.exercises) {
        if (exercise.isCompleted) return true;
      }
    }
    return false;
  }

  // ---- Persistence ----
  // void save() {
  //   db.saveToDtabase(workoutList);
  //   notifyListeners();
  // }

  Future<void> loadHeatMap() async {
    final allStatus = await db.getAllCompletionStatuses();
    heatMapDataSets = {};

    for (var dateString in allStatus.keys) {
      final year = int.parse(dateString.substring(0, 4));
      final month = int.parse(dateString.substring(4, 6));
      final day = int.parse(dateString.substring(6, 8));
      final value = allStatus[dateString]!;
      heatMapDataSets[DateTime(year, month, day)] = value;
    }

    notifyListeners();
  }
}




// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/foundation.dart';
// import '../models/workout.dart';
// import '../models/exercise.dart';
// import 'firestore_database_service.dart';

// class WorkoutData extends ChangeNotifier {
//   late final FirestoreDatabaseService _db;
//   List<Workout> workoutList = [];

//   WorkoutData() {
//     // Get the current logged-in user's UID
//     final String uid = FirebaseAuth.instance.currentUser!.uid;
//     _db = FirestoreDatabaseService(uid: uid);
//   }

//   // Load workouts from Firestore
//   Future<void> loadWorkouts() async {
//     try {
//       workoutList = await _db.getWorkouts();
//       notifyListeners();
//     } catch (e) {
//       if (kDebugMode) {
//         print("Error loading workouts: $e");
//       }
//     }
//   }

//   // Add a new workout
//   Future<void> addWorkout(String name) async {
//     try {
//       final newWorkout = Workout(name: name, exercises: []);
//       await _db.addWorkout(newWorkout);
//       workoutList.add(newWorkout);
//       notifyListeners();
//     } catch (e) {
//       if (kDebugMode) {
//         print("Error adding workout: $e");
//       }
//     }
//   }

//   // Delete a workout
//   Future<void> deleteWorkout(String workoutId) async {
//     try {
//       await _db.deleteWorkout(workoutId);
//       workoutList.removeWhere((w) => w.id == workoutId);
//       notifyListeners();
//     } catch (e) {
//       if (kDebugMode) {
//         print("Error deleting workout: $e");
//       }
//     }
//   }

//   // Add exercise to a workout
//   Future<void> addExercise(String workoutId, Exercise exercise, String weight, String reps, String sets) async {
//     try {
//       await _db.addExercise(workoutId, exercise);
//       final workout = workoutList.firstWhere((w) => w.id == workoutId);
//       workout.exercises.add(exercise);
//       notifyListeners();
//     } catch (e) {
//       if (kDebugMode) {
//         print("Error adding exercise: $e");
//       }
//     }
//   }

//   // Toggle exercise completion
//   Future<void> toggleExercise(
//       String workoutId, String exerciseName, bool isCompleted) async {
//     try {
//       await _db.toggleExercise(workoutId, exerciseName, isCompleted);
//       final workout = workoutList.firstWhere((w) => w.id == workoutId);
//       final exercise =
//           workout.exercises.firstWhere((ex) => ex.name == exerciseName);
//       exercise.isCompleted = isCompleted;
//       notifyListeners();
//     } catch (e) {
//       if (kDebugMode) {
//         print("Error toggling exercise: $e");
//       }
//     }
//   }

//   Future<void> checkOffExercise(String workoutId, Exercise exerciseToUpdate) async {}
// }

// import 'package:fitness_tracking_app/data/hive_database.dart';
// import 'package:fitness_tracking_app/models/exercise.dart';
// import 'package:fitness_tracking_app/models/workout.dart';
// import 'package:flutter/foundation.dart';

// class WorkoutData extends ChangeNotifier {
//   // final db = HiveDatabase();

//   /*

//       WORKOUT DATA STRUCTURE

//       - This overall list contains the different workouts
//       - Each workout has a name, and list of exercises

//   */

//   List<Workout> workoutList = [
//     //  default workout
//     Workout(
//       name: "Upper Body",
//       exercises: [
//         Exercise(name: "Bicep Curls", weight: "10", reps: "10", sets: "3"),
//       ],
//     ),
//     Workout(
//       name: "Lower Body",
//       exercises: [
//         Exercise(name: "Squarts", weight: "10", reps: "10", sets: "3"),
//       ],
//     ),
//   ];

//   //  if thereare workouts already in database, then get that workout list

//   // void initializeWorkoutList() {
//   //   if (db.previousDtaExists()) {
//   //     workoutList = db.readFromDatabase();
//   //   }
//   //   // otherwise use default workouts
//   //   else {
//   //     db.saveToDtabase(workoutList);
//   //   }
//   // }

//   //  get the list of workouts
//   List<Workout> getWorkoutList() {
//     return workoutList;
//   }

//   //  get length of a given workout
//   int numberOfExercisesInWorkout(String workoutName) {
//     Workout relevantWorkout = getRelevantWorkout(workoutName);

//     return relevantWorkout.exercises.length;
//   }

//   //  add a workout
//   void addWorkout(String name) {
//     //  add a new workout with a blank list of exercises
//     workoutList.add(Workout(name: name, exercises: []));

//     notifyListeners();
//     // //  save to database
//     // db.saveToDtabase(workoutList);
//   }

//   //  add an exercise to a workout
//   void addExercise(
//     String workoutName,
//     String exerciseName,
//     String weight,
//     String reps,
//     String sets,
//   ) {
//     //  find the revalent workout
//     Workout relevantWorkout = getRelevantWorkout(workoutName);

//     relevantWorkout.exercises.add(
//       Exercise(name: exerciseName, weight: weight, reps: reps, sets: sets),
//     );
//     notifyListeners();
//   }

//   //  check off exercise
//   void checkOffExercise(String workoutName, String exerciseName) {
//     //  find the revalent workout
//     Exercise relevantExercise = getRelevantExercise(workoutName, exerciseName);

//     //  check off boolean to show user completed the exercise
//     relevantExercise.isCompleted = !relevantExercise.isCompleted;

//     notifyListeners();
//     //  save to database
//     // db.saveToDtabase(workoutList);
//   }

//   //  return relevant workout object, given a workout name
//   Workout getRelevantWorkout(String workoutName) {
//     Workout relevantWorkout = workoutList.firstWhere(
//       (workout) => workout.name == workoutName,
//     );
//     return relevantWorkout;
//   }

//   //  return relevant exercise object, given a workout name + exercise name
//   Exercise getRelevantExercise(String workoutName, String exerciseName) {
//     //  find relevant workout first
//     Workout relevantWorkout = getRelevantWorkout(workoutName);

//     //  then find the relevant exercise in that workout
//     Exercise relevantExercise = relevantWorkout.exercises.firstWhere(
//       (exercise) => exercise.name == exerciseName,
//     );

//     return relevantExercise;
//   }

  // // Delete workout (LOCAL ONLY)
  // void deleteWorkout(String workoutName) {
  //   workoutList.removeWhere((workout) => workout.name == workoutName);
  //   notifyListeners();
  // }

// }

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

  // void save() async {
  //   await db.saveWorkouts(workoutList);
  //   notifyListeners();
  // }
  Future<void> save() async {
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

  // void deleteExercise(String workoutName, String exerciseName) {
  //   final workout = getRelevantWorkout(workoutName);
  //   workout?.exercises.removeWhere((e) => e.name == exerciseName);
  //   save();
  // }
  Future<void> deleteExercise(String workoutName, String exerciseName) async {
    final workout = getRelevantWorkout(workoutName);
    workout?.exercises.removeWhere((e) => e.name == exerciseName);
    await save();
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

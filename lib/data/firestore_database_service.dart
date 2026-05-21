import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fitness_tracking_app/datetime/date_time.dart';
import 'package:fitness_tracking_app/models/workout.dart';
import 'package:fitness_tracking_app/models/exercise.dart' hide Exercise;

class FirestoreDatabaseService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final String uid;

  FirestoreDatabaseService(this.uid);

  // ---- Start Date ----
  Future<bool> previousDataExists() async {
    final doc = await _db
        .collection("users")
        .doc(uid)
        .collection("metadata")
        .doc("appData")
        .get();
    if (!doc.exists) {
      await _db
          .collection("users")
          .doc(uid)
          .collection("metadata")
          .doc("appData")
          .set({"startDate": todaysDateYYYYMMDD()});
      return false;
    }
    return true;
  }

  Future<String> getStartDate() async {
    final doc = await _db
        .collection("users")
        .doc(uid)
        .collection("metadata")
        .doc("appData")
        .get();
    return doc.data()?["startDate"] ?? todaysDateYYYYMMDD();
  }

  // ---- Workouts ----
  Future<void> saveWorkouts(List<Workout> workouts) async {
    final batch = _db.batch();
    final col = _db.collection("users").doc(uid).collection("workouts");

    // clear old
    final oldDocs = await col.get();
    for (final doc in oldDocs.docs) {
      batch.delete(doc.reference);
    }

    // save new
    for (final workout in workouts) {
      final docRef = col.doc(workout.name);
      batch.set(docRef, {
        "name": workout.name,
        "exercises": workout.exercises
            .map(
              (e) => {
                "name": e.name,
                "weight": e.weight,
                "reps": e.reps,
                "sets": e.sets,
                "isCompleted": e.isCompleted,
              },
            )
            .toList(),
      });
    }

    // save completion status
    final completed = workouts.any(
      (w) => w.exercises.any((e) => e.isCompleted),
    );
    final statusDoc = _db
        .collection("users")
        .doc(uid)
        .collection("completionStatus")
        .doc(todaysDateYYYYMMDD());
    batch.set(statusDoc, {"status": completed ? 1 : 0});

    await batch.commit();
  }

  Future<List<Workout>> readWorkouts() async {
    final col = await _db
        .collection("users")
        .doc(uid)
        .collection("workouts")
        .get();
    return col.docs.map((doc) {
      final data = doc.data();
      final exercises = (data["exercises"] as List<dynamic>).map((e) {
        return Exercise(
          name: e["name"],
          weight: e["weight"],
          reps: e["reps"],
          sets: e["sets"],
          isCompleted: e["isCompleted"] ?? false,
        );
      }).toList();
      return Workout(name: data["name"], exercises: exercises);
    }).toList();
  }

  // ---- Completion Status ----
  Future<int> getCompletionStatus(String yyyymmdd) async {
    final doc = await _db
        .collection("users")
        .doc(uid)
        .collection("completionStatus")
        .doc(yyyymmdd)
        .get();
    return doc.data()?["status"] ?? 0;
  }

  Future<Map<String, int>> getAllCompletionStatuses() async {
    final col = await _db
        .collection("users")
        .doc(uid)
        .collection("completionStatus")
        .get();
    final result = <String, int>{};
    for (final doc in col.docs) {
      result[doc.id] = doc.data()["status"] ?? 0;
    }
    return result;
  }
}

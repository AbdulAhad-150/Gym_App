// // data/firestore_service.dart
// import 'package:cloud_firestore/cloud_firestore.dart';
// import '../models/workout.dart';
// import '../models/exercise.dart';

// class FirestoreService {
//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;

//   // Add a new workout
//   Future<void> addWorkout(Workout workout) {
//     return _firestore.collection('workouts').add(workout.toFirestore());
//   }

//   // Get all workouts as a stream
//   Stream<List<Workout>> getWorkouts() {
//     return _firestore.collection('workouts').snapshots().map((snapshot) {
//       return snapshot.docs.map((doc) => Workout.fromFirestore(doc)).toList();
//     });
//   }

//   // Update a workout document
//   Future<void> updateWorkout(Workout workout) {
//     return _firestore
//         .collection('workouts')
//         .doc(workout.id)
//         .update(workout.toFirestore());
//   }

//   // Delete a workout
//   Future<void> deleteWorkout(String workoutId) {
//     return _firestore.collection('workouts').doc(workoutId).delete();
//   }
// }
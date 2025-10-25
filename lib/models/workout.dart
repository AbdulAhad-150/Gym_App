import 'package:cloud_firestore/cloud_firestore.dart';
import 'exercise.dart';

class Workout {
  String id;
  String name;
  List<Exercise> exercises;

  Workout({this.id = '', required this.name, required this.exercises});

  factory Workout.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Workout(
      id: doc.id,
      name: data['name'],
      exercises: (data['exercises'] as List<dynamic>)
          .map((e) => Exercise.fromFirestore(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'exercises': exercises.map((e) => e.toFirestore()).toList(),
    };
  }
}

// models/exercise.dart
class Exercise {
  String name;
  String weight;
  String reps;
  String sets;
  bool isCompleted;

  Exercise({
    required this.name,
    required this.weight,
    required this.reps,
    required this.sets,
    this.isCompleted = false,
  });

  factory Exercise.fromFirestore(Map<String, dynamic> data) {
    return Exercise(
      name: data['name'],
      weight: data['weight'],
      reps: data['reps'],
      sets: data['sets'],
      isCompleted: data['isCompleted'] ?? false,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'weight': weight,
      'reps': reps,
      'sets': sets,
      'isCompleted': isCompleted,
    };
  }
}
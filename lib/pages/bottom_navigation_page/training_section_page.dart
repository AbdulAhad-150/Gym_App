import 'package:flutter/material.dart';
import 'package:flutter/material.dart';

class TrainingGuide {
  final String title;
  final String description;
  final List<String> exercises;

  TrainingGuide({
    required this.title,
    required this.description,
    required this.exercises,
  });
}

final List<TrainingGuide> trainingGuides = [
  TrainingGuide(
    title: "Upper Body",
    description: "Focus on chest, shoulders, triceps, biceps and back.",
    exercises: [
      "Push Ups",
      "Pull Ups",
      "Bench Press",
      "Shoulder Press",
      "Bicep Curls",
      "Tricep Dips",
    ],
  ),
  TrainingGuide(
    title: "Lower Body",
    description: "Strengthen quads, hamstrings, glutes, and calves.",
    exercises: ["Squats", "Lunges", "Deadlifts", "Leg Press", "Calf Raises"],
  ),
  TrainingGuide(
    title: "Core / Abs",
    description: "Train your abdominal muscles for stability and strength.",
    exercises: ["Plank", "Crunches", "Russian Twists", "Leg Raises"],
  ),
];

class TrainingSectionPage extends StatefulWidget {
  const TrainingSectionPage({super.key});

  @override
  State<TrainingSectionPage> createState() => _TrainingSectionPageState();
}

class _TrainingSectionPageState extends State<TrainingSectionPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5), // Light Gray background
      appBar: AppBar(
        title: const Text("Training Section"),
        centerTitle: true,
        backgroundColor: const Color(0xFF1E88E5), // Blue primary
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView.builder(
        itemCount: trainingGuides.length,
        itemBuilder: (context, index) {
          final guide = trainingGuides[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            elevation: 4,
            child: ExpansionTile(
              tilePadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 10,
              ),
              iconColor: const Color(0xFF43A047), // Green secondary
              collapsedIconColor: const Color(0xFF1E88E5),
              title: Text(
                guide.title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E88E5), // Blue primary
                ),
              ),
              subtitle: Text(
                guide.description,
                style: const TextStyle(color: Colors.black54),
              ),
              children: guide.exercises.map((exercise) {
                return ListTile(
                  leading: const Icon(
                    Icons.fitness_center,
                    color: Color(0xFF43A047),
                  ), // Green
                  title: Text(
                    exercise,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              }).toList(),
            ),
          );
        },
      ),
    );
  }
}

// class TrainingGuide {
//   final String title;
//   final String description;
//   final List<String> exercises;

//   TrainingGuide({
//     required this.title,
//     required this.description,
//     required this.exercises,
//   });
// }

// final List<TrainingGuide> trainingGuides = [
//   TrainingGuide(
//     title: "Upper Body",
//     description: "Focus on chest, shoulders, triceps, biceps and back.",
//     exercises: [
//       "Push Ups",
//       "Pull Ups",
//       "Bench Press",
//       "Shoulder Press",
//       "Bicep Curls",
//       "Tricep Dips",
//     ],
//   ),
//   TrainingGuide(
//     title: "Lower Body",
//     description: "Strengthen quads, hamstrings, glutes, and calves.",
//     exercises: ["Squats", "Lunges", "Deadlifts", "Leg Press", "Calf Raises"],
//   ),
//   TrainingGuide(
//     title: "Core / Abs",
//     description: "Train your abdominal muscles for stability and strength.",
//     exercises: ["Plank", "Crunches", "Russian Twists", "Leg Raises"],
//   ),
// ];

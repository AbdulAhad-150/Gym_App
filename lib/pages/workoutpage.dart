// import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fitness_tracking_app/components/exercise_tile.dart';
import 'package:fitness_tracking_app/data/workout_data.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// import '../models/workout.dart';
// import '../models/exercise.dart';

class WorkoutPage extends StatefulWidget {
  // final String workoutId;
  final String workoutName;

  const WorkoutPage({
    super.key,
    // required this.workoutId,
    required this.workoutName,
    required String workoutId,
  });

  @override
  State<WorkoutPage> createState() => _WorkoutPageState();
}

class _WorkoutPageState extends State<WorkoutPage> {
  //  checkbox was tapped
  void onCheckBoxChanged(String workoutName, String exerciseName) {
    Provider.of<WorkoutData>(
      context,
      listen: false,
    ).checkOffExercise(workoutName, exerciseName);
  }

  final exerciseNameController = TextEditingController();
  final weightController = TextEditingController();
  final repsController = TextEditingController();
  final setsController = TextEditingController();

  void createNewExercise() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Add New Exercise"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: exerciseNameController,
              decoration: const InputDecoration(labelText: "Exercise Name"),
              keyboardType: TextInputType.name,
            ),
            TextField(
              controller: weightController,
              decoration: const InputDecoration(labelText: "Weight (kg)"),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: repsController,
              decoration: const InputDecoration(labelText: "Reps"),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: setsController,
              decoration: const InputDecoration(labelText: "Sets"),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: cancel, child: const Text("Cancel")),
          ElevatedButton(onPressed: save, child: const Text("Save")),
        ],
      ),
    );
  }

  //  save function
  void save() async {
    final newExercise = exerciseNameController.text.trim();
    final weight = weightController.text.trim();
    final reps = repsController.text.trim();
    final sets = setsController.text.trim();

    if (newExercise.isNotEmpty &&
        weight.isNotEmpty &&
        reps.isNotEmpty &&
        sets.isNotEmpty) {
      final workoutData = Provider.of<WorkoutData>(context, listen: false);
      workoutData.addExercise(
        widget.workoutName,
        newExercise,
        weight,
        reps,
        sets,
      );
    }
    // print("save is working");

    Navigator.pop(context);
    clearControllers();
  }

  void cancel() {
    Navigator.pop(context);
    clearControllers();
  }

  void clearControllers() {
    exerciseNameController.clear();
    weightController.clear();
    repsController.clear();
    setsController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<WorkoutData>(
      builder: (context, value, child) => Scaffold(
        backgroundColor: const Color(0xFFF5F5F5),
        appBar: AppBar(
          backgroundColor: Color(0xFF1E88E5),
          toolbarHeight: 50,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
          ),
          title: Text(
            widget.workoutName,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 1,
            ),
          ),
        ),

        floatingActionButton: FloatingActionButton(
          backgroundColor: Color(0xFF43A047),
          onPressed: createNewExercise,
          child: Icon(Icons.add, color: Colors.white),
        ),
        body: Container(
          margin: const EdgeInsets.symmetric(horizontal: 2, vertical: 10),
          child: ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: value.numberOfExercisesInWorkout(widget.workoutName),
            itemBuilder: (context, index) => ExerciseTile(
              exerciseName: value
                  .getRelevantWorkout(widget.workoutName)!
                  .exercises[index]
                  .name,
              weight: value
                  .getRelevantWorkout(widget.workoutName)!
                  .exercises[index]
                  .weight,
              reps: value
                  .getRelevantWorkout(widget.workoutName)!
                  .exercises[index]
                  .reps,
              sets: value
                  .getRelevantWorkout(widget.workoutName)!
                  .exercises[index]
                  .sets,
              isCompleted: value
                  .getRelevantWorkout(widget.workoutName)!
                  .exercises[index]
                  .isCompleted,
              onCheckChanged: (p0) => onCheckBoxChanged(
                widget.workoutName,
                value
                    .getRelevantWorkout(widget.workoutName)!
                    .exercises[index]
                    .name,
              ),
            ),
          ),
        ),
      ),
    );
  }
}


// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:fitness_tracking_app/components/exercise_tile.dart';
// import 'package:fitness_tracking_app/data/workout_data.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../models/workout.dart';
// import '../models/exercise.dart';

// class WorkoutPage extends StatefulWidget {
//   // final String workoutId;
//   final String workoutName;

//   const WorkoutPage({
//     super.key,
//     // required this.workoutId,
//     required this.workoutName,
//   });

//   @override
//   State<WorkoutPage> createState() => _WorkoutPageState();
// }

// class _WorkoutPageState extends State<WorkoutPage> {
//   final exerciseNameController = TextEditingController();
//   final weightController = TextEditingController();
//   final repsController = TextEditingController();
//   final setsController = TextEditingController();

//   void onCheckBoxChanged(Exercise exerciseToUpdate) async {
//     final workoutData = Provider.of<WorkoutData>(context, listen: false);
//     workoutData.checkOffExercise(widget.workoutId, exerciseToUpdate as String);
//   }

  // void createNewExercise() {
  //   showDialog(
  //     context: context,
  //     builder: (context) => AlertDialog(
  //       title: const Text("Add New Exercise"),
  //       content: Column(
  //         mainAxisSize: MainAxisSize.min,
  //         children: [
  //           TextField(
  //             controller: exerciseNameController,
  //             decoration: const InputDecoration(labelText: "Exercise Name"),
  //           ),
  //           TextField(
  //             controller: weightController,
  //             decoration: const InputDecoration(labelText: "Weight (kg)"),
  //             keyboardType: TextInputType.number,
  //           ),
  //           TextField(
  //             controller: repsController,
  //             decoration: const InputDecoration(labelText: "Reps"),
  //             keyboardType: TextInputType.number,
  //           ),
  //           TextField(
  //             controller: setsController,
  //             decoration: const InputDecoration(labelText: "Sets"),
  //             keyboardType: TextInputType.number,
  //           ),
  //         ],
  //       ),
  //       actions: [
  //         TextButton(onPressed: cancel, child: const Text("Cancel")),
  //         ElevatedButton(onPressed: save, child: const Text("Save")),
  //       ],
  //     ),
  //   );
  // }

//   void save() async {
//     final exerciseName = exerciseNameController.text.trim();
//     final weight = weightController.text.trim();
//     final reps = repsController.text.trim();
//     final sets = setsController.text.trim();

//     if (exerciseName.isNotEmpty &&
//         weight.isNotEmpty &&
//         reps.isNotEmpty &&
//         sets.isNotEmpty) {
//       final workoutData = Provider.of<WorkoutData>(context, listen: false);
//       workoutData.addExercise(
//         widget.workoutId,
//         exerciseName as String,
//         weight,
//         reps,
//         sets,
//       );
//     }

//     Navigator.pop(context);
//     clearControllers();
//   }

//   void cancel() {
//     Navigator.pop(context);
//     clearControllers();
//   }

//   void clearControllers() {
//     exerciseNameController.clear();
//     weightController.clear();
//     repsController.clear();
//     setsController.clear();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return StreamBuilder<DocumentSnapshot>(
//       stream: FirebaseFirestore.instance
//           .collection('workouts')
//           .doc(widget.workoutId)
//           .snapshots(),
//       builder: (context, snapshot) {
//         if (snapshot.hasError) {
//           return const Center(child: Text('Something went wrong'));
//         }

//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return const Center(child: CircularProgressIndicator());
//         }

//         if (!snapshot.hasData || snapshot.data!.data() == null) {
//           return const Center(child: Text('Workout not found'));
//         }

//         final workout = Workout.fromFirestore(snapshot.data!);
//         final exercises = workout.exercises;

//         return Scaffold(
//           appBar: AppBar(title: Text(widget.workoutName)),
//           floatingActionButton: FloatingActionButton(
//             onPressed: createNewExercise,
//             child: const Icon(Icons.add),
//           ),
//           body: ListView.builder(
//             itemCount: exercises.length,
//             itemBuilder: (context, index) {
//               final exercise = exercises[index];
//               return ExerciseTile(
//                 exerciseName: exercise.name,
//                 weight: exercise.weight,
//                 reps: exercise.reps,
//                 sets: exercise.sets,
//                 isCompleted: exercise.isCompleted,
//                 onCheckChanged: (_) => onCheckBoxChanged(exercise),
//               );
//             },
//           ),
//         );
//       },
//     );
//   }
// }



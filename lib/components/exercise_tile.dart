// import 'package:fitness_tracking_app/models/exercise.dart';
import 'package:fitness_tracking_app/data/workout_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:provider/provider.dart';

class ExerciseTile extends StatelessWidget {
  final String workoutName; // ✅ add this
  final String exerciseName;
  final String weight;
  final String reps;
  final String sets;
  final bool isCompleted;
  final void Function(bool?)? onCheckChanged;
  final VoidCallback? onDeletePressed;

  ExerciseTile({
    super.key,
    required this.workoutName, // ✅ add this
    required this.exerciseName,
    required this.weight,
    required this.reps,
    required this.sets,
    required this.isCompleted,
    this.onCheckChanged,
    this.onDeletePressed,
  });

  // void _confirmDelete(BuildContext context, String exerciseName) {
  //   showDialog(
  //     context: context,
  //     builder: (context) => AlertDialog(
  //       title: const Text('Delete Exercise'),
  //       content: const Text('Are you sure you want to delete this exercise?'),
  //       actions: [
  //         TextButton(
  //           onPressed: () => Navigator.pop(context),
  //           child: const Text('Cancel'),
  //         ),
  //         TextButton(
  //           onPressed: () {
  //             // Access the WorkoutData provider
  //             final workoutData = Provider.of<WorkoutData>(
  //               context,
  //               listen: false,
  //             );
  //             // Call the deleteExercise method with the correct parameters
  //             workoutData.deleteExercise(workoutName, exerciseName);
  //             Navigator.pop(context);
  //           },
  //           child: const Text('Delete', style: TextStyle(color: Colors.red)),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  void _confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Exercise'),
        content: const Text('Are you sure you want to delete this exercise?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              final workoutData = Provider.of<WorkoutData>(
                context,
                listen: false,
              );
              await workoutData.deleteExercise(
                workoutName,
                exerciseName,
              ); // ✅ correct
              Navigator.pop(context);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 8,
        horizontal: 6,
      ), // ← moved here
      child: Slidable(
        endActionPane: ActionPane(
          extentRatio: 0.22,
          motion: const BehindMotion(),
          children: [
            SlidableAction(
              backgroundColor: Color(0xFFE53935),
              borderRadius: BorderRadius.circular(12),
              icon: Icons.delete,
              // removed label
              onPressed: (context) => _confirmDelete(context),
            ),
          ],
        ),
        child: Container(
          // margin removed from here ✅
          padding: const EdgeInsets.all(1),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: ListTile(
            title: Text(
              exerciseName,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 20,
                color: Color(0xFF1E88E5),
              ),
            ),
            subtitle: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Chip(
                  label: Text("$weight kg", overflow: TextOverflow.ellipsis),
                ),
                Chip(
                  label: Text("$reps reps", overflow: TextOverflow.ellipsis),
                ),
                Chip(
                  label: Text("$sets sets", overflow: TextOverflow.ellipsis),
                ),
              ],
            ),
            trailing: Checkbox(
              value: isCompleted,
              onChanged: onCheckChanged,
              activeColor: const Color(0xFF43A047),
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fitness_tracking_app/components/heat_map.dart';
import 'package:fitness_tracking_app/pages/bottom_navigation_page/profile_page.dart';
import 'package:fitness_tracking_app/pages/bottom_navigation_page/training_section_page.dart';
import 'package:fitness_tracking_app/pages/workoutpage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:provider/provider.dart';
import 'package:fitness_tracking_app/data/workout_data.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 1;

  void _navigateBottomBar(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  final newWorkoutNameController = TextEditingController();

  void createNewWorkout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Create new Workout"),
        content: TextField(
          controller: newWorkoutNameController,
          decoration: const InputDecoration(labelText: "Workout Name"),
        ),
        actions: [
          TextButton(onPressed: cancel, child: const Text("Cancel")),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1E88E5), // Blue
              foregroundColor: Colors.white,
            ),
            onPressed: save,
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  void save() {
    String newWorkoutName = newWorkoutNameController.text.trim();
    if (newWorkoutName.isEmpty) return;

    final workoutData = Provider.of<WorkoutData>(context, listen: false);
    workoutData.addWorkout(newWorkoutName);

    Navigator.pop(context);
    newWorkoutNameController.clear();
  }

  void cancel() {
    Navigator.pop(context);
    newWorkoutNameController.clear();
  }

  void delete(String workoutId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Workout'),
        content: const Text('Are you sure you want to delete this workout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              final workoutData = Provider.of<WorkoutData>(
                context,
                listen: false,
              );
              workoutData.deleteWorkout(workoutId);
              Navigator.pop(context);
              // Navigator.push(
              //   context,
              //   MaterialPageRoute(builder: (context) => HomePage()),
              // );
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void deleteExercise(String workoutName, String exerciseName) {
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
            onPressed: () {
              final workoutData = Provider.of<WorkoutData>(
                context,
                listen: false,
              );
              workoutData.deleteExercise(
                workoutName,
                exerciseName,
              ); // pass both
              Navigator.pop(context);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void goToWorkoutPage(String workoutId, String workoutName) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            WorkoutPage(workoutName: workoutName, workoutId: workoutId),
      ),
    );
  }

  final user = FirebaseAuth.instance.currentUser;

  Future<String?> _getUserName() async {
    if (user == null) return null;
    final doc = await FirebaseFirestore.instance
        .collection('users')
        .doc(user!.uid)
        .get();
    if (doc.exists) {
      return (doc.data() as Map<String, dynamic>?)?['full name'] as String?;
    } else {
      return null;
    }
  }

  // Workout list + heatmap content (Home Tab)
  Widget _buildHomeContent(WorkoutData value) {
    return value.workoutList.isEmpty
        ? const Center(
            child: Text(
              "No workouts added yet!",
              style: TextStyle(fontSize: 18, color: Colors.black54),
            ),
          )
        : ListView(
            children: [
              MyHeatMap(
                datasets: value.heatMapDataSets,
                startDateYYYYMMDD: value.getStartDate(),
              ),
              Container(
                margin: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: value.getWorkoutList().length,
                  itemBuilder: (context, index) {
                    final workout = value.getWorkoutList()[index];

                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 8,
                        horizontal: 6,
                      ),
                      child: Slidable(
                        endActionPane: ActionPane(
                          extentRatio: 0.22,
                          motion: const BehindMotion(),
                          children: [
                            SlidableAction(
                              backgroundColor: Color(0xFFE53935),
                              borderRadius: BorderRadius.circular(12),
                              icon: Icons.delete,
                              onPressed: (context) =>
                                  delete(workout.name), // FIXED
                            ),
                          ],
                        ),
                        child: Container(
                          // margin: const EdgeInsets.symmetric(
                          //   vertical: 20,
                          //   horizontal: 6,
                          // ),
                          padding: const EdgeInsets.all(12),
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
                            leading: const Icon(
                              Icons.fitness_center,
                              color: Color(0xFF43A047),
                            ), // Green accent
                            title: Text(
                              workout.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 18,
                                color: Color(0xFF1E88E5), // Blue primary
                              ),
                            ),
                            trailing: IconButton(
                              onPressed: () =>
                                  goToWorkoutPage(workout.id, workout.name),
                              icon: const Icon(
                                Icons.arrow_forward_ios,
                                color: Color(0xFF43A047), // Green
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<WorkoutData?>(
      builder: (context, value, child) {
        if (value == null) {
          return const Center(child: CircularProgressIndicator());
        }

        return Scaffold(
          backgroundColor: const Color(0xFFF5F5F5),
          appBar: _selectedIndex == 1
              ? AppBar(
                  backgroundColor: const Color(0xFF1E88E5),
                  elevation: 0,
                  centerTitle: true,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(
                      bottom: Radius.circular(20),
                    ),
                  ),
                  title: const Text(
                    'Workout App',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 1,
                    ),
                  ),
                )
              : null,
          floatingActionButton: _selectedIndex == 1
              ? FloatingActionButton(
                  backgroundColor: const Color(0xFF43A047),
                  onPressed: createNewWorkout,
                  child: const Icon(Icons.add, color: Colors.white),
                )
              : null,
          body: [
            const TrainingSectionPage(),
            _buildHomeContent(value), // now passes correctly
            const ProfilePage(),
          ][_selectedIndex],
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: _selectedIndex,
            onTap: _navigateBottomBar,
            type: BottomNavigationBarType.fixed,
            selectedItemColor: const Color(0xFF1E88E5),
            unselectedItemColor: Colors.grey,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.model_training),
                label: 'Training',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.home_filled),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person),
                label: 'Profile',
              ),
            ],
          ),
        );
      },
    );
  }
}

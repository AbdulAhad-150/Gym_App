// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:fitness_tracking_app/data/workout_data.dart';

// import 'package:flutter_slidable/flutter_slidable.dart';
// import 'package:fitness_tracking_app/components/heat_map.dart';
// import 'package:fitness_tracking_app/models/workout.dart';
// import 'package:fitness_tracking_app/pages/workoutpage.dart';

// class HomePage extends StatefulWidget {
//   const HomePage({super.key});

//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   final newWorkoutNameController = TextEditingController();

// void createNewWorkout() {
//   showDialog(
//     context: context,
//     builder: (context) => AlertDialog(
//       title: const Text("Create new Workout"),
//       content: TextField(controller: newWorkoutNameController),
//       actions: [
//         TextButton(onPressed: cancel, child: const Text("Cancel")),
//         TextButton(onPressed: save, child: const Text("Save")),
//       ],
//     ),
//   );
// }

// void save() {
//   String newWorkoutName = newWorkoutNameController.text.trim();
//   if (newWorkoutName.isEmpty) return;

//   final workoutData = Provider.of<WorkoutData>(context, listen: false);
//   workoutData.addWorkout(newWorkoutName);

//   Navigator.pop(context);
//   newWorkoutNameController.clear();
// }

//   void cancel() {
//     Navigator.pop(context);
//     newWorkoutNameController.clear();
//   }

//   void delete(String workoutId) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Delete Workout'),
//         content: const Text('Are you sure you want to delete this workout?'),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Cancel'),
//           ),
//           TextButton(
//             onPressed: () {
//               final workoutData = Provider.of<WorkoutData>(context, listen: false);
//               workoutData.deleteWorkout(workoutId);
//               Navigator.pop(context);
//             },
//             child: const Text('Delete', style: TextStyle(color: Colors.red)),
//           ),
//         ],
//       ),
//     );
//   }

//   void goToWorkoutPage(String workoutName, String workoutId) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => WorkoutPage(workoutName: workoutName, workoutId: workoutId),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final workoutData = Provider.of<WorkoutData>(context);

//     return Scaffold(
//       backgroundColor: const Color(0xFFD9D9D9),
//       floatingActionButton: FloatingActionButton(
//         onPressed: createNewWorkout,
//         child: const Icon(Icons.add),
//       ),
// body: workoutData.workoutList.isEmpty
//     ? const Center(child: Text("No workouts added yet!"))
//     : ListView(
//               children: [
//                 MyHeatMap(
//                   datasets: {},
//                   startDateYYYYMMDD: "2025-01-01",
//                 ),
//                 Container(
//                   margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//                   child: ListView.builder(
//                     shrinkWrap: true,
//                     physics: const NeverScrollableScrollPhysics(),
//                     itemCount: workoutData.workoutList.length,
//                     itemBuilder: (context, index) {
//                       final workout = workoutData.workoutList[index];

//                       return Slidable(
//                         endActionPane: ActionPane(
//                           motion: const BehindMotion(),
//                           children: [
//                             SlidableAction(
//                               backgroundColor: Colors.red,
//                               borderRadius: BorderRadius.circular(20),
//                               icon: Icons.delete,
//                               label: 'Delete',
//                               onPressed: (context) => delete(workout.id ?? ''),
//                             ),
//                           ],
//                         ),
//                         child: Container(
//                           margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
//                           padding: const EdgeInsets.all(12),
//                           decoration: BoxDecoration(
// color: const Color(0xFFB89AFD),
//                             borderRadius: BorderRadius.circular(12),
//                             boxShadow: [
//                               BoxShadow(
//                                 color: Colors.grey.withOpacity(0.3),
//                                 blurRadius: 5,
//                                 offset: const Offset(0, 3),
//                               ),
//                             ],
//                           ),
//                           child: ListTile(
//                             title: Text(
//                               workout.name,
//                               style: const TextStyle(fontWeight: FontWeight.bold),
//                             ),
//                             trailing: IconButton(
//                               onPressed: () => goToWorkoutPage(workout.name, workout.id ?? ''),
//                               icon: const Icon(Icons.arrow_forward_ios),
//                             ),
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//               ],
//             ),
//     );
//   }
// }

// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:fitness_tracking_app/Login/sinup/login_screen.dart';
// import 'package:fitness_tracking_app/components/heat_map.dart';
// import 'package:fitness_tracking_app/data/firestore_database_service.dart';
// import 'package:fitness_tracking_app/data/hive_database.dart';
// import 'package:fitness_tracking_app/models/workout.dart'; // Ensure you have this import
// import 'package:fitness_tracking_app/pages/bottom_navigation_page/profile_page.dart';
// import 'package:fitness_tracking_app/pages/workoutpage.dart';
// // import 'package:fitness_tracking_app/services/migration_service.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_slidable/flutter_slidable.dart';
// import 'package:provider/provider.dart';
// import 'package:fitness_tracking_app/data/workout_data.dart';

// class HomePage extends StatefulWidget {
//   const HomePage({super.key});

//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   // for bottom navigation by index
//   int _selectedIndex = 0;

//   //  function for navigation
//   void _navigateBottomBar(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//   }

//   //
//   final List<Widget> _pages = [ProfilePage()];

//   // `initState` is now empty because the WorkoutData provider
//   // handles initialization via its constructor and streams.
//   @override
//   void initState() {
//     super.initState();
//   }

//   final newWorkoutNameController = TextEditingController();

//   void createNewWorkout() {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text("Create new Workout"),
//         content: TextField(
//           controller: newWorkoutNameController,
//           decoration: const InputDecoration(labelText: "Workout Name"),
//         ),
//         actions: [
//           TextButton(onPressed: cancel, child: const Text("Cancel")),
//           TextButton(onPressed: save, child: const Text("Save")),
//         ],
//       ),
//     );
//   }

//   void save() {
//     String newWorkoutName = newWorkoutNameController.text.trim();
//     if (newWorkoutName.isEmpty) return;

//     final workoutData = Provider.of<WorkoutData>(context, listen: false);
//     // Add workout to Firestore via the provider
//     workoutData.addWorkout(newWorkoutName);

//     Navigator.pop(context);
//     newWorkoutNameController.clear();
//   }

//   void cancel() {
//     Navigator.pop(context);
//     newWorkoutNameController.clear();
//   }

//   // The delete method now takes the workout's Firestore ID
// void delete(String workoutId) {
//   showDialog(
//     context: context,
//     builder: (context) => AlertDialog(
//       title: const Text('Delete Workout'),
//       content: const Text('Are you sure you want to delete this workout?'),
//       actions: [
//         TextButton(
//           onPressed: () => Navigator.pop(context),
//           child: const Text('Cancel'),
//         ),
//         TextButton(
//           onPressed: () {
//             final workoutData = Provider.of<WorkoutData>(
//               context,
//               listen: false,
//             );
//             // Delete workout from Firestore using its ID
//             workoutData.deleteWorkout(workoutId);
//             Navigator.pop(context);
//           },
//           child: const Text('Delete', style: TextStyle(color: Colors.red)),
//         ),
//       ],
//     ),
//   );
// }

//   // The navigation method now passes both the workout ID and name
//   void goToWorkoutPage(String workoutId, String workoutName) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) =>
//             WorkoutPage(workoutName: workoutName, workoutId: workoutId),
//       ),
//     );
//   }

//   void _signOut() async {
//     await FirebaseAuth.instance.signOut();
//     if (mounted) {
//       Navigator.of(context).pushAndRemoveUntil(
//         MaterialPageRoute(builder: (context) => const LoginScreen()),
//         (Route<dynamic> route) => false,
//       );
//     }
//   }

//   final user = FirebaseAuth.instance.currentUser;

//   Future<String?> _getUserName() async {
//     if (user == null) {
//       return null;
//     }
//     final doc = await FirebaseFirestore.instance
//         .collection('users')
//         .doc(user!.uid)
//         .get();
//     if (doc.exists) {
//       // Use safe access to avoid potential runtime errors
//       return (doc.data() as Map<String, dynamic>?)?['full name'] as String?;
//     } else {
//       return null;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Consumer<WorkoutData>(
//       builder: (context, value, child) => Scaffold(
//         appBar: AppBar(
//           backgroundColor: const Color(0xFFB89AFD),
//           toolbarHeight: 50,
//           shape: const RoundedRectangleBorder(
//             borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
//           ),
//           title: const Center(
//             child: Text(
//               'Fitness App',
//               style: TextStyle(
//                 letterSpacing: 2,
//                 fontSize: 30,
//                 color: Colors.white70,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ),
//         ),
//         backgroundColor: const Color(0xffE9E3DF),
//         endDrawer: Drawer(
//           child: ListView(
//             padding: EdgeInsets.zero,
//             children: [
//               FutureBuilder<String?>(
//                 future: _getUserName(),
//                 builder: (context, snapshot) {
//                   if (snapshot.connectionState == ConnectionState.waiting) {
//                     return UserAccountsDrawerHeader(
//                       accountName: const Text("Loading..."),
//                       accountEmail: Text(user?.email ?? "No Email"),
//                       currentAccountPicture: const CircleAvatar(
//                         backgroundColor: Colors.grey,
//                         child: CircularProgressIndicator(color: Colors.white),
//                       ),
//                     );
//                   } else if (snapshot.hasError || !snapshot.hasData) {
//                     return UserAccountsDrawerHeader(
//                       accountName: const Text("Guest User"),
//                       accountEmail: Text(user?.email ?? "No Email"),
//                       currentAccountPicture: CircleAvatar(
//                         backgroundColor: Colors.grey[300],
//                         child: const Text(
//                           "G",
//                           style: TextStyle(
//                             fontSize: 22,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ),
//                     );
//                   } else {
//                     final fullName = snapshot.data ?? "Guest User";
//                     return UserAccountsDrawerHeader(
//                       accountName: Text(fullName),
//                       accountEmail: Text(user?.email ?? "No Email"),
//                       currentAccountPicture: CircleAvatar(
//                         backgroundColor: Colors.grey[300],
//                         child: Text(
//                           fullName.isNotEmpty ? fullName[0].toUpperCase() : "G",
//                           style: const TextStyle(
//                             fontSize: 22,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ),
//                     );
//                   }
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.logout),
//                 title: const Text("Sign Out"),
//                 onTap: _signOut,
//               ),
//             ],
//           ),
//         ),
//         floatingActionButton: FloatingActionButton(
//           backgroundColor: const Color(0xFFB89AFD),
//           onPressed: createNewWorkout,
//           child: const Icon(Icons.add, color: Colors.white),
//         ),
//         body: value.workoutList.isEmpty
//             ? const Center(child: Text("No workouts added yet!"))
//             : ListView(
//                 children: [
//                   MyHeatMap(
//                     datasets: value.heatMapDataSets,
//                     startDateYYYYMMDD: value.getStartDate(),
//                   ),
//                   Container(
//                     margin: const EdgeInsets.symmetric(
//                       horizontal: 20,
//                       vertical: 10,
//                     ),
//                     child: ListView.builder(
//                       shrinkWrap: true,
//                       physics: const NeverScrollableScrollPhysics(),
//                       itemCount: value.getWorkoutList().length,
//                       itemBuilder: (context, index) {
//                         final workout = value.getWorkoutList()[index];

//                         return Slidable(
//                           endActionPane: ActionPane(
//                             motion: const BehindMotion(),
//                             children: [
//                               SlidableAction(
//                                 backgroundColor: Colors.red,
//                                 borderRadius: BorderRadius.circular(20),
//                                 icon: Icons.delete,
//                                 label: 'Delete',
//                                 // Pass the workout.id from Firestore
//                                 onPressed: (context) => delete(workout.name),
//                               ),
//                             ],
//                           ),
//                           child: Container(
//                             margin: const EdgeInsets.symmetric(
//                               vertical: 7,
//                               horizontal: 12,
//                             ),
//                             padding: const EdgeInsets.all(10),
//                             decoration: BoxDecoration(
//                               color: const Color(0xFFB89AFD),
//                               borderRadius: BorderRadius.circular(12),
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: Colors.grey.withOpacity(0.3),
//                                   blurRadius: 5,
//                                   offset: const Offset(0, 3),
//                                 ),
//                               ],
//                             ),
//                             child: ListTile(
//                               title: Text(
//                                 workout.name,
//                                 style: const TextStyle(
//                                   fontWeight: FontWeight.w700,
//                                   fontSize: 20,
//                                   color: Colors.white,
//                                 ),
//                               ),
//                               trailing: IconButton(
//                                 // Pass both workout.id and workout.name
//                                 onPressed: () =>
//                                     goToWorkoutPage(workout.id, workout.name),
//                                 icon: const Icon(
//                                   Icons.arrow_forward_ios,
//                                   color: Colors.white,
//                                 ),
//                               ),
//                             ),
//                           ),
//                         );
//                       },
//                     ),
//                   ),
//                 ],
//               ),
//         bottomNavigationBar: BottomNavigationBar(
//           currentIndex: _selectedIndex,
//           onTap: _navigateBottomBar,
//           type: BottomNavigationBarType.fixed,
//           items: const [
//             BottomNavigationBarItem(
//               icon: Icon(Icons.home_filled),
//               label: 'Home',
//             ),
//             BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
//             BottomNavigationBarItem(
//               icon: Icon(Icons.add_rounded),
//               label: 'Add',
//             ),
//             BottomNavigationBarItem(
//               icon: Icon(Icons.chat_rounded),
//               label: 'Chat',
//             ),
//             BottomNavigationBarItem(
//               icon: Icon(Icons.favorite),
//               label: 'Favorites',
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:fitness_tracking_app/Login/sinup/login_screen.dart';
// import 'package:fitness_tracking_app/components/heat_map.dart';
// import 'package:fitness_tracking_app/pages/bottom_navigation_page/profile_page.dart';
// import 'package:fitness_tracking_app/pages/bottom_navigation_page/training_section_page.dart';
// import 'package:fitness_tracking_app/pages/workoutpage.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_slidable/flutter_slidable.dart';
// import 'package:provider/provider.dart';
// import 'package:fitness_tracking_app/data/workout_data.dart';

// class HomePage extends StatefulWidget {
//   const HomePage({super.key});

//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   int _selectedIndex = 1;

//   void _navigateBottomBar(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//   }

//   final newWorkoutNameController = TextEditingController();

//   void createNewWorkout() {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text("Create new Workout"),
//         content: TextField(
//           controller: newWorkoutNameController,
//           decoration: const InputDecoration(labelText: "Workout Name"),
//         ),
//         actions: [
//           TextButton(onPressed: cancel, child: const Text("Cancel")),
//           TextButton(onPressed: save, child: const Text("Save")),
//         ],
//       ),
//     );
//   }

//   void save() {
//     String newWorkoutName = newWorkoutNameController.text.trim();
//     if (newWorkoutName.isEmpty) return;

//     final workoutData = Provider.of<WorkoutData>(context, listen: false);
//     workoutData.addWorkout(newWorkoutName);

//     Navigator.pop(context);
//     newWorkoutNameController.clear();
//   }

//   void cancel() {
//     Navigator.pop(context);
//     newWorkoutNameController.clear();
//   }

//   void delete(String workoutId) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Delete Workout'),
//         content: const Text('Are you sure you want to delete this workout?'),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Cancel'),
//           ),
//           TextButton(
//             onPressed: () {
//               final workoutData = Provider.of<WorkoutData>(
//                 context,
//                 listen: false,
//               );
//               // Delete workout from Firestore using its ID
//               workoutData.deleteWorkout(workoutId);
//               Navigator.pop(context);
//             },
//             child: const Text('Delete', style: TextStyle(color: Colors.red)),
//           ),
//         ],
//       ),
//     );
//   }

//   void goToWorkoutPage(String workoutId, String workoutName) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) =>
//             WorkoutPage(workoutName: workoutName, workoutId: workoutId),
//       ),
//     );
//   }

//   final user = FirebaseAuth.instance.currentUser;

//   Future<String?> _getUserName() async {
//     if (user == null) return null;
//     final doc = await FirebaseFirestore.instance
//         .collection('users')
//         .doc(user!.uid)
//         .get();
//     if (doc.exists) {
//       return (doc.data() as Map<String, dynamic>?)?['full name'] as String?;
//     } else {
//       return null;
//     }
//   }

//   // Workout list + heatmap content (Home Tab)
//   Widget _buildHomeContent(WorkoutData value) {
//     return value.workoutList.isEmpty
//         ? const Center(child: Text("No workouts added yet!"))
//         : ListView(
//             children: [
//               MyHeatMap(
//                 datasets: value.heatMapDataSets,
//                 startDateYYYYMMDD: value.getStartDate(),
//               ),
//               Container(
//                 margin: const EdgeInsets.symmetric(
//                   horizontal: 20,
//                   vertical: 10,
//                 ),
//                 child: ListView.builder(
//                   shrinkWrap: true,
//                   physics: const NeverScrollableScrollPhysics(),
//                   itemCount: value.getWorkoutList().length,
//                   itemBuilder: (context, index) {
//                     final workout = value.getWorkoutList()[index];

//                     return Slidable(
//                       endActionPane: ActionPane(
//                         motion: const BehindMotion(),
//                         children: [
//                           SlidableAction(
//                             backgroundColor: Colors.red,
//                             borderRadius: BorderRadius.circular(20),
//                             icon: Icons.delete,
//                             label: 'Delete',
//                             onPressed: (context) =>
//                                 delete(workout.name), // FIXED
//                           ),
//                         ],
//                       ),
//                       child: Container(
//                         margin: const EdgeInsets.symmetric(
//                           vertical: 7,
//                           horizontal: 12,
//                         ),
//                         padding: const EdgeInsets.all(10),
//                         decoration: BoxDecoration(
//                           color: const Color(0xFFB89AFD),
//                           borderRadius: BorderRadius.circular(12),
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.grey.withOpacity(0.3),
//                               blurRadius: 5,
//                               offset: const Offset(0, 3),
//                             ),
//                           ],
//                         ),
//                         child: ListTile(
//                           title: Text(
//                             workout.name,
//                             style: const TextStyle(
//                               fontWeight: FontWeight.w700,
//                               fontSize: 20,
//                               color: Colors.white,
//                             ),
//                           ),
//                           trailing: IconButton(
//                             onPressed: () =>
//                                 goToWorkoutPage(workout.id, workout.name),
//                             icon: const Icon(
//                               Icons.arrow_forward_ios,
//                               color: Colors.white,
//                             ),
//                           ),
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//             ],
//           );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Consumer<WorkoutData>(
//       builder: (context, value, child) => Scaffold(
//         // appBar: AppBar(
//         //   backgroundColor: const Color(0xFFB89AFD),
//         //   toolbarHeight: 50,
//         //   shape: const RoundedRectangleBorder(
//         //     borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
//         //   ),
//         //   title: const Center(
//         //     child: Text(
//         //       'Fitness App',
//         //       style: TextStyle(
//         //         letterSpacing: 2,
//         //         fontSize: 30,
//         //         color: Colors.white70,
//         //         fontWeight: FontWeight.bold,
//         //       ),
//         //     ),
//         //   ),
//         // ),
//         backgroundColor: const Color(0xffE9E3DF),
//         // endDrawer: Drawer(
//         //   child: ListView(
//         //     padding: EdgeInsets.zero,
//         //     children: [
//         //       FutureBuilder<String?>(
//         //         future: _getUserName(),
//         //         builder: (context, snapshot) {
//         //           if (snapshot.connectionState == ConnectionState.waiting) {
//         //             return UserAccountsDrawerHeader(
//         //               accountName: const Text("Loading..."),
//         //               accountEmail: Text(user?.email ?? "No Email"),
//         //               currentAccountPicture: const CircleAvatar(
//         //                 backgroundColor: Colors.grey,
//         //                 child: CircularProgressIndicator(color: Colors.white),
//         //               ),
//         //             );
//         //           } else if (snapshot.hasError || !snapshot.hasData) {
//         //             return UserAccountsDrawerHeader(
//         //               accountName: const Text("Guest User"),
//         //               accountEmail: Text(user?.email ?? "No Email"),
//         //               currentAccountPicture: CircleAvatar(
//         //                 backgroundColor: Colors.grey[300],
//         //                 child: const Text(
//         //                   "G",
//         //                   style: TextStyle(
//         //                     fontSize: 22,
//         //                     fontWeight: FontWeight.bold,
//         //                   ),
//         //                 ),
//         //               ),
//         //             );
//         //           } else {
//         //             final fullName = snapshot.data ?? "Guest User";
//         //             return UserAccountsDrawerHeader(
//         //               accountName: Text(fullName),
//         //               accountEmail: Text(user?.email ?? "No Email"),
//         //               currentAccountPicture: CircleAvatar(
//         //                 backgroundColor: Colors.grey[300],
//         //                 child: Text(
//         //                   fullName.isNotEmpty ? fullName[0].toUpperCase() : "G",
//         //                   style: const TextStyle(
//         //                     fontSize: 22,
//         //                     fontWeight: FontWeight.bold,
//         //                   ),
//         //                 ),
//         //               ),
//         //             );
//         //           }
//         //         },
//         //       ),
//         //       // ListTile(
//         //       //   leading: const Icon(Icons.logout),
//         //       //   title: const Text("Sign Out"),

//         //       // ),
//         //     ],
//         //   ),
//         // ),
//         floatingActionButton:
//             _selectedIndex ==
//                 1 // 1 = Home tab
//             ? FloatingActionButton(
//                 backgroundColor: const Color(0xFFB89AFD),
//                 onPressed: createNewWorkout,
//                 child: const Icon(Icons.add, color: Colors.white),
//               )
//             : null,

//         body: [
//           TrainingSectionPage(),
//           _buildHomeContent(value), // Home tab
//           ProfilePage(),
//           // const Center(child: Text("Chat Page")),
//           // const Center(child: Text("Favorites Page")),
//         ][_selectedIndex],
//         bottomNavigationBar: BottomNavigationBar(
//           currentIndex: _selectedIndex,
//           onTap: _navigateBottomBar,
//           type: BottomNavigationBarType.fixed,
//           items: const [
//             BottomNavigationBarItem(
//               icon: Icon(Icons.model_training),
//               label: 'Training',
//             ),
//             BottomNavigationBarItem(
//               icon: Icon(Icons.home_filled),
//               label: 'Home',
//             ),
//             BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),

//             // BottomNavigationBarItem(
//             //   icon: Icon(Icons.chat_rounded),
//             //   label: 'Chat',
//             // ),
//             // BottomNavigationBarItem(
//             //   icon: Icon(Icons.favorite),
//             //   label: 'Favorites',
//             // ),
//           ],
//         ),
//       ),
//     );
//   }
// }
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

                    return Slidable(
                      endActionPane: ActionPane(
                        motion: const BehindMotion(),
                        children: [
                          SlidableAction(
                            backgroundColor: Color(0xFF1E88E5),
                            borderRadius: BorderRadius.circular(20),
                            icon: Icons.delete,
                            label: 'Delete',
                            onPressed: (context) =>
                                delete(workout.name), // FIXED
                          ),
                        ],
                      ),
                      child: Container(
                        margin: const EdgeInsets.symmetric(
                          vertical: 20,
                          horizontal: 6,
                        ),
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

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:fitness_tracking_app/checking.dart';
import 'package:fitness_tracking_app/data/workout_data.dart';
import 'package:fitness_tracking_app/firebase_options.dart';
import 'package:fitness_tracking_app/pages/splashscreen.dart';
import 'package:fitness_tracking_app/services/notification_service.dart';
// import 'package:fitness_tracking_app/pages/log_in.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// import 'package:hive_flutter/adapters.dart';
// import 'package:provider/provider.dart';

void main() async {
  // await Hive.initFlutter();
  // await Hive.openBox("workout_database1");
  // Ensure that the Flutter binding is initialized.
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase with the default platform options.
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // for notifications
  FirebaseMessaging.onBackgroundMessage(
    NotificationService.firebaseMessagingBackgroundHandler,
  );

  await NotificationService.initializeNotification();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // Waiting for Firebase
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const MaterialApp(
            home: Scaffold(body: Center(child: CircularProgressIndicator())),
          );
        }

        // Not logged in → show login page (your splash or login screen)
        if (!snapshot.hasData) {
          return const MaterialApp(
            debugShowCheckedModeBanner: false,
            home: SplashScreen(),
          );
        }

        // Logged in → provide WorkoutData with UID
        final user = snapshot.data!;
        return ChangeNotifierProvider(
          create: (_) => WorkoutData(user.uid),
          child: const MaterialApp(
            debugShowCheckedModeBanner: false,
            home: MainPage(),
          ),
        );
      },
    );
  }
}

// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:fitness_tracking_app/Login/sinup/login_screen.dart';
// import 'package:fitness_tracking_app/checking.dart';
// import 'package:fitness_tracking_app/data/workout_data.dart';
// import 'package:fitness_tracking_app/firebase_options.dart';
// import 'package:fitness_tracking_app/pages/splashscreen.dart';
// // import 'package:fitness_tracking_app/pages/log_in.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// // import 'package:hive_flutter/adapters.dart';
// // import 'package:provider/provider.dart';

// void main() async {
//   // await Hive.initFlutter();
//   // await Hive.openBox("workout_database1");
//   // Ensure that the Flutter binding is initialized.
//   WidgetsFlutterBinding.ensureInitialized();

//   // Initialize Firebase with the default platform options.
//   await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: StreamBuilder<User?>(
//         stream: FirebaseAuth.instance.authStateChanges(),
//         builder: (context, snapshot) {
//           // Waiting for Firebase
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           }

//           // Not logged in → show login page
//           if (!snapshot.hasData) {
//             return const SplashScreen(); // replace with your login page widget
//           }

//           // Logged in → provide WorkoutData with UID
//           final user = snapshot.data!;
//           return ChangeNotifierProvider(
//             create: (_) => WorkoutData(user.uid),
//             child: const MainPage(),
//           );
//         },
//       ),
//     );
//   }
// }

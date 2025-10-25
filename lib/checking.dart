import 'package:firebase_auth/firebase_auth.dart';
import 'package:fitness_tracking_app/pages/homepage.dart';
import 'package:fitness_tracking_app/pages/splashscreen.dart';
import 'package:flutter/material.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            // Show loading indicator while checking auth state
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasData) {
            //  User is logged in → go to HomePage
            return const HomePage();
          } else {
            // User not logged in → go to onboarding/login
            return const SplashScreen();
          }
        },
      ),
    );
  }
}

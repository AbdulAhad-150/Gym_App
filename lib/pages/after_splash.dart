// import 'package:fitness_tracking_app/pages/homepage.dart';
import 'package:fitness_tracking_app/Login/sinup/login_screen.dart';
// import 'package:fitness_tracking_app/pages/sign_up.dart';
import 'package:flutter/material.dart';

class StartApp extends StatefulWidget {
  const StartApp({super.key});

  @override
  State<StartApp> createState() => _StartAppState();
}

class _StartAppState extends State<StartApp> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF00B4DB), Color(0xFF0083B0)], // Teal → Blue
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset("assets/dumbbell.png", width: 150, height: 200),
              const SizedBox(height: 15),
              const Text(
                'Your Workout \n Companion',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 35,
                  wordSpacing: 2,
                  color: Colors.white, // White looks better on gradient
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),
              const Text(
                'Track your daily workouts & watch your \n progress!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  wordSpacing: 1,
                  color: Colors.white70, // Softer white for subtitle
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 30),

              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LoginScreen(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white, // Button stands out
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 18,
                  ),
                  elevation: 5,
                ),
                child: const Text(
                  "Get Started",
                  style: TextStyle(
                    fontSize: 16,
                    letterSpacing: 1.0,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0083B0), // Blue text to match gradient
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

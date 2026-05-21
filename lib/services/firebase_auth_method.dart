import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fitness_tracking_app/Login/sinup/login_screen.dart';
import 'package:fitness_tracking_app/pages/homepage.dart';
import 'package:flutter/material.dart';

class FirebaseAuthMethods {
  final FirebaseAuth auth;
  FirebaseAuthMethods(this.auth);

  void _showAlert(
    BuildContext context,
    String message, {
    VoidCallback? onClose,
  }) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Alert"),
        contentPadding: const EdgeInsets.all(20),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              onClose?.call();
            },
            child: const Text("Close"),
          ),
        ],
      ),
    );
  }

  Future<void> saveUserData(
    String fullName,
    String userName,
    String email,
    String phoneNumber,
  ) async {
    User? user = auth.currentUser;
    if (user != null) {
      await FirebaseFirestore.instance.collection("users").doc(user.uid).set({
        "fullName": fullName,
        "username": userName,
        "email": email,
        "phone": phoneNumber,
        "createdAt": FieldValue.serverTimestamp(),
      });
    }
  }

  Future<void> signUpMethod({
    required TextEditingController emailController,
    required TextEditingController passwordController,
    required TextEditingController fullNameController,
    required TextEditingController usernameController,
    required TextEditingController phoneController,
    required BuildContext context,
  }) async {
    try {
      // Create user in Firebase Auth
      UserCredential cred = await auth.createUserWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      User? user = cred.user;

      if (user != null) {
        // Save user data to Firestore using UID as docId
        await FirebaseFirestore.instance.collection("users").doc(user.uid).set({
          "fullName": fullNameController.text.trim(),
          "username": usernameController.text.trim(),
          "email": emailController.text.trim(),
          "phone": phoneController.text.trim(),
          "createdAt": FieldValue.serverTimestamp(),
        });
      }

      // ✅ Clear controllers after successful signup
      // emailController.clear();
      // passwordController.clear();
      // fullNameController.clear();
      // usernameController.clear();
      // phoneController.clear();

      // Navigate to home
      // Navigator.pushReplacement(
      //   context,
      //   MaterialPageRoute(builder: (context) => LoginScreen()),
      // );
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        _showAlert(
          context,
          "The password provided is too weak.\n(At least 6 characters)",
        );
      } else if (e.code == 'email-already-in-use') {
        _showAlert(context, "The account already exists for that email.");
      } else {
        _showAlert(context, e.message ?? "An error occurred.");
      }
    }
  }

  Future<void> loginWithEmail({
    required TextEditingController emailController,
    required TextEditingController passwordController,
    required BuildContext context,
  }) async {
    try {
      await auth.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      // Clear controllers
      // emailController.clear();
      // passwordController.clear();

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomePage()),
      );
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        _showAlert(context, "No user found for that email.");
      } else if (e.code == 'wrong-password') {
        _showAlert(context, "Wrong password provided for that user.");
      } else {
        _showAlert(context, e.message ?? "An error occurred.");
      }
    }
  }
}

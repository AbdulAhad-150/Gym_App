// // import 'package:chatt_app/screens/hompeage.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:fitness_tracking_app/pages/homepage.dart';
// import 'package:flutter/material.dart';

// final FirebaseAuth auth = FirebaseAuth.instance;
// User? user = auth.currentUser;
// String uid = user!.uid;

// //
// final FirebaseFirestore _firestore = FirebaseFirestore.instance;

// class FirebaseAuthMethods {
//   final FirebaseAuth auth;
//   FirebaseAuthMethods(this.auth);

//   void _showAlert(
//     BuildContext context,
//     String message, {
//     VoidCallback? onClose,
//   }) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         actions: [
//           TextButton(
//             onPressed: () {
//               Navigator.of(context).pop();
//               if (onClose != null) onClose();
//             },
//             child: Text("Close"),
//           ),
//         ],
//         title: Text("Alert"),
//         contentPadding: EdgeInsets.all(20),
//         content: Text(message),
//       ),
//     );
//   }

//   // Future addUserDetail(
//   //   String fullName,
//   //   String userName,
//   //   String email,
//   //   int phoneNumber,
//   // ) async {
//   //   await FirebaseFirestore.instance.collection("user").add({
//   //     'full name': fullName,
//   //     'user name': userName,
//   //     'email': email,
//   //     'phone number': phoneNumber,
//   //   });
//   // }

//   //  saving user data to firebase
//   Future<void> saveUserData(
//     String fullName,
//     String userName,
//     String email,
//     int phoneNumber,
//   ) async {
//     User? user = auth.currentUser;
//     if (user != null) {
//       await _firestore.collection("users").doc(user.uid).set({
//         'full name': fullName,
//         'user name': userName,
//         'email': email,
//         'phone number': phoneNumber,
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//     }
//   }

//   Future<void> signUpMethod({
//     required TextEditingController emailController,
//     required TextEditingController passwordController,
//     required TextEditingController fullNameController,
//     required TextEditingController usernameController,
//     required TextEditingController phoneController,

//     required BuildContext context,
//   }) async {
//     try {
//       await FirebaseAuth.instance.createUserWithEmailAndPassword(
//         email: emailController.text.trim(),
//         password: passwordController.text.trim(),
//       );
//       saveUserData(
//         fullNameController.text.trim(),
//         usernameController.text.trim(),
//         emailController.text.trim(),
//         int.parse(phoneController.text.trim()),
//       );

//       _showAlert(
//         context,
//         "Your account has been created",
//         onClose: () {
//           emailController.clear();
//           passwordController.clear();
//           fullNameController.clear();
//           usernameController.clear();
//           emailController.clear();
//           phoneController.clear();
//           //  after sign in /login  i run function signout to
//           FirebaseAuth.instance.signOut();
//         },
//       );

//       // await FirebaseAuth.instance.signOut();

//       // emailController.clear();
//       // passwordController.clear();
//       // fullNameController.clear();
//       // usernameController.clear();
//       // emailController.clear();
//       // phoneController.clear();
//     } on FirebaseAuthException catch (e) {
//       if (e.code == 'weak-password') {
//         _showAlert(
//           context,
//           "The password provided is too weak.\n(At least 6 characters)",
//           onClose: () {
//             emailController.clear();
//             passwordController.clear();
//             fullNameController.clear();
//             usernameController.clear();
//             emailController.clear();
//             phoneController.clear();
//           },
//         );
//       } else if (e.code == 'email-already-in-use') {
//         _showAlert(
//           context,
//           "The account already exists for that email.",
//           onClose: () {
//             emailController.clear();
//             passwordController.clear();
//           },
//         );
//       }
//     }
//   }

//   Future<void> loginWithEmail({
//     required TextEditingController emailController,
//     required TextEditingController passwordController,
//     required BuildContext context,
//   }) async {
//     try {
//       await FirebaseAuth.instance.signInWithEmailAndPassword(
//         email: emailController.text.trim(),
//         password: passwordController.text.trim(),
//       );

//       Navigator.push(
//         context,
//         MaterialPageRoute(builder: (context) => HomePage()),
//       );
//     } on FirebaseAuthException catch (e) {
//       if (e.code == 'user-not-found') {
//         _showAlert(
//           context,
//           "No user found for that email.",
//           onClose: () {
//             emailController.clear();
//             passwordController.clear();
//           },
//         );
//       } else if (e.code == 'wrong-password') {
//         _showAlert(
//           context,
//           "Wrong password provided for that user.",
//           onClose: () {
//             emailController.clear();
//             passwordController.clear();
//           },
//         );
//       }
//     }
//   }
// }
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:fitness_tracking_app/Login/sinup/login_screen.dart';
// import 'package:fitness_tracking_app/pages/homepage.dart';
// import 'package:flutter/material.dart';

// class FirebaseAuthMethods {
//   final FirebaseAuth auth;
//   FirebaseAuthMethods(this.auth);

//   void _showAlert(
//     BuildContext context,
//     String message, {
//     VoidCallback? onClose,
//   }) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         actions: [
//           TextButton(
//             onPressed: () {
//               Navigator.of(context).pop();
//               if (onClose != null) {
//                 onClose();
//               }
//             },
//             child: const Text("Close"),
//           ),
//         ],
//         title: const Text("Alert"),
//         contentPadding: const EdgeInsets.all(20),
//         content: Text(message),
//       ),
//     );
//   }

//   Future<void> saveUserData(
//     String fullName,
//     String userName,
//     String email,
//     int phoneNumber,
//   ) async {
//     User? user = auth.currentUser;
//     if (user != null) {
//       await FirebaseFirestore.instance.collection("users").doc(user.uid).set({
//         'full name': fullName,
//         'user name': userName,
//         'email': email,
//         'phone number': phoneNumber,
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//     }
//   }

//   // Future<void> signUpMethod({
//   //   required TextEditingController emailController,
//   //   required TextEditingController passwordController,
//   //   required TextEditingController fullNameController,
//   //   required TextEditingController usernameController,
//   //   required TextEditingController phoneController,
//   //   required BuildContext context,
//   // }) async {
//   //   try {
//   //     await auth.createUserWithEmailAndPassword(
//   //       email: emailController.text.trim(),
//   //       password: passwordController.text.trim(),
//   //     );

//   //     // Save user data after successful sign-up
//   //     await saveUserData(
//   //       fullNameController.text.trim(),
//   //       usernameController.text.trim(),
//   //       emailController.text.trim(),
//   //       int.parse(phoneController.text.trim()),
//   //     );

//   //     // Navigate to the home page after sign-up
//   //     Navigator.push(
//   //       context,
//   //       MaterialPageRoute(builder: (context) => const LoginScreen()),
//   //     );
//   //   } on FirebaseAuthException catch (e) {
//   //     if (e.code == 'weak-password') {
//   //       _showAlert(
//   //         context,
//   //         "The password provided is too weak.\n(At least 6 characters)",
//   //       );
//   //     } else if (e.code == 'email-already-in-use') {
//   //       _showAlert(context, "The account already exists for that email.");
//   //     } else {
//   //       _showAlert(context, e.message ?? "An error occurred.");
//   //     }
//   //   }
//   // }
// Future<void> signUpMethod({
//   required TextEditingController emailController,
//   required TextEditingController passwordController,
//   required TextEditingController fullNameController,
//   required TextEditingController usernameController,
//   required TextEditingController phoneController,
//   required BuildContext context,
// }) async {
//   try {
//     // Create user in Firebase Auth
//     UserCredential cred = await auth.createUserWithEmailAndPassword(
//       email: emailController.text.trim(),
//       password: passwordController.text.trim(),
//     );

//     User? user = cred.user;

//     if (user != null) {
//       // Save user data to Firestore using UID as docId
//       await FirebaseFirestore.instance.collection("users").doc(user.uid).set({
//         "fullName": fullNameController.text.trim(),
//         "username": usernameController.text.trim(),
//         "email": emailController.text.trim(),
//         "phone": phoneController.text.trim(),
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//     }

//     // ✅ Clear controllers after successful signup
//     emailController.clear();
//     passwordController.clear();
//     fullNameController.clear();
//     usernameController.clear();
//     phoneController.clear();

//     // Navigate to home
//     Navigator.pushReplacement(
//       context,
//       MaterialPageRoute(
//         builder: (context) =>
//             // const HomePage()
//             LoginScreen(),
//       ),
//     );
//   } on FirebaseAuthException catch (e) {
//     if (e.code == 'weak-password') {
//       _showAlert(
//         context,
//         "The password provided is too weak.\n(At least 6 characters)",
//       );
//     } else if (e.code == 'email-already-in-use') {
//       _showAlert(context, "The account already exists for that email.");
//     } else {
//       _showAlert(context, e.message ?? "An error occurred.");
//     }
//   }
// }

//   Future<void> loginWithEmail({
//     required TextEditingController emailController,
//     required TextEditingController passwordController,
//     required BuildContext context,
//   }) async {
//     try {
//       await auth.signInWithEmailAndPassword(
//         email: emailController.text.trim(),
//         password: passwordController.text.trim(),
//       );

//       Navigator.push(
//         context,
//         MaterialPageRoute(builder: (context) => const HomePage()),
//       );
//     } on FirebaseAuthException catch (e) {
//       if (e.code == 'user-not-found') {
//         _showAlert(context, "No user found for that email.");
//       } else if (e.code == 'wrong-password') {
//         _showAlert(context, "Wrong password provided for that user.");
//       } else {
//         _showAlert(context, e.message ?? "An error occurred.");
//       }
//     }
//   }
// }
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

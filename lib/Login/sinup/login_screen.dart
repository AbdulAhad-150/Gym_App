// thiss is a workout login screen  for gym but not looking like workout app                                          // import 'package:chatt_app/Login/sinup/signup_screen.dart';
// import 'package:chatt_app/custom_widgets/custom_btn.dart';
// import 'package:chatt_app/services/firebase_auth_method.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fitness_tracking_app/Login/sinup/signup_screen.dart';
import 'package:fitness_tracking_app/services/firebase_auth_method.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  //  controller for login user
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();
  //  for eye apper in password textfield
  bool _obscureText = true;
  FirebaseAuthMethods firebaseAuthMethod = FirebaseAuthMethods(
    FirebaseAuth.instance,
  );

  @override
  void dispose() {
    emailController.dispose();
    passController.dispose();
    super.dispose();
  }

  void loginWithEmail() async {
    firebaseAuthMethod.loginWithEmail(
      emailController: emailController,
      passwordController: passController,
      context: context,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF008080), Color(0xFF2196F3)], // teal → blue
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Logo
                Image.asset(
                  "assets/dumbbell.png",
                  height: 120,
                  // color: Colors.white,
                ),
                const SizedBox(height: 20),

                // Heading
                const Text(
                  "Welcome Back",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  "Login to continue your fitness journey 💪",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: Colors.white70),
                ),
                const SizedBox(height: 40),

                // Email field
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: TextField(
                    controller: emailController,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      hintText: 'Email Address',
                      hintStyle: TextStyle(color: Colors.white70),
                      prefixIcon: Icon(
                        Icons.email_outlined,
                        color: Colors.white70,
                      ),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.all(18),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Password field
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: TextField(
                    controller: passController,
                    obscureText: _obscureText,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Password',
                      hintStyle: const TextStyle(color: Colors.white70),
                      prefixIcon: const Icon(
                        Icons.lock_outline,
                        color: Colors.white70,
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.all(18),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscureText
                              ? Icons.visibility_off
                              : Icons.visibility,
                          color: Colors.white70,
                        ),
                        onPressed: _togglePasswordVisibility,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 30),

                // Login Button
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: loginWithEmail,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: const Text(
                      "Login",
                      style: TextStyle(
                        fontSize: 18,
                        color: Color(0xFF1565C0), // blue text on white button
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Signup text
                RichText(
                  text: TextSpan(
                    text: "Don’t have an account? ",
                    style: const TextStyle(color: Colors.white70, fontSize: 15),
                    children: [
                      TextSpan(
                        text: "Sign Up",
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          decoration: TextDecoration.underline,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const SignUpScreen(),
                              ),
                            );
                          },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // for password togglevisibility
  void _togglePasswordVisibility() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }
}
// thiss is a workout login screen  for gym but not looking like workout app                                          // import 'package:chatt_app/Login/sinup/signup_screen.dart';
// import 'package:chatt_app/custom_widgets/custom_btn.dart';
// import 'package:chatt_app/services/firebase_auth_method.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:fitness_tracking_app/Login/sinup/signup_screen.dart';
// import 'package:fitness_tracking_app/services/firebase_auth_method.dart';
// import 'package:flutter/gestures.dart';
// import 'package:flutter/material.dart';
// // import 'package:google_fonts/google_fonts.dart';

// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});

//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   //  controller for login user
//   TextEditingController emailController = TextEditingController();
//   TextEditingController passController = TextEditingController();
//   //  for eye apper in password textfield
//   bool _obscureText = true;
//   FirebaseAuthMethods firebaseAuthMethod = FirebaseAuthMethods(
//     FirebaseAuth.instance,
//   );

//   @override
//   void dispose() {
//     emailController.dispose();
//     passController.dispose();
//     super.dispose();
//   }

//   void loginWithEmail() async {
//     firebaseAuthMethod.loginWithEmail(
//       emailController: emailController,
//       passwordController: passController,
//       context: context,
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       // backgroundColor: Color(0xFFD3F4FF),
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Form(
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 15.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 SizedBox(height: 20),
//                 // Row(
//                 //   children: [
//                 //     Image.asset(
//                 //       'assets/images/logowhite.png',
//                 //       height: 30,
//                 //       width: 60,
//                 //     ),
//                 //     Text(
//                 //       "Qent",
//                 //       style: TextStyle(
//                 //         fontSize: 18,
//                 //         fontWeight: FontWeight.w700,
//                 //         // letterSpacing: ,
//                 //       ),
//                 //       // GoogleFonts.bebasNeue(
//                 //       //   fontSize: 36,
//                 //       //   fontWeight: FontWeight.bold,
//                 //       //   letterSpacing: 1,
//                 //       // ),
//                 //     ),
//                 //   ],
//                 // ),
//                 SizedBox(height: 20),
//                 Text(
//                   "Welcome Back \nReady to hit the road.",
//                   style: TextStyle(
//                     fontSize: 20,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black,
//                   ),
//                 ),

//                 // Text(
//                 //   "Login to Continue",
//                 //   style: TextStyle(
//                 //     fontSize: 15,
//                 //     fontWeight: FontWeight.bold,
//                 //     color: Color(0xFF65799B),
//                 //   ),
//                 // ),
//                 SizedBox(height: 20),
//                 Container(
//                   padding: EdgeInsets.symmetric(horizontal: 10),
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(30),
//                     color: Color(0xffE2EFF1),
//                   ),
//                   child: TextField(
//                     controller: emailController,
//                     decoration: InputDecoration(
//                       hintText: 'Enter Your Email',
//                       prefixIcon: Icon(Icons.email_outlined),
//                       hintStyle: TextStyle(color: Color(0xff555273)),
//                       border: InputBorder.none,
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: 20),
//                 Container(
//                   padding: EdgeInsets.symmetric(horizontal: 10),
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(30),
//                     color: Color(0xffE2EFF1),
//                   ),
//                   child: TextField(
//                     controller: passController,
//                     obscureText: _obscureText,
//                     decoration: InputDecoration(
//                       hintText: 'Enter Your Password',
//                       prefixIcon: Icon(Icons.lock_outline),
//                       hintStyle: TextStyle(color: Color(0xff555273)),
//                       border: InputBorder.none,
//                       //  for eye
//                       suffixIcon: IconButton(
//                         onPressed: _togglePasswordVisibility,
//                         icon: Icon(
//                           _obscureText
//                               ? Icons.visibility_off
//                               : Icons.visibility,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: 20),
//                 SizedBox(
//                   height: 50,
//                   width: double.infinity,
//                   child: ElevatedButton(
//                     onPressed: () {
//                       loginWithEmail();
//                     },
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.black,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(20),
//                       ),
//                     ),
//                     child: const Text(
//                       'Login',
//                       style: TextStyle(
//                         fontSize: 16,
//                         color: Colors.white,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 ),
//                 // CustomButtom(
//                 //   onPressed: () {
//                 //     loginWithEmail();
//                 //   },
//                 //   child: Text("Login"),
//                 // ),
//                 SizedBox(height: 20),
//                 Center(
//                   child: RichText(
//                     text: TextSpan(
//                       text: "Don't have an account ? ",
//                       style: TextStyle(color: Color(0xff555273), fontSize: 15),
//                       children: [
//                         TextSpan(
//                           text: "Sign Up",
//                           style: TextStyle(
//                             color: Colors.black,
//                             fontWeight: FontWeight.bold,
//                           ),
//                           recognizer: TapGestureRecognizer()
//                             ..onTap = () {
//                               Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                   builder: (context) => SignUpScreen(),
//                                 ),
//                               );
//                             },
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   // for password togglevisibility
//   void _togglePasswordVisibility() {
//     setState(() {
//       _obscureText = !_obscureText;
//     });
//   }
// }

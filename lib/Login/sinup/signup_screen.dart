// and sign up also                 // import 'package:chatt_app/Login/sinup/login_screen.dart';
// import 'package:chatt_app/custom_widgets/custom_btn.dart';
// import 'package:chatt_app/services/firebase_auth_method.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
// import 'package:firebase_core/firebase_core.dart';
import 'package:fitness_tracking_app/services/firebase_auth_method.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  //  form must take key
  final _formKey = GlobalKey<FormState>();
  //  controller for login user
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();
  TextEditingController fullNameController = TextEditingController();
  TextEditingController usernameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();

  //  for eye apper in password textfield
  bool _obscureText = true;
  FirebaseAuthMethods firebaseAuthMethod = FirebaseAuthMethods(
    FirebaseAuth.instance,
  );

  // final _nameFocus = FocusNode();
  // final _usernameFocus = FocusNode();
  // final _emailFocus = FocusNode();
  // final _phoneFocus = FocusNode();
  // final _passwordFocus = FocusNode();

  @override
  void dispose() {
    emailController.dispose();
    passController.dispose();
    fullNameController.dispose();
    usernameController.dispose();
    phoneController.dispose();

    // _nameFocus.dispose();
    // _usernameFocus.dispose();
    // _emailFocus.dispose();
    // _phoneFocus.dispose();
    // _passwordFocus.dispose();

    super.dispose();
  }

  void signUpUser() async {
    firebaseAuthMethod.signUpMethod(
      emailController: emailController,
      passwordController: passController,
      fullNameController: fullNameController,
      usernameController: usernameController,
      phoneController: phoneController,
      context: context,
    );
    // addUserDetail(, userName, email, phoneNumber)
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
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    "Create Account",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Fill in the details to get started",
                    style: TextStyle(fontSize: 16, color: Colors.white70),
                  ),
                  const SizedBox(height: 30),

                  // White Card
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 12,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        buildTextField(
                          controller: fullNameController,
                          hintText: "Full Name",
                          icon: Icons.person_outline,
                        ),
                        const SizedBox(height: 15),
                        buildTextField(
                          controller: usernameController,
                          hintText: "Username",
                          icon: Icons.alternate_email,
                        ),
                        const SizedBox(height: 15),
                        buildTextField(
                          controller: emailController,
                          hintText: "Email",
                          icon: Icons.email_outlined,
                        ),
                        const SizedBox(height: 15),
                        buildTextField(
                          controller: phoneController,
                          hintText: "Phone Number",
                          icon: Icons.phone,
                        ),
                        const SizedBox(height: 15),
                        buildTextField(
                          controller: passController,
                          hintText: "Password",
                          icon: Icons.lock_outline,
                          isPassword: true,
                        ),
                        const SizedBox(height: 25),

                        // Gradient Sign Up Button
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: signUpUser,
                            style: ElevatedButton.styleFrom(
                              padding: EdgeInsets.zero,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                            child: Ink(
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFF008080),
                                    Color(0xFF2196F3),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Container(
                                alignment: Alignment.center,
                                child: const Text(
                                  "Sign Up",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Already have account
                        RichText(
                          text: TextSpan(
                            text: "Already have an account? ",
                            style: const TextStyle(
                              color: Colors.black54,
                              fontSize: 15,
                            ),
                            children: [
                              TextSpan(
                                text: "Login",
                                style: const TextStyle(
                                  color: Color(0xFF2196F3),
                                  fontWeight: FontWeight.bold,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    Navigator.pop(context);
                                  },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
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

  // Reusable TextField Widget
  Widget buildTextField({
    required TextEditingController controller,
    required String hintText,
    required IconData icon,
    bool isPassword = false,
  }) {
    return TextField(
      controller: controller,
      obscureText: isPassword ? _obscureText : false,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: Colors.blueGrey),
        suffixIcon: isPassword
            ? IconButton(
                icon: Icon(
                  _obscureText ? Icons.visibility_off : Icons.visibility,
                  color: Colors.blueGrey,
                ),
                onPressed: () {
                  setState(() {
                    _obscureText = !_obscureText;
                  });
                },
              )
            : null,
        hintText: hintText,
        hintStyle: const TextStyle(color: Colors.grey),
        filled: true,
        fillColor: const Color(0xFFF3F6FA),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 15,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

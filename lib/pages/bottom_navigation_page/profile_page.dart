import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fitness_tracking_app/Login/sinup/login_screen.dart';
import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final user = FirebaseAuth.instance.currentUser;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  void _signOut() async {
    await FirebaseAuth.instance.signOut();
    if (mounted) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (context) => const LoginScreen()),
        (Route<dynamic> route) => false,
      );
    }
  }

  void _editProfile() {
    final nameController = TextEditingController(
      // text: user?.displayName ?? ""
    );
    final phoneController = TextEditingController();
    final usernameController = TextEditingController();

    bool isLoading = false;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text("Edit Profile"),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: nameController,
                      decoration: const InputDecoration(labelText: "Full Name"),
                    ),
                    TextField(
                      controller: usernameController,
                      decoration: const InputDecoration(labelText: "Username"),
                    ),
                    TextField(
                      controller: phoneController,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(labelText: "Phone"),
                    ),
                    if (isLoading)
                      const Padding(
                        padding: EdgeInsets.only(top: 20),
                        child: CircularProgressIndicator(),
                      ),
                  ],
                ),
              ),
              actions: [
                if (!isLoading)
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Cancel"),
                  ),
                if (!isLoading)
                  ElevatedButton(
                    onPressed: () async {
                      String newName = nameController.text.trim();
                      String newPhone = phoneController.text.trim();
                      // int? newPhone;
                      // if (phoneController.text.trim().isNotEmpty) {
                      //   newPhone = int.tryParse(phoneController.text);
                      // }

                      String newUsername = usernameController.text.trim();

                      if (newName.isEmpty) return;

                      setDialogState(() => isLoading = true);

                      try {
                        // Update FirebaseAuth displayName
                        await user!.updateDisplayName(newName);
                        await user!.reload();

                        // Save additional fields in Firestore
                        await _firestore
                            .collection("users")
                            .doc(user!.uid)
                            .set({
                              "fullName": newName,
                              "username": newUsername,
                              "phone": newPhone,
                              "email": user!.email,
                            }, SetOptions(merge: true));

                        if (mounted) {
                          setState(() {}); // refresh UI
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Profile updated successfully!"),
                            ),
                          );
                        }
                      } catch (e) {
                        setDialogState(() => isLoading = false);
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(SnackBar(content: Text("Error: $e")));
                      }
                    },
                    child: const Text("Save"),
                  ),
              ],
            );
          },
        );
      },
    ).then((_) {
      isLoading = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    // return Scaffold(
    //   appBar: AppBar(
    //     title: const Text("Profile"),
    //     centerTitle: true,
    //     backgroundColor: const Color(0xFF1E88E5), // Blue primary
    //     foregroundColor: Colors.white,
    //     elevation: 0,
    //   ),
    //   body: SingleChildScrollView(
    //     padding: const EdgeInsets.all(30),
    //     child: Column(
    //       children: [
    //         SizedBox(
    //           height: 120,
    //           width: 120,
    //           child: ClipRRect(
    //             borderRadius: BorderRadius.circular(100),
    //             child: user?.photoURL != null
    //                 ? Image.network(user!.photoURL!)
    //                 : Image.asset("assets/pic.jpeg"),
    //           ),
    //         ),
    //         const SizedBox(height: 10),
    //         FutureBuilder<DocumentSnapshot>(
    //           future: _firestore.collection("users").doc(user!.uid).get(),
    //           builder: (context, snapshot) {
    //             if (!snapshot.hasData) {
    //               return const Text("Loading...");
    //             }

    //             var userData = snapshot.data!.data() as Map<String, dynamic>?;

    //             return Column(
    //               children: [
    //                 Text(
    //                   "Full Name : ${userData?["fullName"] ?? "User Name"}",
    //                   style: TextStyle(fontSize: 18),
    //                 ),
    //                 const SizedBox(height: 3),
    //                 Text(
    //                   "Username : ${userData?["username"] ?? "Username"}",
    //                   style: TextStyle(fontSize: 18),
    //                 ),
    //                 const SizedBox(height: 3),
    //                 Text(
    //                   "Email : ${user?.email ?? "Email"}",
    //                   style: TextStyle(fontSize: 18),
    //                 ),
    //                 const SizedBox(height: 3),
    //                 Text(
    //                   "Phone Number : ${userData?["phone"] ?? "Phone Number"}",
    //                   style: TextStyle(fontSize: 18),
    //                 ),
    //                 // const SizedBox(height: 3),
    //               ],
    //             );
    //           },
    //         ),

    //         // Text(user?.displayName ?? "UserName"),
    //         // Text(user?.email ?? "Email"),
    //         //  Text(userData?["phone"] ?? "Phone Number"),
    //         const SizedBox(height: 20),
    //         SizedBox(
    //           width: 200,
    //           // height: 50,
    //           child: ElevatedButton(
    //             style: ElevatedButton.styleFrom(
    //               padding: const EdgeInsets.all(15),
    //               backgroundColor: Colors.amber,
    //             ),
    //             onPressed: _editProfile,
    //             child: const Text(
    //               "Edit Profile",
    //               style: TextStyle(color: Colors.white),
    //             ),
    //           ),
    //         ),

    //         const SizedBox(height: 30),
    //         const Divider(),
    //         ProfileMenuWidget(
    //           title: 'Settings',
    //           icon: Icons.settings_outlined,
    //           onPress: () {},
    //         ),
    //         ProfileMenuWidget(
    //           title: 'Billing Details',
    //           icon: Icons.wallet,
    //           onPress: () {},
    //         ),
    //         // ProfileMenuWidget(
    //         //   title: 'User Management',
    //         //   icon: Icons.supervised_user_circle,
    //         //   onPress: () {},
    //         // ),
    //         const Divider(color: Colors.grey),
    //         ProfileMenuWidget(
    //           title: 'Information',
    //           icon: Icons.info,
    //           onPress: () {},
    //         ),
    //         ProfileMenuWidget(
    //           title: 'Logout',
    //           icon: Icons.logout_outlined,
    //           textColor: Colors.red,
    //           endIcon: false,
    //           onPress: _signOut,
    //         ),
    //       ],
    //     ),
    //   ),
    // );
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E88E5), // same blue
        elevation: 0,
        centerTitle: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),
        title: const Text(
          "Profile",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(30),
        child: Column(
          children: [
            // Profile Picture
            SizedBox(
              height: 120,
              width: 120,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(100),
                child: user?.photoURL != null
                    ? Image.network(user!.photoURL!, fit: BoxFit.cover)
                    : Image.asset("assets/pic.jpeg", fit: BoxFit.cover),
              ),
            ),
            const SizedBox(height: 15),

            // User Details
            FutureBuilder<DocumentSnapshot>(
              future: _firestore.collection("users").doc(user!.uid).get(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const CircularProgressIndicator();
                }

                var userData = snapshot.data!.data() as Map<String, dynamic>?;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildUserInfo(
                      "Full Name",
                      userData?["fullName"] ?? "User Name",
                    ),
                    _buildUserInfo(
                      "Username",
                      userData?["username"] ?? "Username",
                    ),
                    _buildUserInfo("Email", user?.email ?? "Email"),
                    _buildUserInfo(
                      "Phone Number",
                      userData?["phone"] ?? "Phone Number",
                    ),
                  ],
                );
              },
            ),

            const SizedBox(height: 20),

            // Edit Profile Button
            SizedBox(
              width: 200,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.all(15),
                  backgroundColor: const Color(0xFF26A69A), // teal accent
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: _editProfile,
                child: const Text(
                  "Edit Profile",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Menu Section
            const Divider(),
            ProfileMenuWidget(
              title: 'Settings',
              icon: Icons.settings_outlined,
              onPress: () {},
            ),
            ProfileMenuWidget(
              title: 'Billing Details',
              icon: Icons.wallet,
              onPress: () {},
            ),
            const Divider(color: Colors.grey),
            ProfileMenuWidget(
              title: 'Information',
              icon: Icons.info,
              onPress: () {},
            ),
            ProfileMenuWidget(
              title: 'Logout',
              icon: Icons.logout_outlined,
              textColor: Colors.red,
              endIcon: false,
              onPress: _signOut,
            ),
          ],
        ),
      ),
    );
  }
}

Widget _buildUserInfo(String label, String value) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Row(
      children: [
        Text(
          "$label: ",
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(fontSize: 16, color: Colors.black87),
          ),
        ),
      ],
    ),
  );
}

class ProfileMenuWidget extends StatelessWidget {
  const ProfileMenuWidget({
    Key? key,
    required this.title,
    required this.icon,
    required this.onPress,
    this.endIcon = true,
    this.textColor,
  }) : super(key: key);

  final String title;
  final IconData icon;
  final VoidCallback onPress;
  final bool endIcon;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onPress,
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100),
          color: const Color.fromARGB(255, 76, 88, 122).withOpacity(0.1),
        ),
        child: Icon(icon, color: Colors.lightBlueAccent),
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
        ).apply(color: textColor),
      ),
      trailing: endIcon
          ? Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
                color: const Color.fromARGB(255, 76, 88, 122).withOpacity(0.1),
              ),
              child: const Icon(Icons.arrow_forward_ios, color: Colors.grey),
            )
          : null,
    );
  }
}

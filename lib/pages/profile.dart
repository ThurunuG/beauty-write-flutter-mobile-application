import 'dart:io';
import 'package:beauty_write_application/pages/comments.dart';
import 'package:beauty_write_application/pages/share.dart';
import 'package:beauty_write_application/pages/signin.dart';
import 'package:beauty_write_application/pages/settings.dart';
import 'package:beauty_write_application/service/shared_pref.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:random_string/random_string.dart';

// Profile Screen
class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  String? profile, name, email; // Variables to store profile image URL, name, and email
  final ImagePicker _picker = ImagePicker(); // Image picker instance to select images
  File? selectedImage; // Variable to store the selected image file

  // Function to get image from the camera
  Future<void> getImage() async {
    final image = await _picker.pickImage(source: ImageSource.camera); 

    if (image != null) {
      selectedImage = File(image.path); 
      setState(() {
        uploadItem(); 
      });
    }
  }

  // Function to upload the selected image to Firebase Storage
  Future<void> uploadItem() async {
    if (selectedImage != null) {
      try {
        String addId = randomAlphaNumeric(10); 

        Reference firebaseStorageRef =
            FirebaseStorage.instance.ref().child("profileImages").child(addId); 
        final UploadTask task = firebaseStorageRef.putFile(selectedImage!); 

        var downloadUrl = await (await task).ref.getDownloadURL(); 
        await SharedPreferenceHelper().saveUserProfile(downloadUrl); 
        setState(() {
          profile = downloadUrl; 
        });
      } catch (e) {
        print('Failed to upload image: $e');
      }
    }
  }

  // Function to get user profile data from shared preferences
  Future<void> getSharedPref() async {
    profile = await SharedPreferenceHelper().getUserProfile(); 
    name = await SharedPreferenceHelper().getUserName(); 
    email = await SharedPreferenceHelper().getUserEmail(); 
    setState(() {}); 
  }

  // Function to load user profile data
  Future<void> onLoad() async {
    await getSharedPref(); 
    setState(() {}); 
  }

  @override
  void initState() {
    super.initState();
    onLoad(); 
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context); 
    
    return Scaffold(
      body: name == null
          ? const Center(child: CircularProgressIndicator()) 
          : SingleChildScrollView(
              child: Column(
                children: [
                  Stack(
                    children: [
                      // Profile header
                      Container(
                        padding: const EdgeInsets.only(top: 45.0, left: 20.0, right: 20.0),
                        height: MediaQuery.of(context).size.height / 4.3,
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                          color: theme.primaryColor, 
                          borderRadius: BorderRadius.vertical(
                            bottom: Radius.elliptical(
                              MediaQuery.of(context).size.width, 105.0
                            ),
                          ),
                        ),
                      ),
                      Center(
                        child: Container(
                          margin: EdgeInsets.only(top: MediaQuery.of(context).size.height / 6.5),
                          child: Material(
                            elevation: 10.0, 
                            borderRadius: BorderRadius.circular(60),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(60), 
                              child: selectedImage == null
                                  ? GestureDetector(
                                      onTap: () {
                                        getImage(); 
                                      },
                                      child: profile == null
                                          ? Image.asset("images/user.png", height: 120, width: 120, fit: BoxFit.cover) 
                                          : Image.network(
                                              profile!,
                                              height: 120,
                                              width: 120,
                                              fit: BoxFit.cover,
                                            ),
                                    )
                                  : Image.file(selectedImage!, height: 120, width: 120, fit: BoxFit.cover), 
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 70.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              name ?? 'No Name', // Display user name
                              style: theme.textTheme.headlineSmall?.copyWith(
                                color: Colors.white, 
                                fontFamily: 'Poppins',
                              ) ?? TextStyle(),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20.0),
                  _buildProfileDetail("Name", name ?? 'No Name', Icons.person), // Display name
                  const SizedBox(height: 30.0),
                  _buildProfileDetail("Email", email ?? 'No Email', Icons.email), // Display email
                  const SizedBox(height: 30.0),
                  _buildActionButton("Comments", Icons.comment, () {
                    Navigator.push(
                        context, MaterialPageRoute(builder: (context) => const Comments())); // Navigate to Comments page
                  }),
                  const SizedBox(height: 30.0),
                  _buildActionButton("Share", Icons.share, () {
                    Navigator.push(
                        context, MaterialPageRoute(builder: (context) => const Share())); // Navigate to Share page
                  }),
                  const SizedBox(height: 30.0),
                  _buildActionButton("Settings", Icons.settings, () {
                    Navigator.push(
                        context, MaterialPageRoute(builder: (context) => const Settings())); // Navigate to Settings page
                  }),
                  const SizedBox(height: 30.0),
                  _buildActionButton("Logout", Icons.logout, () {
                    Navigator.pushReplacement(
                        context, MaterialPageRoute(builder: (context) => const Login())); // Navigate to Login page
                  }),
                ],
              ),
            ),
    );
  }

  // Widget to build profile detail sections
  Widget _buildProfileDetail(String title, String content, IconData icon) {
    final theme = Theme.of(context);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Material(
        borderRadius: BorderRadius.circular(10),
        elevation: 2.0,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 10.0),
          decoration: BoxDecoration(
            color: theme.cardColor, 
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              Icon(icon, color: theme.iconTheme.color), 
              const SizedBox(width: 20.0),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title, 
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: theme.textTheme.bodyLarge?.color,
                    ) ?? TextStyle(),
                  ),
                  Text(
                    content, 
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: theme.textTheme.bodyLarge?.color,
                    ) ?? TextStyle(),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget to build action buttons
  Widget _buildActionButton(String text, IconData icon, VoidCallback onPressed) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: onPressed, 
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Material(
          borderRadius: BorderRadius.circular(10),
          elevation: 2.0,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 10.0),
            decoration: BoxDecoration(
              color: theme.primaryColor, 
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                Icon(icon, color: Colors.white), 
                const SizedBox(width: 20.0),
                Text(
                  text, 
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                  ) ?? TextStyle(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

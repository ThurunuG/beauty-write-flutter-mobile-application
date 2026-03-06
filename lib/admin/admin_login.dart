import 'package:beauty_write_application/admin/home_admin.dart'; 
import 'package:cloud_firestore/cloud_firestore.dart'; 
import 'package:flutter/material.dart'; 

// Admin - Admin Login Screen
class AdminLogin extends StatefulWidget {
  const AdminLogin({super.key}); 

  @override
  State<AdminLogin> createState() => _AdminLoginState(); 
}

class _AdminLoginState extends State<AdminLogin> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>(); // Key for form validation

  // Controllers for input items
  final TextEditingController _usernameController = TextEditingController(); 
  final TextEditingController _passwordController = TextEditingController(); 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          _buildHeader(), // Build header with welcome text
          Expanded(
            child: SingleChildScrollView(
              child: Container(
                padding: const EdgeInsets.all(20.0),
                constraints: const BoxConstraints(maxWidth: 400), 
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.0), 
                  ),
                  elevation: 5.0, 
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Form(
                      key: _formKey, // Attach form key for validation
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _buildTextField(_usernameController, "Username"), 
                          const SizedBox(height: 16.0), 
                          _buildTextField(_passwordController, "Password", obscureText: true), 
                          const SizedBox(height: 20.0), 

                          // Login button
                          ElevatedButton(
                            onPressed: _loginAdmin, // Handle Admin Login function
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 14.0),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              backgroundColor: Colors.black, 
                            ),
                            child: const Text(
                              "Log In",
                              style: TextStyle(fontSize: 18.0), 
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          _buildFooter(), // Build footer with app name
        ],
      ),
    );
  }

  // Build header section with welcome message and instructions
  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 40.0),
      decoration: const BoxDecoration(
        color: Color.fromARGB(255, 62, 62, 62), 
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30.0),
          bottomRight: Radius.circular(30.0),
        ),
      ),
      child: const Column(
        children: [
          Text(
            "Welcome Admin!",
            style: TextStyle(
              color: Colors.white,
              fontSize: 28.0,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 10.0), 
          Text(
            "Please log in to continue",
            style: TextStyle(
              color: Colors.white70,
              fontSize: 16.0,
            ),
          ),
        ],
      ),
    );
  }

  // Build a text field with validation
  Widget _buildTextField(TextEditingController controller, String hintText, {bool obscureText = false}) {
    return TextFormField(
      controller: controller, 
      obscureText: obscureText, 
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter $hintText'; 
        }
        return null; 
      },
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0), 
        ),
        hintText: hintText, 
        contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0), 
      ),
    );
  }

  // Admin Login function
  void _loginAdmin() {
    if (!_formKey.currentState!.validate()) return; // Validate form fields

    // Query the Firestore database for admin credentials
    FirebaseFirestore.instance.collection("Admin").get().then((snapshot) {
      for (var result in snapshot.docs) {
        if (result.data()['id'] == _usernameController.text.trim() &&
            result.data()['password'] == _passwordController.text.trim()) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const HomeAdmin()),
          );
          return;
        }
      }
      // Show a snackbar message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Colors.orangeAccent,
          content: Text(
            "Incorrect username or password",
            style: TextStyle(fontSize: 18.0),
          ),
        ),
      );
    });
  }

  // Build footer section with the app name
  Widget _buildFooter() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20.0),
      decoration: const BoxDecoration(
        color: Color.fromARGB(255, 62, 62, 62), // Background color for the footer
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30.0),
          topRight: Radius.circular(30.0),
        ),
      ),
      child: const Center(
        child: Text(
          "Beauty Write",
          style: TextStyle(
            color: Colors.white,
            fontSize: 16.0,
          ),
        ),
      ),
    );
  }
}

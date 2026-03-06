import 'package:beauty_write_application/pages/bottomnav.dart'; 
import 'package:beauty_write_application/pages/forgotpassword.dart'; 
import 'package:beauty_write_application/pages/signup.dart'; 
import 'package:firebase_auth/firebase_auth.dart'; 
import 'package:flutter/material.dart';

// Login Screen
class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  // Variables to hold email and password values
  String email = "", password = "";

  // Controllers for the email and password text fields
  TextEditingController mailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();

  // Global key for form state management
  final _formkey = GlobalKey<FormState>();

  // Method to handle user login
  userLogin() async {
    try {
      // Attempt to sign in with Firebase authentication
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      // Navigate to BottomNav if login is successful
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const BottomNav()),
      );
    } on FirebaseAuthException catch (e) {
      // Handle Firebase authentication exceptions
      print('FirebaseAuthException: ${e.code}');
      String message = '';

      switch (e.code) {
        case 'user-not-found':
          message = "No User Found for that Email";
          break;
        case 'wrong-password':
          message = "Wrong Password Provided by User";
          break;
        default:
          message = "An error occurred: ${e.message}";
      }

      // Show error message using SnackBar
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.orangeAccent,
          content: Text(
            message,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 18.0),
          ),
        ),
      );
    } catch (e) {
      // Handle any other exceptions
      print('General Exception: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.redAccent,
          content: Text(
            "An unexpected error occurred.",
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 18.0),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context); 

    return Scaffold(
      resizeToAvoidBottomInset: false, 
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Display login image
            Container(
              width: MediaQuery.of(context).size.width,
              child: Image.asset(
                "images/login.png",
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 30.0), 
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Form(
                key: _formkey, // Key for form validation
                child: Column(
                  children: [
                    // Email input field
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 2.0, horizontal: 30.0),
                      decoration: BoxDecoration(
                        color: theme.cardColor, 
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: TextFormField(
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please Enter E-mail'; 
                          }
                          return null;
                        },
                        controller: mailcontroller,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "Email",
                          hintStyle: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.textTheme.bodyMedium?.color?.withOpacity(0.6),
                            fontSize: 18.0,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30.0), 
                    // Password input field
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 2.0, horizontal: 30.0),
                      decoration: BoxDecoration(
                        color: theme.cardColor, 
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: TextFormField(
                        controller: passwordcontroller,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please Enter Password'; 
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "Password",
                          hintStyle: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.textTheme.bodyMedium?.color?.withOpacity(0.6),
                            fontSize: 18.0,
                          ),
                        ),
                        obscureText: true, 
                      ),
                    ),
                    const SizedBox(height: 30.0), 
                    // Sign In button
                    GestureDetector(
                      onTap: () {
                        if (_formkey.currentState!.validate()) {
                          // Update state with current text field values
                          setState(() {
                            email = mailcontroller.text;
                            password = passwordcontroller.text;
                          });
                          userLogin(); // Attempt to login
                        }
                      },
                      child: Container(
                        width: MediaQuery.of(context).size.width,
                        padding: const EdgeInsets.symmetric(vertical: 13.0, horizontal: 30.0),
                        decoration: BoxDecoration(
                          color: theme.primaryColor, 
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Center(
                          child: Text(
                            "Sign In",
                            style: theme.textTheme.titleLarge?.copyWith(
                              color: Colors.white,
                              fontSize: 22.0,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20.0), 
            // Forgot password link
            GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const Forgotpassword()));
              },
              child: Text(
                "Forgot Password?",
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.textTheme.bodyMedium?.color?.withOpacity(0.7),
                  fontSize: 18.0,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 40.0), 
            // Signup link
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Don't have an account?",
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.textTheme.bodyMedium?.color?.withOpacity(0.7),
                    fontSize: 18.0,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(width: 5.0), 
                GestureDetector(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const Signup()));
                  },
                  child: Text(
                    "SignUp",
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: theme.primaryColor, 
                      fontSize: 20.0,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

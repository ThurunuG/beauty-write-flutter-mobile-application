import 'package:firebase_auth/firebase_auth.dart';

// Class to handle authentication-related methods
class AuthMethods {
  // Instance of FirebaseAuth to interact with Firebase authentication
  final FirebaseAuth auth = FirebaseAuth.instance;

  // Method to get the currently signed-in user
  Future<User?> getCurrentUser() async {
    return await auth.currentUser;
  }

  // Method to sign out the currently signed-in user
  Future<void> signOut() async {
    await FirebaseAuth.instance.signOut();
  }

  // Method to delete the currently signed-in user
  Future<void> deleteUser() async {
    User? user = await FirebaseAuth.instance.currentUser;
    user?.delete();
  }
}

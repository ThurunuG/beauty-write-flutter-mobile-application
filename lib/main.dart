import 'package:beauty_write_application/admin/admin_login.dart';
import 'package:beauty_write_application/pages/welcome.dart';
import 'package:beauty_write_application/widget/app_constant.dart';
import 'package:beauty_write_application/widget/app_theme.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); 
  
  // Initialize Stripe with the publishable key for payment processing.
  Stripe.publishableKey = publishableKey;
  
  // Initialize Firebase for authentication and other Firebase services.
  await Firebase.initializeApp();
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, 
      title: 'Beauty Write Application', 
      theme: AppTheme.lightTheme, 
      darkTheme: AppTheme.darkTheme, 
      themeMode: ThemeMode.system, 
      home: const Welcome(), 
    );
  }
}

import 'package:flutter/material.dart';
import 'package:beauty_write_application/pages/onboard.dart'; 

// Welcome Screen
class Welcome extends StatefulWidget {
  const Welcome({super.key});

  @override
  State<Welcome> createState() => _WelcomeState();
}

class _WelcomeState extends State<Welcome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Image
          Positioned.fill(
            child: Image.asset(
              'images/background.jpg', 
              fit: BoxFit.cover, 
            ),
          ),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withOpacity(0.6), 
                    Colors.black.withOpacity(0.3), 
                  ],
                  begin: Alignment.topCenter, 
                  end: Alignment.bottomCenter, 
                ),
              ),
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center, 
              children: [
                // Logo
                Image.asset(
                  'images/logo.png', 
                  width: 150, 
                  height: 150, 
                ),
                const SizedBox(height: 20), 
                // Description Text
                Text(
                  'Welcome to Beauty Write!',
                  style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                    color: Colors.white, 
                    shadows: [
                      Shadow(
                        blurRadius: 8.0, 
                        color: Colors.black.withOpacity(0.5), 
                        offset: const Offset(0, 2), 
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10), 
                Text(
                  'Make your stationery experience more enjoyable!',
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: Colors.white70, 
                    shadows: [
                      Shadow(
                        blurRadius: 8.0, 
                        color: Colors.black.withOpacity(0.5), 
                        offset: const Offset(0, 2), 
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center, 
                ),
                const SizedBox(height: 30), 
                // Get Started Button
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(builder: (context) => const Onboard()),
                    );
                  },
                  child: Text('Get Started'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).elevatedButtonTheme.style?.backgroundColor?.resolve(<MaterialState>{}), 
                    foregroundColor: Theme.of(context).elevatedButtonTheme.style?.foregroundColor?.resolve(<MaterialState>{}), 
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15), 
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10), 
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


import 'package:flutter/material.dart';
import 'package:beauty_write_application/pages/signup.dart';
import 'package:beauty_write_application/widget/content_model.dart';

// Onboard Screen
class Onboard extends StatefulWidget {
  const Onboard({super.key});

  @override
  State<Onboard> createState() => _OnboardState();
}

class _OnboardState extends State<Onboard> {
  // Current index of the PageView.
  int currentIndex = 0;

  // Controller for the PageView to manage page changes programmatically.
  late PageController _controller;

  @override
  void initState() {
    super.initState();
    // Initialize PageController with the initial page set to 0.
    _controller = PageController(initialPage: 0);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isLandscape = MediaQuery.of(context).orientation == Orientation.landscape;

    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _controller,
              itemCount: contents.length, 
              onPageChanged: (int index) {
                setState(() {
                  currentIndex = index;
                });
              },
              itemBuilder: (_, i) {
                return Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: isLandscape ? 30.0 : 20.0, 
                    vertical: 20.0,
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Display the image for the current page.
                        Image.asset(
                          contents[i].image,
                          width: screenWidth,
                          height: isLandscape ? screenHeight * 0.6 : 450, 
                          fit: BoxFit.cover, 
                        ),
                        const SizedBox(height: 20.0),
                        // Display the title for the current page.
                        Text(
                          contents[i].title,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                            color: Theme.of(context).textTheme.headlineMedium!.color,
                          ),
                        ),
                        const SizedBox(height: 20.0),
                        // Display the description for the current page.
                        Text(
                          contents[i].description,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                            color: Theme.of(context).textTheme.bodyMedium!.color,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          // Indicator dots for the current page.
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              contents.length,
              (index) => buildDot(index),
            ),
          ),
          // Button to navigate to the next page or start the signup process.
          GestureDetector(
            onTap: () {
              if (currentIndex == contents.length - 1) {
                // Navigate to Signup page if on the last page.
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const Signup()),
                );
              } else {
                // Otherwise, go to the next page in the PageView.
                _controller.nextPage(
                  duration: const Duration(milliseconds: 100),
                  curve: Curves.bounceIn,
                );
              }
            },
            child: Container(
              decoration: BoxDecoration(
                color: Theme.of(context).elevatedButtonTheme.style?.backgroundColor?.resolve(<MaterialState>{}), 
                borderRadius: BorderRadius.circular(20),
              ),
              height: 60,
              margin: const EdgeInsets.all(40),
              width: double.infinity,
              child: Center(
                child: Text(
                  currentIndex == contents.length - 1 ? "Start" : "Next",
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    color: Colors.white,
                    fontSize: 20.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Build a dot indicator for the PageView based on the current page.
  Widget buildDot(int index) {
    return Container(
      height: 10.0,
      width: currentIndex == index ? 18 : 7, 
      margin: const EdgeInsets.only(right: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        color: Theme.of(context).dividerColor, 
      ),
    );
  }
}

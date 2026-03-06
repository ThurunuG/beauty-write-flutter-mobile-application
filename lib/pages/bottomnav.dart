import 'package:beauty_write_application/pages/home.dart';
import 'package:beauty_write_application/pages/order.dart';
import 'package:beauty_write_application/pages/profile.dart';
import 'package:beauty_write_application/pages/wallet.dart';
import 'package:flutter/material.dart';

// Bottom Navigation Bar
class BottomNav extends StatefulWidget {
  const BottomNav({super.key});

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  // Index of the currently selected bottom navigation bar item
  int _currentIndex = 0;

  // List of pages to be displayed in the body of the Scaffold
  final List<Widget> _pages = [
    const Home(),
    const Wallet(),
    const Order(),
    const Profile(),
  ];

  // Method to handle item taps in the bottom navigation bar
  void _onItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Display the current page based on the selected index
      body: _pages[_currentIndex],

      // Bottom navigation bar with navigation items
      bottomNavigationBar: BottomNavigationBar(

        backgroundColor: Theme.of(context).bottomNavigationBarTheme.backgroundColor,
        selectedItemColor: Theme.of(context).bottomNavigationBarTheme.selectedItemColor,
        unselectedItemColor: Theme.of(context).bottomNavigationBarTheme.unselectedItemColor,

        currentIndex: _currentIndex,
        onTap: _onItemTapped,

        type: BottomNavigationBarType.fixed,

        // List of items in the bottom navigation bar
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
            tooltip: 'Go to Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.wallet),
            label: 'Wallet',
            tooltip: 'View Wallet',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Order',
            tooltip: 'Check Orders',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
            tooltip: 'View Profile',
          ),
        ],

        showUnselectedLabels: true,
        selectedLabelStyle: Theme.of(context).bottomNavigationBarTheme.selectedLabelStyle,
        unselectedLabelStyle: Theme.of(context).bottomNavigationBarTheme.unselectedLabelStyle,
        elevation: Theme.of(context).bottomNavigationBarTheme.elevation,
      ),
    );
  }
}

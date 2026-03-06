import 'package:beauty_write_application/admin/add_stationery.dart'; 
import 'package:flutter/material.dart'; 

// Admin - Home Admin Screen
class HomeAdmin extends StatefulWidget {
  const HomeAdmin({super.key}); 

  @override
  State<HomeAdmin> createState() => _HomeAdminState(); 
}

class _HomeAdminState extends State<HomeAdmin> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false, 
      body: Column(
        children: [
          _buildTopDesign(), // Build and display the top design section
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(20.0), 
              child: Column(
                children: [
                  const SizedBox(height: 50.0), 
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const AddStationery()),
                      );
                    },
                    child: Material(
                      elevation: 8.0, 
                      borderRadius: BorderRadius.circular(12.0), 
                      child: Container(
                        padding: const EdgeInsets.all(0),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 62, 62, 62), 
                          borderRadius: BorderRadius.circular(12.0), 
                        ),
                        child: Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(6.0), 
                              child: Image.asset(
                                "images/add.png", 
                                height: 60,
                                width: 60,
                                fit: BoxFit.cover, 
                              ),
                            ),
                            const SizedBox(width: 20.0), 
                            const Expanded(
                              child: Text(
                                "Add Stationery Items",
                                style: TextStyle(
                                  color: Colors.white, 
                                  fontSize: 20.0, 
                                  fontWeight: FontWeight.bold, 
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Build the top design section of the screen
  Widget _buildTopDesign() {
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
            "Admin Dashboard",
            style: TextStyle(
              color: Colors.white, 
              fontSize: 28.0, 
              fontWeight: FontWeight.bold, 
            ),
          ),
          SizedBox(height: 10.0), 
          Text(
            "Make Beauty Write Better!",
            style: TextStyle(
              color: Colors.white70, 
              fontSize: 16.0, 
            ),
          ),
        ],
      ),
    );
  }

}

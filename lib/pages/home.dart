import 'package:flutter/material.dart';
import 'package:beauty_write_application/pages/details.dart';
import 'package:beauty_write_application/pages/offers.dart';
import 'package:beauty_write_application/pages/brands.dart'; 
import 'package:beauty_write_application/service/database.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

// Home Screen
class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  // Variables to manage the selected category
  bool paperProducts = true, writingProducts = false, colourProducts = false, schoolProducts = false, officeProducts = false, markers = false;
  
  // Stream for fetching stationery items
  Stream? stationeryitemStream;

  // Method to initialize and load data
  Future<void> ontheload() async {
    // Set default category to "Paper Products"
    stationeryitemStream = await DatabaseMethods().getStationeryItem("Paper Products");
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    ontheload(); 
  }

  // Method to build the grid of items
  Widget allItemsGrid() {
    return StreamBuilder(
      stream: stationeryitemStream,
      builder: (context, AsyncSnapshot snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator()); // Show loading indicator if no data
        }

        var itemCount = snapshot.data.docs.length; 

        return GridView.builder(
          padding: EdgeInsets.zero,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12.0,
            mainAxisSpacing: 12.0,
            childAspectRatio: 0.65,
          ),
          itemCount: itemCount,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            DocumentSnapshot ds = snapshot.data.docs[index]; // Document snapshot for each item

            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Details(
                      detail: ds["Detail"],
                      name: ds["Name"],
                      price: ds["Price"],
                      image: ds["Image"],
                    ),
                  ),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(
                    colors: [Theme.of(context).cardColor, Colors.blue.shade50],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Theme.of(context).primaryColor.withOpacity(0.2),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Material(
                  elevation: 8.0,
                  borderRadius: BorderRadius.circular(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min, 
                    children: [
                      Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Image.network(
                              ds["Image"],
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Positioned.fill(
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [Colors.black.withOpacity(0.3), Colors.transparent],
                                  begin: Alignment.bottomCenter,
                                  end: Alignment.topCenter,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(12.0, 8.0, 12.0, 8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              ds["Name"],
                              style: TextStyle(
                                fontSize: 16.0,
                                fontWeight: FontWeight.bold,
                                color: Theme.of(context).primaryColor,
                              ),
                            ),
                            const SizedBox(height: 5.0),
                            Text(
                              "\$" + ds["Price"],
                              style: TextStyle(
                                fontSize: 16.0,
                                fontWeight: FontWeight.bold,
                                color: Theme.of(context).primaryColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text(
          'Beauty Write',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18.0,
            fontWeight: FontWeight.w500,
          ),
        ),
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        actions: [
          IconButton(
            icon: const Icon(
              Icons.help,
              color: Colors.white,
            ),
            onPressed: () {
              // Show a dialog with help information
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text("Help & Support"),
                  content: const SingleChildScrollView(
                    child: ListBody(
                      children: <Widget>[
                        Text("Need help? Here are some options:"),
                        SizedBox(height: 10.0),
                        Text("1. Browse our FAQs section."),
                        Text("2. Contact our support team via email."),
                        Text("3. Check out our user guide."),
                      ],
                    ),
                  ),
                  actions: <Widget>[
                    TextButton(
                      child: const Text("Close"),
                      onPressed: () {
                        Navigator.of(context).pop(); // Close the dialog
                      },
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildBanner(), // Banner section
              const SizedBox(height: 30.0),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "Best Stationeries",
                      style: TextStyle(
                        fontSize: 24.0,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).textTheme.headlineMedium!.color,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const Brands()),
                      );
                    },
                    child: Text(
                      "View Brands",
                      style: TextStyle(
                        color: Theme.of(context).primaryColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 14.0,
                      ),
                    ),
                  ),
                ],
              ),
              Text(
                "Discover and Get Great Stationery",
                style: TextStyle(
                  fontSize: 16.0,
                  color: Theme.of(context).textTheme.bodyMedium!.color,
                ),
              ),
              const SizedBox(height: 20.0),
              Container(
                margin: const EdgeInsets.only(bottom: 30.0),
                child: showItem(), // Category filter
              ),
              const SizedBox(height: 20.0),
              SizedBox(
                child: allItemsGrid(), // Display items grid
              ),
              const SizedBox(height: 10.0),
            ],
          ),
        ),
      ),
    );
  }

  // Widget to build the promotional banner
  Widget _buildBanner() {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.lightBlue.shade100, Colors.lightBlue.shade300, Colors.lightBlue.shade500],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          stops: [0.2, 0.5, 0.8],
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                'images/banner.png',
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 10.0),
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Limited Time Offer!",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8.0),
                const Text(
                  "Get up to 20% off on all items. Hurry up and grab the best deals!",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 16.0,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 10.0),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                        context, MaterialPageRoute(builder: (context) => const Offers()));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Theme.of(context).primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    "Shop Now",
                    style: TextStyle(
                      fontSize: 16.0,
                      fontWeight: FontWeight.bold,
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

  // Widget to build category filter
  Widget showItem() {
    return SizedBox(
      height: 50.0, 
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            _buildItem(
              isActive: paperProducts,
              text: 'Paper Products',
              onTap: () async {
                setState(() {
                  paperProducts = true;
                  writingProducts = false;
                  colourProducts = false;
                  schoolProducts = false;
                  officeProducts = false;
                  markers = false;
                });
                stationeryitemStream = await DatabaseMethods().getStationeryItem("Paper Products");
              },
            ),
            const SizedBox(width: 16.0), 
            _buildItem(
              isActive: writingProducts,
              text: 'Writing Products',
              onTap: () async {
                setState(() {
                  paperProducts = false;
                  writingProducts = true;
                  colourProducts = false;
                  schoolProducts = false;
                  officeProducts = false;
                  markers = false;
                });
                stationeryitemStream = await DatabaseMethods().getStationeryItem("Writing Products");
              },
            ),
            const SizedBox(width: 16.0), 
            _buildItem(
              isActive: colourProducts,
              text: 'Colour Products',
              onTap: () async {
                setState(() {
                  paperProducts = false;
                  writingProducts = false;
                  colourProducts = true;
                  schoolProducts = false;
                  officeProducts = false;
                  markers = false;
                });
                stationeryitemStream = await DatabaseMethods().getStationeryItem("Colour Products");
              },
            ),
            const SizedBox(width: 16.0), 
            _buildItem(
              isActive: schoolProducts,
              text: 'School Products',
              onTap: () async {
                setState(() {
                  paperProducts = false;
                  writingProducts = false;
                  colourProducts = false;
                  schoolProducts = true;
                  officeProducts = false;
                  markers = false;
                });
                stationeryitemStream = await DatabaseMethods().getStationeryItem("School Products");
              },
            ),
            const SizedBox(width: 16.0), 
            _buildItem(
              isActive: officeProducts,
              text: 'Office Products',
              onTap: () async {
                setState(() {
                  paperProducts = false;
                  writingProducts = false;
                  colourProducts = false;
                  schoolProducts = false;
                  officeProducts = true;
                  markers = false;
                });
                stationeryitemStream = await DatabaseMethods().getStationeryItem("Office Products");
              },
            ),
            const SizedBox(width: 16.0), 
            _buildItem(
              isActive: markers,
              text: 'Markers',
              onTap: () async {
                setState(() {
                  paperProducts = false;
                  writingProducts = false;
                  colourProducts = false;
                  schoolProducts = false;
                  officeProducts = false;
                  markers = true;
                });
                stationeryitemStream = await DatabaseMethods().getStationeryItem("Markers");
              },
            ),
          ],
        ),
      ),
    );
  }

  // Widget to build individual category item
  Widget _buildItem({
    required bool isActive,
    required String text,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: () {
        onTap();
        setState(() {});
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), 
        decoration: BoxDecoration(
          gradient: isActive
              ? LinearGradient(
                  colors: [Theme.of(context).primaryColorLight, Theme.of(context).primaryColor],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          color: isActive ? Theme.of(context).primaryColorDark : Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(10), 
          border: Border.all(
            color: isActive ? Theme.of(context).primaryColorLight : Colors.grey.shade300,
            width: 1.5, 
          ),
          boxShadow: isActive
              ? [
                  BoxShadow(
                    color: Theme.of(context).primaryColorLight.withOpacity(0.3),
                    blurRadius: 6,
                    offset: const Offset(1, 1),
                  ),
                ]
              : [],
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: isActive ? Colors.white : Theme.of(context).textTheme.bodyLarge!.color,
              fontSize: 14, 
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}

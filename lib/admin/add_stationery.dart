import 'dart:io'; 

import 'package:beauty_write_application/service/database.dart'; 
import 'package:beauty_write_application/widget/widget_support.dart'; 
import 'package:firebase_storage/firebase_storage.dart'; 
import 'package:flutter/material.dart'; 
import 'package:image_picker/image_picker.dart'; 
import 'package:random_string/random_string.dart'; 

// Admin - Add Stationery Screen
class AddStationery extends StatefulWidget {
  const AddStationery({super.key});

  @override
  State<AddStationery> createState() => _AddStationeryState();
}

class _AddStationeryState extends State<AddStationery> {
  // List of stationery categories for the dropdown
  final List<String> stationeryitems = [
    'Paper Products', 
    'Writing Products', 
    'Colour Products', 
    'School Products', 
    'Office Products', 
    'Markers'
  ];
  String? value; // Selected category from dropdown

  // Controllers for input items
  TextEditingController namecontroller = TextEditingController(); 
  TextEditingController pricecontroller = TextEditingController(); 
  TextEditingController detailcontroller = TextEditingController();
  final ImagePicker _picker = ImagePicker(); // Instance of ImagePicker for selecting images
  File? selectedImage; // Variable to hold the selected image

  // Function to pick an image from gallery
  Future getImage() async {
    var image = await _picker.pickImage(source: ImageSource.gallery); 
    if (image != null) {
      selectedImage = File(image.path); 
      setState(() {}); 
    }
  }

  // Function to upload item details and image to Firebase
  uploadItem() async {
    if (selectedImage != null &&
        namecontroller.text.isNotEmpty &&
        pricecontroller.text.isNotEmpty &&
        detailcontroller.text.isNotEmpty) {
      String addId = randomAlphaNumeric(10); 

      // Reference to Firebase Storage
      Reference firebaseStorageRef =
          FirebaseStorage.instance.ref().child("blogImages").child(addId);
      final UploadTask task = firebaseStorageRef.putFile(selectedImage!);

      var downloadUrl = await (await task).ref.getDownloadURL();

      // Create a map with item details
      Map<String, dynamic> addItem = {
        "Image": downloadUrl,
        "Name": namecontroller.text,
        "Price": pricecontroller.text,
        "Detail": detailcontroller.text
      };

      // Add the item details to the database
      await DatabaseMethods().addStationeryItem(addItem, value!).then((value) {
        // Show a Snackbar message 
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: Colors.orangeAccent,
            content: Text(
              "Stationery Item has been added Successfully",
              style: TextStyle(fontSize: 18.0),
            ),
          ),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 62, 62, 62),  
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context); 
          },
          child: const Icon(
            Icons.arrow_back_outlined,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        title: const Text(
          "Add Stationery Products",
          style: TextStyle(
            color: Colors.white,
            fontSize: 28.0,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          margin: const EdgeInsets.only(
            left: 20.0, 
            right: 20.0, 
            top: 20.0, 
            bottom: 50.0
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Upload the Item Picture",
                style: TextStyle(
                  color: Color.fromARGB(255, 146, 145, 145), 
                  fontSize: 18.0, 
                  fontWeight: FontWeight.w500, 
                  fontFamily: 'Poppins'
                ),
              ),
              const SizedBox(height: 20.0),
              // Display placeholder or selected image
              selectedImage == null
                  ? GestureDetector(
                      onTap: () {
                        getImage(); 
                      },
                      child: Center(
                        child: Material(
                          elevation: 4.0,
                          borderRadius: BorderRadius.circular(20),
                          child: Container(
                            width: 150,
                            height: 150,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: const Color.fromARGB(255, 114, 114, 114), 
                                width: 1.5
                              ),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Icon(
                              Icons.camera_alt_outlined,
                              color: Color.fromARGB(255, 146, 145, 145),
                            ),
                          ),
                        ),
                      ),
                    )
                  : Center(
                      child: Material(
                        elevation: 4.0,
                        borderRadius: BorderRadius.circular(20),
                        child: Container(
                          width: 150,
                          height: 150,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.black, width: 1.5),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Image.file(
                              selectedImage!,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ),
              const SizedBox(height: 30.0),
              // Input for item name
              const Text(
                "Item Name",
                style: TextStyle(
                  color: Color.fromARGB(255, 146, 145, 145), 
                  fontSize: 18.0, 
                  fontWeight: FontWeight.w500, 
                  fontFamily: 'Poppins'
                ),
              ),
              const SizedBox(height: 10.0),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 165, 165, 165),
                    borderRadius: BorderRadius.circular(10)),
                child: TextField(
                  controller: namecontroller,
                  decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: "Enter Item Name",
                      hintStyle: AppWidget.lightTextFieldStyle()), 
                ),
              ),
              const SizedBox(height: 30.0),
              // Input for item price
              const Text(
                "Item Price",
                style: TextStyle(
                  color: Color.fromARGB(255, 146, 145, 145), 
                  fontSize: 18.0, 
                  fontWeight: FontWeight.w500, 
                  fontFamily: 'Poppins'
                ),
              ),
              const SizedBox(height: 10.0),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 165, 165, 165),
                    borderRadius: BorderRadius.circular(10)),
                child: TextField(
                  controller: pricecontroller,
                  decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: "Enter Item Price",
                      hintStyle: AppWidget.lightTextFieldStyle()), // Use custom text field style
                ),
              ),
              const SizedBox(height: 30.0),
              // Input for item details
              const Text(
                "Item Detail",
                style: TextStyle(
                  color: Color.fromARGB(255, 146, 145, 145), 
                  fontSize: 18.0, 
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Poppins'
                ),
              ),
              const SizedBox(height: 10.0),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 165, 165, 165),
                    borderRadius: BorderRadius.circular(10)),
                child: TextField(
                  maxLines: 6,
                  controller: detailcontroller,
                  decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: "Enter Item Detail",
                      hintStyle: AppWidget.lightTextFieldStyle()), // Use custom text field style
                ),
              ),
              const SizedBox(height: 20.0),
              // Dropdown to select category
              const Text(
                "Select Category",
                style: TextStyle(
                  color: Color.fromARGB(255, 146, 145, 145), 
                  fontSize: 18.0, 
                  fontWeight: FontWeight.w500, 
                  fontFamily: 'Poppins'
                ),
              ),
              const SizedBox(height: 20.0),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 146, 145, 145),
                    borderRadius: BorderRadius.circular(10)),
                child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      items: stationeryitems
                          .map((item) => DropdownMenuItem<String>(
                              value: item,
                              child: Text(
                                item,
                                style: const TextStyle(
                                    fontSize: 18.0, color: Colors.black),
                              )))
                          .toList(),
                      onChanged: ((value) => setState(() {
                        this.value = value; // Update selected category
                      })),
                      dropdownColor: const Color.fromARGB(255, 146, 145, 145),
                      hint: const Text(
                        "Select Category",
                        style: TextStyle(
                          color: Color.fromARGB(255, 56, 55, 55)
                        ),
                      ),
                      iconSize: 36,
                      icon: const Icon(
                        Icons.arrow_drop_down,
                        color: Color.fromARGB(255, 102, 102, 102),
                      ),
                      value: value,
                    )),
              ),
              const SizedBox(height: 30.0),
              // Add button
              GestureDetector(
                onTap: (){
                  uploadItem(); 
                },
                child: Center(
                  child: Material(
                    elevation: 5.0,
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 5.0),
                      width: 150,
                      decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 39, 39, 39),
                          borderRadius: BorderRadius.circular(10)),
                      child: const Center(
                        child: Text(
                          "Add",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 22.0,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

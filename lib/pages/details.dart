import 'package:flutter/material.dart';
import 'package:beauty_write_application/service/database.dart';
import 'package:beauty_write_application/service/shared_pref.dart';

// Details Screen
class Details extends StatefulWidget {
  final String image, name, detail, price;

  Details({
    required this.detail,
    required this.image,
    required this.name,
    required this.price,
  });

  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {
  int a = 1, total = 0; 
  String? id; 

  // Fetch user ID from shared preferences
  Future<void> getthesharedpref() async {
    id = await SharedPreferenceHelper().getUserId();
    setState(() {}); 
  }

  // Load initial data
  Future<void> ontheload() async {
    await getthesharedpref();
    setState(() {}); 
  }

  @override
  void initState() {
    super.initState();
    ontheload(); 
    total = int.parse(widget.price); 
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context); 

    return Scaffold(
      appBar: AppBar(
        backgroundColor: theme.appBarTheme.backgroundColor,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: theme.appBarTheme.iconTheme?.color,
          ),
          onPressed: () {
            Navigator.pop(context); 
          },
        ),
        title: Text(
          'Details',
          style: theme.appBarTheme.titleTextStyle,
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          margin: const EdgeInsets.only(top: 10.0, left: 20.0, right: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16.0),
                child: Image.network(
                  widget.image,
                  width: double.infinity,
                  height: MediaQuery.of(context).size.height / 3,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 15.0),
              // Quantity and price adjustment section
              Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.name,
                        style: theme.textTheme.headlineSmall, 
                      ),
                    ],
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () {
                      if (a > 1) {
                        --a; 
                        total = total - int.parse(widget.price); 
                      }
                      setState(() {}); 
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: theme.primaryColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        Icons.remove,
                        color: theme.iconTheme.color,
                      ),
                    ),
                  ),
                  const SizedBox(width: 20.0),
                  Text(
                    a.toString(),
                    style: theme.textTheme.headlineSmall, 
                  ),
                  const SizedBox(width: 20.0),
                  GestureDetector(
                    onTap: () {
                      ++a; 
                      total = total + int.parse(widget.price); 
                      setState(() {}); 
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: theme.primaryColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        Icons.add,
                        color: theme.iconTheme.color,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20.0),
              // Display item details
              Text(
                widget.detail,
                style: theme.textTheme.bodyLarge, 
              ),
              const SizedBox(height: 30.0),
              // Delivery time information
              Row(
                children: [
                  Text(
                    "Delivery Time",
                    style: theme.textTheme.titleMedium, 
                  ),
                  const SizedBox(width: 25.0),
                  Icon(
                    Icons.alarm,
                    color: theme.primaryColor,
                  ),
                  const SizedBox(width: 5.0),
                  Text(
                    "30 min",
                    style: theme.textTheme.titleMedium, 
                  ),
                ],
              ),
              const SizedBox(height: 30.0),
              // Total price and add to cart button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Total Price",
                        style: theme.textTheme.titleMedium, 
                      ),
                      Text(
                        "\$" + total.toString(),
                        style: theme.textTheme.headlineSmall, 
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: () async {
                      // Prepare data to add to cart
                      Map<String, dynamic> addStationerytoCart = {
                        "Name": widget.name,
                        "Quantity": a.toString(),
                        "Total": total.toString(),
                        "Image": widget.image,
                      };
                      await DatabaseMethods().addStationeryToCart(addStationerytoCart, id!);
                      // Show a snackbar to confirm addition to cart
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          backgroundColor: Colors.orangeAccent,
                          content: Text(
                            "Stationery Added to Cart",
                            style: theme.textTheme.bodyLarge, 
                          ),
                        ),
                      );
                    },
                    child: Container(
                      width: MediaQuery.of(context).size.width / 2,
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: theme.primaryColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            "Add to cart",
                            style: theme.textTheme.bodyLarge
                          ),
                          const SizedBox(width: 30.0),
                          Container(
                            padding: const EdgeInsets.all(3),
                            decoration: BoxDecoration(
                              color: Colors.black,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(
                              Icons.shopping_cart_outlined,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: 10.0),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

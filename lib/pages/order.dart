import 'dart:async';
import 'package:beauty_write_application/service/database.dart';
import 'package:beauty_write_application/service/shared_pref.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

// Order Screen
class Order extends StatefulWidget {
  const Order({super.key});

  @override
  State<Order> createState() => _OrderState();
}

class _OrderState extends State<Order> {
  String? id, wallet; 
  int total = 0; 

  // Starts a timer that triggers a state update after 3 seconds
  void startTimer() {
    Timer(Duration(seconds: 3), () {
      setState(() {});
    });
  }

  // Retrieves user ID and wallet balance from shared preferences
  Future<void> getSharedPref() async {
    id = await SharedPreferenceHelper().getUserId();
    wallet = await SharedPreferenceHelper().getUserWallet();
    setState(() {}); 
  }

  // Loads data from Firestore and initializes the stream for the cart
  Future<void> onTheLoad() async {
    await getSharedPref(); 
    stationeryStream = await DatabaseMethods().getStationeryCart(id!); 
    setState(() {}); 
  }

  @override
  void initState() {
    super.initState();
    onTheLoad(); 
    startTimer(); 
  }

  // Stream to listen to changes in the user's cart
  Stream<QuerySnapshot>? stationeryStream;

  // Updates the total price of the cart items
  Future<void> updateTotal() async {
    int newTotal = 0;
    final cartItems = await FirebaseFirestore.instance
        .collection('users')
        .doc(id)
        .collection('Cart')
        .get();
    // Sum the total price of all items in the cart
    for (var doc in cartItems.docs) {
      newTotal += int.parse(doc['Total']);
    }
    setState(() {
      total = newTotal; 
    });
  }

  // Clears all items from the cart
  Future<void> clearCart() async {
    final cartItems = await FirebaseFirestore.instance
        .collection('users')
        .doc(id)
        .collection('Cart')
        .get();
    for (var doc in cartItems.docs) {
      await doc.reference.delete();
    }
  }

  // Builds the cart view using a StreamBuilder
  Widget stationeryCart() {
    return StreamBuilder(
      stream: stationeryStream, 
      builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {
        if (snapshot.hasData) {
          // Trigger total update after frame is rendered
          WidgetsBinding.instance.addPostFrameCallback((_) {
            updateTotal();
          });

          // Build a list view of cart items
          return ListView.builder(
            padding: EdgeInsets.zero,
            itemCount: snapshot.data!.docs.length,
            shrinkWrap: true,
            scrollDirection: Axis.vertical,
            itemBuilder: (context, index) {
              DocumentSnapshot ds = snapshot.data!.docs[index];
              return Container(
                margin: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 20.0),
                child: Material(
                  elevation: 5.0, 
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    child: Row(
                      children: [
                        // Display item quantity
                        Container(
                          height: 90,
                          width: 40,
                          decoration: BoxDecoration(
                            border: Border.all(color: Theme.of(context).dividerColor),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Center(child: Text(ds["Quantity"], style: Theme.of(context).textTheme.bodyLarge)),
                        ),
                        const SizedBox(width: 20.0),
                        // Display item image
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.network(
                            ds["Image"],
                            height: 90,
                            width: 90,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 20.0),
                        // Display item name and total price
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                ds["Name"],
                                style: Theme.of(context).textTheme.bodyLarge,
                              ),
                              Text(
                                "\$" + ds["Total"],
                                style: Theme.of(context).textTheme.bodyLarge,
                              ),
                            ],
                          ),
                        ),
                        // Button to remove item from the cart
                        IconButton(
                          icon: const Icon(Icons.remove_circle, color: Colors.red),
                          onPressed: () async {
                            await DatabaseMethods().removeCartItem(id!, ds.id);
                            updateTotal(); // Update total after removing item
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        } else {
          // Show a loading spinner while waiting for data
          return const Center(child: CircularProgressIndicator());
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context); 

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Order',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18.0,
            fontWeight: FontWeight.w500,
          ),
        ),
        backgroundColor: theme.appBarTheme.backgroundColor,
        automaticallyImplyLeading: false, 
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          bool isLandscape = constraints.maxWidth > constraints.maxHeight; 

          return Padding(
            padding: const EdgeInsets.only(top: 10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20.0),
                // Display cart items
                Expanded(
                  flex: isLandscape ? 2 : 1,
                  child: stationeryCart(),
                ),
                const Divider(), 
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Display total price label
                      Text(
                        "Total Price",
                        style: theme.textTheme.titleMedium,
                      ),
                      // Display total price value
                      Text(
                        "\$" + total.toString(),
                        style: theme.textTheme.titleMedium,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20.0),
                // Checkout button
                GestureDetector(
                  onTap: () async {
                    int amount = int.parse(wallet!) - total; 
                    await DatabaseMethods().updateUserWallet(id!, amount.toString()); 
                    await SharedPreferenceHelper().saveUserWallet(amount.toString()); 
                    await clearCart(); 
                    setState(() {
                      total = 0; 
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 10.0),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: theme.elevatedButtonTheme.style?.backgroundColor?.resolve({}) ?? Colors.blue,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    margin: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
                    child: Center(
                      child: Text(
                        "CheckOut",
                        style: theme.textTheme.titleLarge!.copyWith(
                          color: theme.elevatedButtonTheme.style?.foregroundColor?.resolve({}) ?? Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

import 'dart:convert'; 
import 'package:beauty_write_application/service/database.dart'; 
import 'package:beauty_write_application/service/shared_pref.dart'; 
import 'package:beauty_write_application/widget/app_constant.dart'; 
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart'; 
import 'package:http/http.dart' as http; 

// Wallet Screen
class Wallet extends StatefulWidget {
  const Wallet({super.key});

  @override
  State<Wallet> createState() => _WalletState();
}

class _WalletState extends State<Wallet> {
  // Variables to hold wallet amount and user ID
  String? wallet, id;
  int? add;
  TextEditingController amountcontroller = TextEditingController(); // Controller for the amount input field
  Map<String, dynamic>? paymentIntent; // To hold the payment intent information

  @override
  void initState() {
    super.initState();
    ontheload(); 
  }

  // Fetch wallet and user ID from shared preferences
  Future<void> getthesharedpref() async {
    wallet = await SharedPreferenceHelper().getUserWallet();
    id = await SharedPreferenceHelper().getUserId();
    setState(() {}); 
  }

  // Load data asynchronously
  Future<void> ontheload() async {
    await getthesharedpref();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context); 

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Wallet',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18.0,
            fontWeight: FontWeight.w500,
          ),
        ),
        backgroundColor: theme.appBarTheme.backgroundColor, 
        automaticallyImplyLeading: false, 
      ),
      body: wallet == null
          ? const Center(child: CircularProgressIndicator()) // Show a loading spinner if wallet is null
          : SingleChildScrollView(
              child: Container(
                margin: const EdgeInsets.only(top: 10.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 30.0),
                    // Wallet balance display
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 10.0),
                      width: MediaQuery.of(context).size.width,
                      decoration: BoxDecoration(
                        color: theme.cardColor, 
                      ),
                      child: Row(
                        children: [
                          Image.asset(
                            "images/wallet.png",
                            height: 60,
                            width: 60,
                            fit: BoxFit.cover,
                          ),
                          const SizedBox(width: 40.0),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Your Wallet",
                                style: theme.textTheme.bodyLarge,
                              ),
                              const SizedBox(height: 5.0),
                              Text(
                                "\$" + wallet!,
                                style: theme.textTheme.headlineMedium,
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20.0),
                    // Header for add money section
                    Padding(
                      padding: const EdgeInsets.only(left: 20.0),
                      child: Text(
                        "Add money",
                        style: theme.textTheme.titleMedium,
                      ),
                    ),
                    const SizedBox(height: 10.0),
                    // Amount selection buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        GestureDetector(
                          onTap: () => makePayment('100'), // Handle payment for $100
                          child: Container(
                            padding: const EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              border: Border.all(color: theme.dividerColor), 
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Text(
                              "\$100",
                              style: theme.textTheme.bodyMedium,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () => makePayment('500'), // Handle payment for $500
                          child: Container(
                            padding: const EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              border: Border.all(color: theme.dividerColor), 
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Text(
                              "\$500",
                              style: theme.textTheme.bodyMedium,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () => makePayment('1000'), // Handle payment for $1000
                          child: Container(
                            padding: const EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              border: Border.all(color: theme.dividerColor), 
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Text(
                              "\$1000",
                              style: theme.textTheme.bodyMedium,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () => makePayment('2000'), // Handle payment for $2000
                          child: Container(
                            padding: const EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              border: Border.all(color: theme.dividerColor), 
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Text(
                              "\$2000",
                              style: theme.textTheme.bodyMedium,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 50.0),
                    // Button to open the add money dialog
                    GestureDetector(
                      onTap: openEdit,
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 20.0),
                        padding: const EdgeInsets.symmetric(vertical: 12.0),
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                          color: theme.elevatedButtonTheme.style?.backgroundColor?.resolve({}) ?? Colors.blue, 
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Text(
                            "Add Money",
                            style: theme.textTheme.titleLarge!.copyWith(
                              color: theme.elevatedButtonTheme.style?.foregroundColor?.resolve({}) ?? Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  // Method to handle payment processing
  Future<void> makePayment(String amount) async {
    try {
      paymentIntent = await createPaymentIntent(amount, 'USD'); // Create payment intent
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: paymentIntent!['client_secret'],
          style: Theme.of(context).brightness == Brightness.dark ? ThemeMode.dark : ThemeMode.light, 
          merchantDisplayName: 'Beauty Write',
        ),
      );

      displayPaymentSheet(amount); // Show payment sheet
    } catch (e, s) {
      print('exception:$e$s'); // Log errors
    }
  }

  // Method to display the payment sheet
  Future<void> displayPaymentSheet(String amount) async {
    try {
      await Stripe.instance.presentPaymentSheet().then((value) async {
        // Update wallet balance on successful payment
        add = int.parse(wallet!) + int.parse(amount);
        await SharedPreferenceHelper().saveUserWallet(add.toString());
        await DatabaseMethods().updateUserWallet(id!, add.toString());

        // Show success dialog
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Icon(Icons.check_circle, color: Theme.of(context).iconTheme.color),
                    const Text("Payment Successful"),
                  ],
                ),
              ],
            ),
          ),
        );

        await getthesharedpref(); // Reload user data
        paymentIntent = null; // Clear payment intent
      }).onError((error, stackTrace) {
        print('Error is:--->$error $stackTrace'); // Log errors
      });
    } on StripeException catch (e) {
      print('Error is:---> $e'); // Log Stripe-specific errors
      showDialog(
        context: context,
        builder: (_) => const AlertDialog(
          content: Text("Cancelled "),
        ),
      );
    } catch (e) {
      print('$e'); // Log general errors
    }
  }

  // Method to create a payment intent
  Future<Map<String, dynamic>> createPaymentIntent(String amount, String currency) async {
    try {
      Map<String, dynamic> body = {
        'amount': calculateAmount(amount), // Calculate the amount in the smallest currency unit
        'currency': currency,
        'payment_method_types[]': 'card', // Only accept card payments
      };

      // Send HTTP request to create payment intent
      var response = await http.post(
        Uri.parse('https://api.stripe.com/v1/payment_intents'),
        headers: {
          'Authorization': 'Bearer $secretKey', // Authorization header with Stripe secret key
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: body,
      );

      print('Payment Intent Body->>> ${response.body.toString()}');
      return jsonDecode(response.body); // Return the response body as JSON
    } catch (err) {
      print('err charging user: ${err.toString()}'); // Log errors
      rethrow;
    }
  }

  // Convert the amount to the smallest currency unit (e.g., cents)
  String calculateAmount(String amount) {
    final calculatedAmount = int.parse(amount) * 100;
    return calculatedAmount.toString();
  }

  // Open a dialog to input a custom amount
  Future<void> openEdit() => showDialog(
    context: context,
    builder: (context) => AlertDialog(
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context), // Close the dialog
                  child: Icon(Icons.cancel, color: Theme.of(context).iconTheme.color),
                ),
                const SizedBox(width: 60.0),
                const Center(
                  child: Text(
                    "Add Money",
                    style: TextStyle(
                      color: Color(0xFF008080),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20.0),
            const Text("Amount"),
            const SizedBox(height: 10.0),
            // TextField to input custom amount
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              decoration: BoxDecoration(
                border: Border.all(color: Theme.of(context).dividerColor, width: 2.0), 
                borderRadius: BorderRadius.circular(10),
              ),
              child: TextField(
                controller: amountcontroller,
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  hintText: 'Enter Amount',
                ),
              ),
            ),
            const SizedBox(height: 20.0),
            Center(
              child: GestureDetector(
                onTap: () {
                  Navigator.pop(context); // Close the dialog
                  makePayment(amountcontroller.text); // Process payment with the entered amount
                },
                child: Container(
                  width: 100,
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    color: const Color(0xFF008080),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Center(
                    child: Text(
                      "Pay",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

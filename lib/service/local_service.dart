import 'dart:convert'; 
import 'package:beauty_write_application/models/offer.dart';
import 'package:flutter/services.dart'; 


// Service class to handle local asset operations
class LocalService {
  // Method to load and parse offers from a local JSON asset
  Future<List<Offer>> loadOffersFromAsset() async {
    final String response = await rootBundle.loadString('assets/offers.json');
    
    // Decode the JSON response into a list of dynamic objects
    final List<dynamic> data = json.decode(response);
    
    // Convert the list of dynamic objects into a list of Offer objects
    return data.map((json) => Offer.fromJson(json)).toList();
  }
}

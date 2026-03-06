import 'package:cloud_firestore/cloud_firestore.dart'; 

// Class for handling Firestore database interactions related to users and stationery items
class DatabaseMethods {
  // Adds user details to the 'users' collection with the specified document ID
  Future<void> addUserDetail(Map<String, dynamic> userInfoMap, String id) async {
    return await FirebaseFirestore.instance
        .collection('users') 
        .doc(id) 
        .set(userInfoMap); 
  }

  // Updates the 'Wallet' field of the user with the specified document ID
  Future<void> updateUserWallet(String id, String amount) async {
    return await FirebaseFirestore.instance
        .collection('users') 
        .doc(id) 
        .update({"Wallet": amount}); 
  }

  // Adds a new stationery item to the collection specified by 'name'
  Future addStationeryItem(Map<String, dynamic> userInfoMap, String name) async{
    return await FirebaseFirestore.instance
        .collection(name)
        .add(userInfoMap);
  }

  // Retrieves a stream of snapshots from the collection specified by 'name'
  Future<Stream<QuerySnapshot>> getStationeryItem(String name) async {
    return await FirebaseFirestore.instance
        .collection(name) 
        .snapshots(); 
  }

  // Adds a new stationery item to the 'Cart' sub-collection of the user with the specified ID
   Future addStationeryToCart(Map<String, dynamic> userInfoMap, String id) async{
    return await FirebaseFirestore.instance
        .collection('users')
        .doc(id)
        .collection("Cart")
        .add(userInfoMap);
  }

  // Retrieves a stream of snapshots from the 'Cart' sub-collection of the user with the specified ID
  Future<Stream<QuerySnapshot>> getStationeryCart(String id) async {
    return await FirebaseFirestore.instance
        .collection('users') 
        .doc(id) 
        .collection('Cart') 
        .snapshots(); 
  }

  // Removes a specific item from the 'Cart' sub-collection of the user with the given user ID
  Future<void> removeCartItem(String userId, String cartItemId) async {
    return await FirebaseFirestore.instance
        .collection('users') 
        .doc(userId) 
        .collection('Cart') 
        .doc(cartItemId) 
        .delete(); 
  }
}



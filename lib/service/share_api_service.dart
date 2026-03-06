import 'dart:convert'; 
import 'package:beauty_write_application/models/user.dart'; 
import 'package:http/http.dart' as http; 

// Service class to handle API interactions
class ApiService {
  // URL endpoint to fetch user data
  final String _url = 'https://thurunug.github.io/json-repo/share.json'; 

  // Method to fetch a list of users from the API
  Future<List<User>> fetchUsers() async {
    final response = await http.get(Uri.parse(_url));

    // Check if the request was successful (HTTP status code 200)
    if (response.statusCode == 200) {
      final List<dynamic> jsonResponse = json.decode(response.body);
      
      // Convert the list of dynamic objects into a list of User objects
      return jsonResponse.map((json) => User.fromJson(json)).toList();
    } else {
      // Throw an exception if the request failed
      throw Exception('Failed to load users');
    }
  }
}

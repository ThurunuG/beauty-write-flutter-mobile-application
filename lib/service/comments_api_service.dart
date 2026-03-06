import 'dart:convert'; 
import 'package:beauty_write_application/models/comment.dart'; 
import 'package:http/http.dart' as http; 

// Service class to handle API requests related to comments
class ApiService {
  // URL endpoint to fetch comments from
  final String _url = 'https://thurunug.github.io/json_comments_repo/comments.json'; 

  // Method to fetch comments from the API
  Future<List<Comment>> fetchComments() async {
    final response = await http.get(Uri.parse(_url));

    // Check if the response status code indicates success
    if (response.statusCode == 200) {
      final List<dynamic> jsonResponse = json.decode(response.body);

      // Map each dynamic object to a Comment instance and return the list
      return jsonResponse.map((json) => Comment.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load comments');
    }
  }
}

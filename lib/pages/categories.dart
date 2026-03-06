import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

// Categories Screen - SSP Category API
class CategoriesPage extends StatefulWidget {
  const CategoriesPage({super.key});

  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {
  // List to hold category data fetched from the API
  List<dynamic> _categories = [];
  
  // Boolean flag to indicate if data is still being loaded
  bool _isLoading = true;
  
  // String to hold error messages if the API call fails
  String _errorMessage = '';
  
  // Set to keep track of favorite categories by their IDs
  Set<int> _favoriteCategories = Set<int>();

  @override
  void initState() {
    super.initState();
    _fetchCategories();
  }

  // Asynchronous method to fetch categories from the API
  Future<void> _fetchCategories() async {
    final url = 'http://10.0.2.2:8000/api/category'; 
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          _categories = data['categories']; 
          _isLoading = false; 
        });
      } else {
        setState(() {
          _errorMessage = 'Failed to load data: ${response.statusCode}'; 
          _isLoading = false; 
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'An error occurred: $e'; 
        _isLoading = false; 
      });
    }
  }

  // Method to handle the tap event on the star icon for favorite categories
  void _onIconTapped(int categoryId) {
    setState(() {
      if (_favoriteCategories.contains(categoryId)) {
        _favoriteCategories.remove(categoryId); 
      } else {
        _favoriteCategories.add(categoryId); 
      }
    });
    // Show a Snackbar indicating the change in favorites
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_favoriteCategories.contains(categoryId)
            ? 'Added to favorites'
            : 'Removed from favorites'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: theme.appBarTheme.backgroundColor,
        title: Text(
          'Categories',
          style: theme.appBarTheme.titleTextStyle,
        ),
      ),
      body: _isLoading
          ? Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(theme.primaryColor),
              ),
            )
          : _errorMessage.isNotEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(
                      _errorMessage,
                      style: theme.textTheme.bodyMedium?.copyWith(color: Colors.red),
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16.0),
                  itemCount: _categories.length,
                  itemBuilder: (context, index) {
                    final category = _categories[index];
                    final isFavorite = _favoriteCategories.contains(category['id']);
                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 8.0),
                      elevation: 4.0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.all(16.0),
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(8.0),
                          child: Image.network(
                            'http://10.0.2.2:8000/storage/${category['image']}',
                            width: 60,
                            height: 60,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => Icon(
                              Icons.error,
                              color: theme.iconTheme.color,
                            ),
                          ),
                        ),
                        title: Text(
                          category['name'],
                          style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(
                          category['slug'],
                          style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
                        ),
                        trailing: IconButton(
                          icon: Icon(
                            isFavorite ? Icons.star : Icons.star_border,
                            color: isFavorite ? Colors.amber : Colors.blue,
                            size: 30.0,
                          ),
                          onPressed: () => _onIconTapped(category['id']),
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}

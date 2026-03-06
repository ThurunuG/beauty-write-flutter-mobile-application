import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:beauty_write_application/pages/categories.dart';
import 'package:beauty_write_application/pages/products.dart';

// Brands Screen - SSP Brand API
class Brands extends StatefulWidget {
  const Brands({super.key});

  @override
  State<Brands> createState() => _BrandsState();
}

class _BrandsState extends State<Brands> {
  // List to hold brand data fetched from the API
  List<dynamic> _brands = [];
  
  // Boolean flag to indicate if data is still being loaded
  bool _isLoading = true;
  
  // String to hold error messages, if any
  String _errorMessage = '';
  
  // Set to keep track of favorite brands by their IDs
  Set<int> _favoriteBrands = Set<int>();

  @override
  void initState() {
    super.initState();
    _fetchBrands();
  }

  // Asynchronous method to fetch brands from the API
  Future<void> _fetchBrands() async {
    final url = 'http://10.0.2.2:8000/api/brand'; 
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          _brands = data['brands']; 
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

  // Method to navigate to the ProductsPage
  void _navigateToProducts() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ProductsPage()),
    );
  }

  // Method to navigate to the CategoriesPage
  void _navigateToCategories() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CategoriesPage()),
    );
  }

  // Method to handle the tap event on the tick icon for favorite brands
  void _onTickIconTapped(int brandId) {
    setState(() {
      if (_favoriteBrands.contains(brandId)) {
        _favoriteBrands.remove(brandId); 
      } else {
        _favoriteBrands.add(brandId); 
      }
    });
    // Show a Snackbar indicating the change in favorites
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_favoriteBrands.contains(brandId)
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
          'Brands',
          style: theme.appBarTheme.titleTextStyle,
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context); 
          },
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 16.0), 
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: _navigateToProducts,
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.primaryColor, 
                  foregroundColor: Colors.white, 
                ),
                child: const Text('View Products'),
              ),
              ElevatedButton(
                onPressed: _navigateToCategories,
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.primaryColor, 
                  foregroundColor: Colors.white, 
                ),
                child: const Text('View Categories'),
              ),
            ],
          ),
          const SizedBox(height: 16.0), 
          Expanded(
            child: _isLoading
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
                        itemCount: _brands.length,
                        itemBuilder: (context, index) {
                          final brand = _brands[index];
                          final isFavorite = _favoriteBrands.contains(brand['id']);
                          return Card(
                            margin: const EdgeInsets.symmetric(vertical: 8.0),
                            elevation: 6.0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.0),
                            ),
                            child: ListTile(
                              contentPadding: const EdgeInsets.all(16.0),
                              leading: ClipRRect(
                                borderRadius: BorderRadius.circular(8.0),
                                child: Image.network(
                                  'http://10.0.2.2:8000/storage/${brand['image']}',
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
                                brand['name'],
                                style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                              ),
                              subtitle: Text(
                                brand['slug'],
                                style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
                              ),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: Icon(
                                      isFavorite ? Icons.check_circle : Icons.check_circle_outline,
                                      color: isFavorite ? Colors.green : Colors.blue,
                                    ),
                                    onPressed: () => _onTickIconTapped(brand['id']),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }
}


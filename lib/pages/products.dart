import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

// Products Page Screen - SSP Product API
class ProductsPage extends StatefulWidget {
  const ProductsPage({super.key});

  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  List<dynamic> _products = []; // List to hold fetched products
  bool _isLoading = true; // Indicates if data is still loading
  String _errorMessage = ''; // Stores any error message

  @override
  void initState() {
    super.initState();
    _fetchProducts(); // Fetch products when the widget is initialized
  }

  // Fetches product data from the API
  Future<void> _fetchProducts() async {
    final url = 'http://10.0.2.2:8000/api/product'; 
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          _products = data['products']; 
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

  // Shows a bottom sheet with detailed information about a product
  void _onViewMoreTapped(dynamic product) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true, 
      builder: (context) => Container(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Display product name
              Text(
                product['name'],
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8.0),
              // Display product description
              Text(
                product['description'],
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
              ),
              const SizedBox(height: 16.0),
              // Display product price
              Text(
                'Price: \$${product['price']}',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.green[700]),
              ),
              const SizedBox(height: 16.0),
              // Display product slug
              Text(
                'Slug: ${product['slug']}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey[500]),
              ),
              const SizedBox(height: 16.0),
              // Close button
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context); 
                },
                child: const Text('Close'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context); 

    return Scaffold(
      appBar: AppBar(
        backgroundColor: theme.appBarTheme.backgroundColor, 
        iconTheme: theme.appBarTheme.iconTheme, 
        title: Text(
          'Products',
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
                  itemCount: _products.length, 
                  itemBuilder: (context, index) {
                    final product = _products[index];
                    return Stack(
                      children: [
                        Card(
                          margin: const EdgeInsets.symmetric(vertical: 8.0),
                          elevation: 6.0, 
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.0), 
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Product image
                              ClipRRect(
                                borderRadius: const BorderRadius.vertical(top: Radius.circular(12.0)),
                                child: Image.network(
                                  'http://10.0.2.2:8000/storage/${product['image']}',
                                  width: double.infinity,
                                  height: 180,
                                  fit: BoxFit.cover, 
                                  errorBuilder: (context, error, stackTrace) => Icon(
                                    Icons.error,
                                    color: theme.iconTheme.color, 
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Product name
                                    Text(
                                      product['name'],
                                      style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                                    ),
                                    const SizedBox(height: 8.0),
                                    // Product description
                                    Text(
                                      product['description'],
                                      style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
                                      maxLines: 2, 
                                      overflow: TextOverflow.ellipsis, 
                                    ),
                                    const SizedBox(height: 8.0),
                                    // Product price
                                    Text(
                                      'Price: \$${product['price']}',
                                      style: theme.textTheme.bodyLarge?.copyWith(color: Colors.green[700]),
                                    ),
                                    const SizedBox(height: 8.0),
                                    // Product slug
                                    Text(
                                      'Slug: ${product['slug']}',
                                      style: theme.textTheme.bodySmall?.copyWith(color: Colors.grey[500]),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Button to view more details about the product
                        Positioned(
                          bottom: 8.0,
                          right: 8.0,
                          child: IconButton(
                            icon: Icon(Icons.add_circle, color: theme.primaryColor, size: 36.0),
                            onPressed: () => _onViewMoreTapped(product),
                          ),
                        ),
                      ],
                    );
                  },
                ),
    );
  }
}

import 'package:beauty_write_application/models/offer.dart';
import 'package:beauty_write_application/service/local_service.dart';
import 'package:flutter/material.dart';

// Offers Screen - Offers Local JSON File
class Offers extends StatefulWidget {
  const Offers({super.key});

  @override
  State<Offers> createState() => _OffersState();
}

class _OffersState extends State<Offers> {
  // Future to hold the list of offers to be loaded asynchronously.
  late Future<List<Offer>> _futureOffers;

  // Set to keep track of liked offers by their IDs.
  final Set<int> _likedOffers = {};

  @override
  void initState() {
    super.initState();
    // Load offers from asset when the widget is initialized.
    _futureOffers = LocalService().loadOffersFromAsset();
  }

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: theme.appBarTheme.backgroundColor,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: theme.appBarTheme.iconTheme?.color),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          'Special Offers',
          style: theme.appBarTheme.titleTextStyle,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: FutureBuilder<List<Offer>>(
          future: _futureOffers,
          builder: (context, snapshot) {
            // Display a loading spinner while fetching data.
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(theme.primaryColor),
                ),
              );
            }
            // Display an error message if there is an error fetching the data.
            else if (snapshot.hasError) {
              return Center(
                child: Text(
                  'Error: ${snapshot.error}',
                  style: theme.textTheme.bodyMedium?.copyWith(color: Colors.red),
                ),
              );
            }
            // Display a message if no offers are available.
            else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return Center(
                child: Text(
                  'No offers available',
                  style: theme.textTheme.bodyMedium,
                ),
              );
            }

            // Extract offers from the snapshot data.
            final offers = snapshot.data!;

            return GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, 
                crossAxisSpacing: 8.0, 
                mainAxisSpacing: 8.0,
                childAspectRatio: 0.7, 
              ),
              itemCount: offers.length,
              itemBuilder: (context, index) {
                final offer = offers[index];
                final isLiked = _likedOffers.contains(offer.id);

                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0), 
                  ),
                  elevation: 5.0, 
                  child: Column(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(12.0)), 
                          child: Image.asset(
                            offer.imagePath,
                            fit: BoxFit.cover, 
                            width: double.infinity, 
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              offer.name,
                              style: theme.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold, 
                              ),
                            ),
                            const SizedBox(height: 4.0),
                            Text(
                              offer.description,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: Colors.grey[600], 
                              ),
                              maxLines: 2, 
                              overflow: TextOverflow.ellipsis, 
                            ),
                            const SizedBox(height: 8.0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Offer: ${offer.offer}',
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: Colors.green, 
                                    fontWeight: FontWeight.bold, 
                                  ),
                                ),
                                IconButton(
                                  // Icon to like/unlike the offer.
                                  icon: Icon(
                                    isLiked ? Icons.favorite : Icons.favorite_border,
                                    color: isLiked ? Colors.red : Colors.grey, 
                                  ),
                                  onPressed: () {
                                    _toggleLike(offer);
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  // Toggles the like status of an offer and displays a snackbar message.
  void _toggleLike(Offer offer) {
    setState(() {
      if (_likedOffers.contains(offer.id)) {
        _likedOffers.remove(offer.id);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Removed like from ${offer.name}'),
          ),
        );
      } else {
        _likedOffers.add(offer.id);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Liked ${offer.name}'),
          ),
        );
      }
    });
  }
}

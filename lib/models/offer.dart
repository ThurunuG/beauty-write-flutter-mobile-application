// Model - Offers Local JSON File
class Offer {
  final int id;
  final String name;
  final String description;
  final String offer;
  final String imagePath;

// Constructor for initializing a Offer object
  Offer({
    required this.id,
    required this.name,
    required this.description,
    required this.offer,
    required this.imagePath,
  });

// Factory method to create a Offer instance from a JSON map
  factory Offer.fromJson(Map<String, dynamic> json) {
    return Offer(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      offer: json['offer'],
      imagePath: json['imagePath'],
    );
  }
}

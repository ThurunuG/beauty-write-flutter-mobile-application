// Model - Comments External JSON File 
class Comment {
  
  final int id;
  final String name;
  final String email;
  final String rating;
  final String likes;
  final String comment;

  // Constructor for initializing a Comment object
  Comment({
    required this.id,
    required this.name,
    required this.email,
    required this.rating,
    required this.likes,
    required this.comment,
  });

  // Factory method to create a Comment instance from a JSON map
  factory Comment.fromJson(Map<String, dynamic> json) {
    return Comment(
     
      id: json['id'],
      name: json['name'],
      email: json['email'],
      rating: json['rating'],
      likes: json['likes'],
      comment: json['comment'],
    );
  }
}

// Model - Share External JSON File
class User {
  final int id;
  final String name;
  final String email;
  final String mobile;

// Constructor for initializing a User object
  User({
    required this.id, 
    required this.name,
    required this.email,
    required this.mobile
    });

// Factory method to create a User instance from a JSON map
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      mobile: json['mobile']
    );
  }
}

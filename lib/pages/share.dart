import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; 
import 'package:beauty_write_application/models/user.dart'; 
import 'package:beauty_write_application/service/share_api_service.dart'; 

// Share Screen - Share External JSON File
class Share extends StatefulWidget {
  const Share({Key? key}) : super(key: key);

  @override
  State<Share> createState() => _ShareState();
}

class _ShareState extends State<Share> {
  late Future<List<User>> _futureUsers; // Future to hold the list of users

  @override
  void initState() {
    super.initState();
    _futureUsers = ApiService().fetchUsers(); // Fetch users when the widget is initialized
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context); 

    return Scaffold(
      appBar: AppBar(
        backgroundColor: theme.appBarTheme.backgroundColor, 
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white), 
          onPressed: () {
            Navigator.pop(context); // Navigate back to the previous screen
          },
        ),
        title: Text(
          'Share Users', 
          style: theme.appBarTheme.titleTextStyle,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: FutureBuilder<List<User>>(
          future: _futureUsers, // Future to be resolved
          builder: (context, snapshot) {
            // Handling different states of the Future
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(
                child: CircularProgressIndicator(
                  color: theme.primaryColor, 
                ),
              );
            } else if (snapshot.hasError) {
              return Center(
                child: Text(
                  'Error: ${snapshot.error}', 
                  style: theme.textTheme.bodyMedium?.copyWith(color: Colors.red),
                ),
              );
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return Center(
                child: Text(
                  'No users found', 
                  style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey),
                ),
              );
            }

            final users = snapshot.data!; // List of users

            return ListView.builder(
              itemCount: users.length, 
              itemBuilder: (context, index) {
                final user = users[index]; 
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8.0), 
                  elevation: 6.0, 
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0), 
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16.0), 
                    leading: CircleAvatar(
                      child: Text(
                        user.name[0].toUpperCase(), 
                        style: theme.textTheme.headlineMedium?.copyWith(color: Colors.white),
                      ),
                      backgroundColor: theme.primaryColor, 
                    ),
                    title: Text(
                      user.name, // Display user's name
                      style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user.email, // Display user's email
                          style: theme.textTheme.bodySmall,
                        ),
                        Text(
                          user.mobile, // Display user's mobile number
                          style: theme.textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
                        ),
                      ],
                    ),
                    trailing: IconButton(
                      icon: Icon(Icons.share, color: theme.primaryColor), // Share icon
                      onPressed: () {
                        _shareUser(user); // Share user information when pressed
                      },
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  // Method to copy user information to the clipboard and show a SnackBar
  void _shareUser(User user) {
    final content = 'User: ${user.name}\nEmail: ${user.email}\nMobile: ${user.mobile}';
    Clipboard.setData(ClipboardData(text: content)).then((_) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.grey[800], 
          content: Text(
            'User info copied to clipboard!',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white),
          ),
        ),
      );
    });
  }
}

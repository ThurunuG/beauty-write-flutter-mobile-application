import 'package:beauty_write_application/models/comment.dart';
import 'package:beauty_write_application/service/comments_api_service.dart';
import 'package:flutter/material.dart';

// Comments Screen - Master/Detail Comments External JSON File
class Comments extends StatefulWidget {
  const Comments({Key? key}) : super(key: key);

  @override
  State<Comments> createState() => _CommentsState();
}

class _CommentsState extends State<Comments> {
  // Future that will hold the list of comments fetched from the API
  late Future<List<Comment>> _futureComments;

  @override
  void initState() {
    super.initState();
    _futureComments = ApiService().fetchComments();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context); 

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context); 
          },
        ),
        title: Text(
          'Comments',
          style: theme.appBarTheme.titleTextStyle,
        ),
        backgroundColor: theme.appBarTheme.backgroundColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: FutureBuilder<List<Comment>>(
          future: _futureComments,
          builder: (context, snapshot) {
            // Handle different states of the Future
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(theme.primaryColor),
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
                  'No comments available',
                  style: theme.textTheme.bodyLarge,
                ),
              );
            }

            // Data has been fetched successfully
            final comments = snapshot.data!;

            return ListView.builder(
              itemCount: comments.length,
              itemBuilder: (context, index) {
                final comment = comments[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8.0),
                  elevation: 6.0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16.0),
                    leading: Icon(Icons.comment, color: theme.primaryColor),
                    title: Text(comment.name, style: theme.textTheme.titleLarge),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          comment.email,
                          style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
                        ),
                        const SizedBox(height: 8.0),
                        Row(
                          children: [
                            Icon(Icons.star, color: Colors.yellow.shade700, size: 16.0),
                            const SizedBox(width: 4.0),
                            Text(
                              '${comment.rating}',
                              style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
                            ),
                            const SizedBox(width: 16.0),
                            Icon(Icons.thumb_up, color: Colors.blue.shade600, size: 16.0),
                            const SizedBox(width: 4.0),
                            Text(
                              '${comment.likes}',
                              style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
                            ),
                          ],
                        ),
                      ],
                    ),
                    onTap: () {
                      // Navigate to the comment detail screen on tap
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CommentDetailScreen(comment: comment),
                        ),
                      );
                    },
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

// Widget for displaying detailed information of a specific comment
class CommentDetailScreen extends StatelessWidget {
  final Comment comment;

  const CommentDetailScreen({Key? key, required this.comment}) : super(key: key);

  // Show a confirmation dialog for actions like 'like', 'share', 'post'
  Future<void> _showConfirmationDialog(BuildContext context, String action) async {
    final theme = Theme.of(context);

    return showDialog<void>(
      context: context,
      barrierDismissible: true, 
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Confirm $action', style: theme.textTheme.headlineMedium),
          content: Text('Are you sure you want to $action?', style: theme.textTheme.bodyMedium),
          actions: <Widget>[
            TextButton(
              child: Text('Cancel', style: theme.textTheme.bodyMedium?.copyWith(color: Colors.red)),
              onPressed: () {
                Navigator.of(context).pop(); 
              },
            ),
            TextButton(
              child: Text('Confirm', style: theme.textTheme.bodyMedium?.copyWith(color: theme.primaryColor)),
              onPressed: () {
                Navigator.of(context).pop(); 
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context); 

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context); 
          },
        ),
        title: Text(
          'Comment Details',
          style: theme.appBarTheme.titleTextStyle,
        ),
        backgroundColor: theme.appBarTheme.backgroundColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                elevation: 8.0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Name: ${comment.name}',
                        style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8.0),
                      Text(
                        'Email: ${comment.email}',
                        style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
                      ),
                      const SizedBox(height: 16.0),
                      Row(
                        children: [
                          Icon(Icons.star, color: Colors.yellow.shade700, size: 20.0),
                          const SizedBox(width: 4.0),
                          Text(
                            '${comment.rating}',
                            style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
                          ),
                          const SizedBox(width: 16.0),
                          Icon(Icons.thumb_up, color: Colors.blue.shade600, size: 20.0),
                          const SizedBox(width: 4.0),
                          Text(
                            '${comment.likes}',
                            style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16.0),
                      Text(
                        'Comment:',
                        style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8.0),
                      Text(
                        comment.comment,
                        style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      _showConfirmationDialog(context, 'like');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: theme.primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.thumb_up, color: Colors.white),
                        const SizedBox(width: 8.0),
                        Text('Like', style: theme.textTheme.bodyLarge?.copyWith(color: Colors.white)),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      _showConfirmationDialog(context, 'share');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: theme.primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.share, color: Colors.white),
                        const SizedBox(width: 8.0),
                        Text('Share', style: theme.textTheme.bodyLarge?.copyWith(color: Colors.white)),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      _showConfirmationDialog(context, 'post');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: theme.primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.send, color: Colors.white),
                        const SizedBox(width: 8.0),
                        Text('Post', style: theme.textTheme.bodyLarge?.copyWith(color: Colors.white)),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

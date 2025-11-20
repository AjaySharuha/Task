import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/post_model.dart';

class PostsScreen extends StatefulWidget {
  const PostsScreen({super.key});

  @override
  State<PostsScreen> createState() => _PostsScreenState();
}

class _PostsScreenState extends State<PostsScreen> {
  List<PostModel> posts = [];
  bool isLoading = true;
  bool isError = false;

  @override
  void initState() {
    super.initState();
    fetchPosts();
  }

  Future<void> fetchPosts() async {
    setState(() {
      isLoading = true;
      isError = false;
    });

    try {
      final response = await http.get(
        Uri.parse("https://jsonplaceholder.typicode.com/posts?_limit=10"),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as List;
        posts = data.map((json) => PostModel.fromJson(json)).toList();

        /// Save the response JSON for offline view
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('cachedPosts', response.body);

        setState(() => isLoading = false);
      } else {
        throw Exception();
      }
    } catch (e) {
      /// Load cached data when offline
      final prefs = await SharedPreferences.getInstance();
      final cachedData = prefs.getString('cachedPosts');

      if (cachedData != null) {
        final data = jsonDecode(cachedData) as List;
        posts = data.map((json) => PostModel.fromJson(json)).toList();

        setState(() => isLoading = false);

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Offline Mode: Showing Cached Posts"),
            backgroundColor: Colors.orange,
          ),
        );
      } else {
        setState(() {
          isLoading = false;
          isError = true;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Posts"),
        backgroundColor: Colors.blueAccent,
      ),
      backgroundColor: Colors.blue.shade50,
      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(color: Colors.blueAccent),
            )
          : isError
          ? Center(
              child: ElevatedButton(
                onPressed: fetchPosts,
                child: const Text("Retry"),
              ),
            )
          : RefreshIndicator(
              onRefresh: fetchPosts,
              child: ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: posts.length,
                itemBuilder: (context, index) {
                  final post = posts[index];
                  return Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: ListTile(
                      title: Text(
                        post.title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Text(
                          post.body,
                          style: const TextStyle(fontSize: 14),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
    );
  }
}

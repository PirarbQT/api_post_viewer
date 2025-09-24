import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:api_post_viewer/models/post_model.dart';

Future<List<Post>> fetchPosts() async {
  final response = await http.get(
    Uri.parse('https://jsonplaceholder.typicode.com/posts'),
  );

  if (response.statusCode == 200) {
    final List<dynamic> data = jsonDecode(response.body);
    return data.map((json) => Post.fromJson(json)).toList();
  } else {
    throw Exception('Failed to load posts (status code: ${response.statusCode})');
  }
}

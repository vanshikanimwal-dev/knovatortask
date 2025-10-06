import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/post_model.dart';

class ApiService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';

  Future<List<PostModel>> fetchPosts() async {
    final uri = Uri.parse('$_baseUrl/posts');

    try {
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);

        return jsonList.map((json) => PostModel.fromJson(json as Map<String, dynamic>)).toList();
      } else {
        throw Exception('Failed to load posts. Status: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network or processing error: $e');
    }
  }

  Future<PostDetailModel> fetchPostDetail(int postId) async {
    final uri = Uri.parse('$_baseUrl/posts/$postId');

    try {
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonMap = json.decode(response.body);
        return PostDetailModel.fromJson(jsonMap);
      } else {
        throw Exception('Failed to load post $postId detail. Status: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network or processing error for post $postId: $e');
    }
  }
}

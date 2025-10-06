import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/post_model.dart';

class LocalStorageService {
  static const String _postsKey = 'cached_posts';

  Future<List<PostModel>> loadPosts() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? postsJsonString = prefs.getString(_postsKey);

      if (postsJsonString == null) {
        return [];
      }

      final List<dynamic> postsJson = json.decode(postsJsonString);
      return postsJson
          .map((json) => PostModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print('Error loading posts from local storage: $e');
      return [];
    }
  }

  Future<void> savePosts(List<PostModel> posts) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      final List<Map<String, dynamic>> postsJson =
      posts.map((post) => post.toJson()).toList();

      // Encode the list to a JSON string and save
      await prefs.setString(_postsKey, json.encode(postsJson));
    } catch (e) {

      print('Error saving posts to local storage: $e');
    }
  }
}

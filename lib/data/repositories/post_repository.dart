import '../models/post_model.dart';
import '../services/api_service.dart';
import '../services/local_storage_service.dart';

class PostRepository {
  final ApiService apiService;
  final LocalStorageService localStorageService;

  PostRepository({
    required this.apiService,
    required this.localStorageService,
  });

  Stream<List<PostModel>> getPosts() async* {
    final localPosts = await localStorageService.loadPosts();
    if (localPosts.isNotEmpty) {
      yield localPosts;
    }

    try {
      final apiPosts = await apiService.fetchPosts();

      final mergedPosts = _mergePosts(apiPosts, localPosts);

      await localStorageService.savePosts(mergedPosts);

      yield mergedPosts;
    } catch (e) {

      print('API fetch failed during background sync: $e');
      if (localPosts.isEmpty) {
        rethrow;
      }
    }
  }

  Future<void> updatePostReadStatus(int postId, List<PostModel> currentPosts) async {
    final updatedPosts = currentPosts.map((post) {
      return post.id == postId ? post.copyWith(isRead: true) : post;
    }).toList();

    await localStorageService.savePosts(updatedPosts);
  }

  List<PostModel> _mergePosts(List<PostModel> apiPosts, List<PostModel> localPosts) {
    final localMap = {for (var post in localPosts) post.id: post};

    return apiPosts.map((apiPost) {
      if (localMap.containsKey(apiPost.id)) {
        return apiPost.copyWith(isRead: localMap[apiPost.id]!.isRead);
      }
      return apiPost;
    }).toList();
  }

  Future<PostDetailModel> getPostDetail(int postId) async {
    return apiService.fetchPostDetail(postId);
  }
}

import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/models/post_model.dart';
import '../data/repositories/post_repository.dart';
import 'post_event.dart';
import 'post_state.dart';

class PostBloc extends Bloc<PostEvent, PostState> {
  final PostRepository repository;

  PostBloc({required this.repository}) : super(PostInitial()) {
    on<FetchPostsEvent>(_onFetchPosts);
    on<MarkPostAsReadEvent>(_onMarkPostAsRead);
  }

  Future<void> _onFetchPosts(FetchPostsEvent event, Emitter<PostState> emit) async {

    if (state is! PostLoaded) {
      emit(PostLoading());
    }

    try {

      await for (final posts in repository.getPosts()) {
        emit(PostLoaded(posts));
      }
    } catch (e) {
      emit(PostError(e.toString().replaceAll('Exception: ', '')));
    }
  }

  Future<void> _onMarkPostAsRead(MarkPostAsReadEvent event, Emitter<PostState> emit) async {
    if (state is PostLoaded) {
      final currentPosts = (state as PostLoaded).posts;

      await repository.updatePostReadStatus(event.postId, currentPosts);

      final updatedPosts = currentPosts.map((post) {
        return post.id == event.postId ? post.copyWith(isRead: true) : post;
      }).toList();

      emit(PostLoaded(updatedPosts));
    }
  }

  Future<PostDetailModel> fetchPostDetail(int postId) async {
    try {
      return await repository.getPostDetail(postId);
    } catch (e) {
      rethrow;
    }
  }
}

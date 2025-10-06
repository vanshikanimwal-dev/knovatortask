import 'package:equatable/equatable.dart';
import '../data/models/post_model.dart';

abstract class PostState extends Equatable {
  const PostState();
  @override
  List<Object> get props => [];
}

class PostInitial extends PostState {}

class PostLoading extends PostState {}

class PostLoaded extends PostState {
  final List<PostModel> posts;

  const PostLoaded(this.posts);

  @override
  List<Object> get props => [posts];
}

class PostError extends PostState {
  final String message;
  const PostError(this.message);

  @override
  List<Object> get props => [message];
}

class PostDetailLoading extends PostState {}

class PostDetailLoaded extends PostState {
  final PostDetailModel detail;
  const PostDetailLoaded(this.detail);

  @override
  List<Object> get props => [detail];
}

class PostDetailError extends PostState {
  final String message;
  const PostDetailError(this.message);

  @override
  List<Object> get props => [message];
}

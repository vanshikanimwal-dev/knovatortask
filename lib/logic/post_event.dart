import 'package:equatable/equatable.dart';

abstract class PostEvent extends Equatable {
  const PostEvent();
  @override
  List<Object> get props => [];
}

class FetchPostsEvent extends PostEvent {}

class MarkPostAsReadEvent extends PostEvent {
  final int postId;
  const MarkPostAsReadEvent(this.postId);

  @override
  List<Object> get props => [postId];
}

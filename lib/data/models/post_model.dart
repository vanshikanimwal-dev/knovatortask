import 'dart:convert';
import 'package:equatable/equatable.dart';

class PostModel extends Equatable {
  final int userId;
  final int id;
  final String title;
  final String body;
  final bool isRead;

  const PostModel({
    required this.userId,
    required this.id,
    required this.title,
    required this.body,
    this.isRead = false,
  });

  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      userId: json['userId'] as int,
      id: json['id'] as int,
      title: json['title'] as String,
      body: json['body'] as String,

      isRead: json['isRead'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'id': id,
      'title': title,
      'body': body,
      'isRead': isRead,
    };
  }

  PostModel copyWith({
    int? userId,
    int? id,
    String? title,
    String? body,
    bool? isRead,
  }) {
    return PostModel(
      userId: userId ?? this.userId,
      id: id ?? this.id,
      title: title ?? this.title,
      body: body ?? this.body,
      isRead: isRead ?? this.isRead,
    );
  }

  @override
  List<Object?> get props => [userId, id, title, body, isRead];
}

class PostDetailModel extends Equatable {
  final int userId;
  final int id;
  final String title;
  final String body;

  const PostDetailModel({
    required this.userId,
    required this.id,
    required this.title,
    required this.body,
  });

  factory PostDetailModel.fromJson(Map<String, dynamic> json) {
    return PostDetailModel(
      userId: json['userId'] as int,
      id: json['id'] as int,
      title: json['title'] as String,
      body: json['body'] as String,
    );
  }

  @override
  List<Object?> get props => [userId, id, title, body];
}

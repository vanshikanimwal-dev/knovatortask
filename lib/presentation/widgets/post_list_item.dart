import 'package:flutter/material.dart';
import '../../../data/models/post_model.dart';
import '../../logic/post_bloc.dart';
import '../../logic/post_event.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../screens/post_detail_screen.dart';

class PostListItem extends StatelessWidget {
  final PostModel post;

  const PostListItem({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    final backgroundColor = post.isRead ? Colors.white : Colors.yellow.shade100;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: post.isRead ? Colors.grey.shade300 : Colors.yellow, width: 1.5),
      ),
      child: InkWell(
        onTap: () {

          context.read<PostBloc>().add(MarkPostAsReadEvent(post.id));

          final existingBloc = context.read<PostBloc>();

          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => BlocProvider.value(
                value: existingBloc,
                child: PostDetailScreen(postId: post.id),
              ),
            ),
          );
        },
        // Apply the dynamic background color
        child: Container(
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Post #${post.id}: ${post.title}',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: post.isRead ? Colors.grey.shade700 : Colors.black87,
                  decoration: post.isRead ? TextDecoration.lineThrough : TextDecoration.none,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8),
              Text(
                post.body,
                style: TextStyle(
                  fontSize: 14,
                  color: post.isRead ? Colors.grey : Colors.black54,
                ),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
              if (!post.isRead)
                Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Text(
                    'Tap to Mark Read',
                    style: TextStyle(color: Colors.yellow.shade900, fontSize: 12, fontStyle: FontStyle.italic),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

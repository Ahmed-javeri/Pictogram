import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/app_state.dart';
import '../models/post.dart';
import 'video_player_widget.dart';

class PostCard extends StatelessWidget {
  final int postIndex;
  final bool showProfilePic;
  final String profileImagePath;

  const PostCard({
    super.key,
    required this.postIndex,
    this.showProfilePic = false,
    this.profileImagePath = '',
  });

  @override
  Widget build(BuildContext context) {
    final post = context.watch<AppState>().posts[postIndex];

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (showProfilePic)
            ListTile(
              leading: CircleAvatar(
                radius: 20,
                backgroundImage: AssetImage(profileImagePath),
              ),
              title: const Text(
                "Ahmed Javeri",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: const Text("Flutter Developer"),
              trailing: IconButton(
                icon: const Icon(Icons.more_vert),
                onPressed: () {},
              ),
            ),
          Container(
            color: Colors.black,
            child: post is Post
                ? AspectRatio(
              aspectRatio: 9 / 16,
              child: Image.memory(post.image, fit: BoxFit.cover),
            )
                : AspectRatio(
              aspectRatio: 9 / 16,
              child: VideoPlayerWidget(path: (post as PostVideo).path),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.favorite_border),
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.comment),
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

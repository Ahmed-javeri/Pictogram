import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/app_state.dart';
import '../models/post.dart';
import '../widgets/video_player_widget.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool isFollowing = false;

  @override
  Widget build(BuildContext context) {
    final posts = context.watch<AppState>().posts;

    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Profile row
                Row(
                  children: [
                    // Profile pic
                    const CircleAvatar(
                      radius: 40,
                      backgroundImage: AssetImage('assets/images/Ahmed_2024.jpg'),
                    ),
                    const SizedBox(width: 16),
                    // Stats + Follow
                    Expanded(
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _StatColumn(count: posts.length, label: "Posts"),
                              _StatColumn(count: 120, label: "Followers"),
                              _StatColumn(count: 200, label: "Following"),
                            ],
                          ),
                          const SizedBox(height: 8),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                              isFollowing ? Colors.grey : Colors.pinkAccent,
                              foregroundColor: Colors.white,
                            ),
                            onPressed: () {
                              setState(() {
                                isFollowing = !isFollowing;
                              });
                            },
                            child: Text(isFollowing ? "Following" : "Follow"),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                // Username & bio
                const Text(
                  "Ahmed Javeri",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                const SizedBox(height: 4),
                const Text(
                  "Flutter Developer | Portfolio Projects",
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
          const Divider(),
          // Posts grid
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(2),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 2,
                crossAxisSpacing: 2,
                childAspectRatio: 9 / 16, // proper Instagram style
              ),
              itemCount: posts.length,
              itemBuilder: (_, i) {
                final post = posts[i];
                return ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: post is Post
                      ? Image.memory(post.image, fit: BoxFit.cover)
                      : VideoPlayerWidget(path: (post as PostVideo).path),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// Stats Column Widget
class _StatColumn extends StatelessWidget {
  final int count;
  final String label;
  const _StatColumn({super.key, required this.count, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("$count", style: const TextStyle(fontWeight: FontWeight.bold)),
        Text(label),
      ],
    );
  }
}

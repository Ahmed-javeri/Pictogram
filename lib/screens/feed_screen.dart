import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/app_state.dart';
import '../widgets/post_card.dart';

class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final posts = context.watch<AppState>().posts;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Pictogram"),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.purple, Colors.pink],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.brightness_6),
            onPressed: () => context.read<AppState>().toggleTheme(),
          ),
        ],
      ),
      body: posts.isEmpty
          ? const Center(child: Text("No posts yet"))
          : ListView.builder(
        itemCount: posts.length,
        itemBuilder: (_, i) => PostCard(
          postIndex: i,
          showProfilePic: true, // new flag to show profile pic
          profileImagePath: 'assets/images/Ahmed_2024.jpg', // asset
        ),
      ),
    );
  }
}

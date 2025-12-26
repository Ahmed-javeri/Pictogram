import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../models/post.dart';
import '../state/app_state.dart';

class UploadScreen extends StatefulWidget {
  const UploadScreen({super.key});

  @override
  State<UploadScreen> createState() => _UploadScreenState();
}

class _UploadScreenState extends State<UploadScreen> {
  Uint8List? image;
  String? videoPath;
  final captionController = TextEditingController();
  final picker = ImagePicker();

  Future pickImage() async {
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      image = await picked.readAsBytes();
      videoPath = null;
      setState(() {});
    }
  }

  Future pickVideo() async {
    final picked = await picker.pickVideo(source: ImageSource.gallery);
    if (picked != null) {
      videoPath = picked.path;
      image = null;
      setState(() {});
    }
  }

  void post() {
    if (image != null) {
      context.read<AppState>().addPost(
            Post(image: image!, caption: captionController.text),
          );
    } else if (videoPath != null) {
      context.read<AppState>().addPost(
            PostVideo(path: videoPath!, caption: captionController.text),
          );
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Pick Image or Video first")));
      return;
    }

    // Clear after posting
    image = null;
    videoPath = null;
    captionController.clear();
    setState(() {});

    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text("Posted!")));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("New Post")),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            GestureDetector(
              onTap: pickImage,
              child: Container(
                height: 200,
                width: double.infinity,
                color: Colors.grey.shade300,
                child: image != null
                    ? Image.memory(image!, fit: BoxFit.cover)
                    : videoPath != null
                        ? Container(
                            color: Colors.black,
                            child: const Center(child: Icon(Icons.videocam, size: 60, color: Colors.white)),
                          )
                        : const Center(
                            child: Icon(Icons.add_photo_alternate,
                                size: 60, color: Colors.black54),
                          ),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: captionController,
              decoration: const InputDecoration(
                hintText: "Write a caption...",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: pickImage,
                    child: const Text("Pick Image"),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: pickVideo,
                    child: const Text("Pick Video"),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: post,
              child: const Text("Post"),
            ),
          ],
        ),
      ),
    );
  }
}

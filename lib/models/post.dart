import 'dart:typed_data';

class Post {
  final Uint8List image;
  final String caption;

  Post({required this.image, required this.caption});
}

class PostVideo {
  final String path;
  final String caption;

  PostVideo({required this.path, required this.caption});
}

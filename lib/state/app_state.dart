import 'package:flutter/material.dart';


class AppState extends ChangeNotifier {
  final List<dynamic> _posts = []; // Post or PostVideo
  bool _isDark = true;

  List<dynamic> get posts => _posts;
  bool get isDark => _isDark;

  void toggleTheme() {
    _isDark = !_isDark;
    notifyListeners();
  }

  void addPost(dynamic post) {
    _posts.insert(0, post);
    notifyListeners();
  }
}

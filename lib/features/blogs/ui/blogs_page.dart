// lib/features/blogs/ui/blogs_page.dart
import 'package:flutter/material.dart';
import 'blogs_body.dart';

class BlogsPage extends StatelessWidget {
  const BlogsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold( // <-- buranı const ETMƏ
      appBar: AppBar(title: const Text('Blogs')),
      body: const BlogsBody(),
    );
  }
}

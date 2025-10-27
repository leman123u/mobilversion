// lib/features/blogs/ui/blog_form.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/blog.dart';
import '../data/blogs_api.dart';
import 'blogs_body.dart' show blogsProvider;

class BlogForm extends ConsumerStatefulWidget {
  const BlogForm({super.key});
  @override
  ConsumerState<BlogForm> createState() => _BlogFormState();
}

class _BlogFormState extends ConsumerState<BlogForm> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _author = TextEditingController();
  final _imageUrl = TextEditingController();
  final _content = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _title.dispose();
    _author.dispose();
    _imageUrl.dispose();
    _content.dispose();
    super.dispose();
  }

  InputDecoration _dec(String label, {String? hint}) =>
      InputDecoration(labelText: label, hintText: hint, border: const OutlineInputBorder());

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    try {
      final api = ref.read(blogsApiProvider);
      await api.create(
        Blog(
          title: _title.text.trim(),
          content: _content.text.trim(),
          author: _author.text.trim().isEmpty ? null : _author.text.trim(),
          imageUrl: _imageUrl.text.trim().isEmpty ? null : _imageUrl.text.trim(),
        ),
      );

      // Siyahını yenilə
      ref.invalidate(blogsProvider);

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Blog created ✅')),
      );

      // Formu təmizlə
      _formKey.currentState!.reset();
      _title.clear();
      _author.clear();
      _imageUrl.clear();
      _content.clear();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to create blog: $e')),
      );
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          TextFormField(
            controller: _title,
            decoration: _dec('Title', hint: 'Blog title'),
            validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _author,
            decoration: _dec('Author', hint: 'Optional'),
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _imageUrl,
            decoration: _dec('Image URL', hint: 'https://... (optional)'),
            keyboardType: TextInputType.url,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _content,
            decoration: _dec('Content', hint: 'Write your post...'),
            maxLines: 6,
            validator: (v) => (v == null || v.trim().length < 10) ? 'Too short' : null,
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _loading ? null : _submit,
              icon: _loading
                  ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                  : const Icon(Icons.save_outlined),
              label: Text(_loading ? 'Saving...' : 'Create'),
            ),
          ),
        ],
      ),
    );
  }
}

// lib/features/blogs/data/blog.dart
class Blog {
  final int? id;                 // create zamanı null ola bilər
  final String title;
  final String content;
  final String? author;
  final String? imageUrl;
  final DateTime? createdAt;

  Blog({
    this.id,
    required this.title,
    required this.content,
    this.author,
    this.imageUrl,
    this.createdAt,
  });

  factory Blog.fromJson(Map<String, dynamic> j) {
    String? s(v) => v == null ? null : v.toString();
    final created = j['created_at'] ?? j['createdAt'];
    return Blog(
      id: (j['id'] as num?)?.toInt(),
      title: s(j['title']) ?? '',
      content: s(j['content']) ?? '',
      author: s(j['author']),
      imageUrl: s(j['image_url'] ?? j['imageUrl']),
      createdAt: created != null ? DateTime.tryParse(created.toString()) : null,
    );
  }

  /// Serverə POST edəndə id/createdAt göndərmirik (SNAKE_CASE backend üçün uyğundur)
  Map<String, dynamic> toCreateJson() => {
        'title': title,
        'content': content,
        if (author != null && author!.isNotEmpty) 'author': author,
        if (imageUrl != null && imageUrl!.isNotEmpty) 'image_url': imageUrl,
      };
}

// lib/features/projects/data/project.dart
class Project {
  final int id;
  final String title;
  final String description;
  final String? imageUrl;
  final String? thumbnailUrl;
  final DateTime? createdAt;

  Project({
    required this.id,
    required this.title,
    required this.description,
    this.imageUrl,
    this.thumbnailUrl,
    this.createdAt,
  });

  factory Project.fromJson(Map<String, dynamic> j) {
    String? s(dynamic v) => v == null ? null : v.toString();
    final created = j['created_at'] ?? j['createdAt'];
    return Project(
      id: (j['id'] ?? j['ID'] ?? 0) as int,
      title: s(j['title'] ?? j['Title']) ?? '',
      description: s(j['description'] ?? j['Description']) ?? '',
      imageUrl: s(j['image_url'] ?? j['imageUrl']),
      thumbnailUrl: s(j['thumbnail_url'] ?? j['thumbnailUrl']),
      createdAt: created != null ? DateTime.tryParse(created.toString()) : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'image_url': imageUrl,
    'thumbnail_url': thumbnailUrl,
    'created_at': createdAt?.toIso8601String(),
  };
}

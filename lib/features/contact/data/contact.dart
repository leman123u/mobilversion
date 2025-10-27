class Contact {
  final int id;
  final String name;
  final String email;
  final String message;
  final DateTime? createdAt;

  Contact({
    required this.id,
    required this.name,
    required this.email,
    required this.message,
    this.createdAt,
  });

  factory Contact.fromJson(Map<String, dynamic> j) {
    String? s(v) => v == null ? null : v.toString();
    final created = j['created_at'] ?? j['createdAt'];
    int parseId(v) => v is int ? v : int.tryParse('${v ?? ''}') ?? 0;

    return Contact(
      id: parseId(j['id'] ?? j['ID']),
      name: s(j['name'] ?? j['Name']) ?? '',
      email: s(j['email'] ?? j['Email']) ?? '',
      message: s(j['message'] ?? j['Message']) ?? '',
      createdAt: created != null ? DateTime.tryParse(created.toString()) : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id, 'name': name, 'email': email, 'message': message,
    'created_at': createdAt?.toIso8601String(),
  };
}

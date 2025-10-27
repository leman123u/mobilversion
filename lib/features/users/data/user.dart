class User {
  final int? id;
  final String name;
  final String? password;
  final String? profession;
  final String? socialLinks;
  final String? experience;

  User({
    this.id,
    required this.name,
    this.password,
    this.profession,
    this.socialLinks,
    this.experience,
  });

  factory User.fromJson(Map<String, dynamic> j) => User(
        id: j['id'] as int?,
        name: (j['name'] ?? '').toString(),
        password: j['password']?.toString(),
        profession: j['profession']?.toString(),
        socialLinks: j['social_links']?.toString() ?? j['socialLinks']?.toString(),
        experience: j['experience']?.toString(),
      );

  Map<String, dynamic> toCreateJson() => {
        'name': name,
        if (password != null) 'password': password,
        if (profession != null) 'profession': profession,
        if (socialLinks != null) 'social_links': socialLinks,
        if (experience != null) 'experience': experience,
      };
}

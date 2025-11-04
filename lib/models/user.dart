class User {
  final String name;
  final String profession;
  final String bio;
  final String email;
  final String phone;
  final String location;
  final List<String> skills;
  final List<String> hobbies;
  final List<String> education;
  final String imagePath;

  User({
    required this.name,
    required this.profession,
    required this.bio,
    required this.email,
    required this.phone,
    required this.location,
    required this.skills,
    required this.hobbies,
    required this.education,
    required this.imagePath,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      name: json['name'] ?? '',
      profession: json['profession'] ?? '',
      bio: json['bio'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      location: json['location'] ?? '',
      skills: List<String>.from(json['skills'] ?? []),
      hobbies: List<String>.from(json['hobbies'] ?? []),
      education: List<String>.from(json['education'] ?? []),
      imagePath: json['imagePath'] ?? '',
    );
  }
}

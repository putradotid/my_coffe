class UserProfile {
  final String username;
  final String email;

  UserProfile({required this.username, required this.email});

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      username: json['username'] ?? '',
      email: json['email'] ?? '',
    );
  }
}

class LoginResponseModel {
  bool success;
  String message;
  String? email;
  String? username;
  String? role;

  LoginResponseModel({
    required this.success,
    required this.message,
    this.email,
    this.username,
    this.role,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      success: json['success'],
      message: json['message'],
      email: json['data']?['email'],
      username: json['data']?['username'],
      role: json['data']?['role'],
    );
  }
}

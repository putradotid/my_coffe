import 'dart:convert';
import 'package:coffe_shop/customer-ui/models/user_profile.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

Future<UserProfile> fetchUserProfile() async {
  final prefs = await SharedPreferences.getInstance();
  final email = prefs.getString('email');

  if (email == null || email.isEmpty) {
    throw Exception("Email tidak ditemukan di SharedPreferences");
  }

  final response = await http.get(
    Uri.parse(
      'https://4cf8-160-19-86-137.ngrok-free.app/api/profile?email=$email',
    ),
    headers: {'Accept': 'application/json'},
  );

  if (response.statusCode == 200) {
    final jsonData = json.decode(response.body);

    if (jsonData['status'] == true && jsonData['data'] != null) {
      return UserProfile.fromJson(jsonData['data']);
    } else {
      throw Exception("Data profil kosong atau tidak ditemukan");
    }
  } else {
    throw Exception("Gagal memuat data profil");
  }
}

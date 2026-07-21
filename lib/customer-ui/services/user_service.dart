import 'dart:convert';
import 'package:http/http.dart' as http;

class UserService {
  static Future<String?> fetchUsername() async {
    final url = Uri.parse('https://4cf8-160-19-86-137.ngrok-free.app/api/user');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data['username'] ?? 'User';
      } else {
        print('Failed to fetch user: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      print('Error fetching user: $e');
      return null;
    }
  }
}

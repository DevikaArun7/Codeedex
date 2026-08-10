import 'dart:convert'; 
import 'package:http/http.dart' as http; 
import '../models/user_model.dart';

class ApiService {
  static const String baseUrl = 'https://test-ezz1.onrender.com';

  Future<String> verifyOtp(String phone, String otp) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/verify-otp'), 
      headers: {
        'Content-Type': 'application/json', 
      },
      body: jsonEncode({
        'phone': phone,
        'otp': otp,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['token']; 
    }

    throw Exception('OTP verification failed');
  }

  Future<List<UserModel>> getHomeData(String token) async {
    final response = await http.get(
      Uri.parse('$baseUrl/api/users?page=1&limit=10'),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    print('Status Code: ${response.statusCode}');
    print('Response: ${response.body}');

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List users = data['users'];
      return users.map((user) => UserModel.fromJson(user)).toList();
    }

    throw Exception('Failed to load users');
  }
}
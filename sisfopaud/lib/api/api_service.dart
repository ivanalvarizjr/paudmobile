import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  // Base URL - Ganti dengan URL backend Anda
  // Untuk Chrome gunakan localhost, untuk device gunakan IP komputer
  static const String baseUrl = 'http://10.0.2.2:8000/api';
  
  // Singleton pattern
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  // Get token from SharedPreferences
  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  // Save token to SharedPreferences
  Future<void> _saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', token);
  }

  // Delete token from SharedPreferences
  Future<void> _deleteToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
  }

  // Get headers with token
  Future<Map<String, String>> _getHeaders({bool withToken = false}) async {
    Map<String, String> headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };

    if (withToken) {
      final token = await _getToken();
      if (token != null) {
        headers['Authorization'] = 'Bearer $token';
      }
    }

    return headers;
  }

  // ==================== AUTH ENDPOINTS ====================

  // Register - dengan named parameters
  Future<Map<String, dynamic>> register(
    String name,
    String email,
    String password,
    String phone,
  ) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/register'),
        headers: await _getHeaders(),
        body: jsonEncode({
          'name': name,
          'email': email,
          'password': password,
          'phone': phone,
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 201 && data['success']) {
        // Save token
        await _saveToken(data['token']);
        return data;
      } else {
        throw Exception(data['message'] ?? 'Registrasi gagal');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Login - dengan positional parameters
  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      print('Attempting login to: $baseUrl/login');
      print('Email: $email');
      
      final response = await http.post(
        Uri.parse('$baseUrl/login'),
        headers: await _getHeaders(),
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );

      print('Response status: ${response.statusCode}');
      print('Response body: ${response.body}');

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['success']) {
        // Save token
        await _saveToken(data['token']);
        print('Token saved: ${data['token']}');
        return data;
      } else {
        throw Exception(data['message'] ?? 'Login gagal');
      }
    } catch (e) {
      print('Login error: $e');
      throw Exception('Error: $e');
    }
  }

  // Get User Profile (renamed from getUserProfile to getUser)
  Future<Map<String, dynamic>> getUser() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/user'),
        headers: await _getHeaders(withToken: true),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['success']) {
        return data;
      } else {
        throw Exception(data['message'] ?? 'Gagal mendapatkan data user');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Logout
  Future<Map<String, dynamic>> logout() async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/logout'),
        headers: await _getHeaders(withToken: true),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['success']) {
        // Delete token
        await _deleteToken();
        return data;
      } else {
        throw Exception(data['message'] ?? 'Logout gagal');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // ==================== PENDAFTARAN ENDPOINTS ====================

  // Submit Pendaftaran
  Future<Map<String, dynamic>> submitPendaftaran({
    required String namaLengkap,
    required String emailOrtu,
    required String noHpOrtu,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/pendaftaran'),
        headers: await _getHeaders(),
        body: jsonEncode({
          'nama_lengkap': namaLengkap,
          'email_ortu': emailOrtu,
          'no_hp_ortu': noHpOrtu,
          'password': password,
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 201 && data['success']) {
        return data;
      } else {
        throw Exception(data['message'] ?? 'Pendaftaran gagal');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Get All Pendaftaran (User)
  Future<Map<String, dynamic>> getAllPendaftaran() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/pendaftaran'),
        headers: await _getHeaders(withToken: true),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['success']) {
        return data;
      } else {
        throw Exception(data['message'] ?? 'Gagal mendapatkan data pendaftaran');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Get Single Pendaftaran
  Future<Map<String, dynamic>> getPendaftaranById(int id) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/pendaftaran/$id'),
        headers: await _getHeaders(withToken: true),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['success']) {
        return data;
      } else {
        throw Exception(data['message'] ?? 'Data tidak ditemukan');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // ==================== ADMIN ENDPOINTS ====================

  // Get All Users (Admin)
  Future<Map<String, dynamic>> getAllUsers() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/admin/users'),
        headers: await _getHeaders(withToken: true),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['success']) {
        return data;
      } else {
        throw Exception(data['message'] ?? 'Gagal mendapatkan data users');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Get Single User (Admin)
  Future<Map<String, dynamic>> getUserById(int id) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/admin/users/$id'),
        headers: await _getHeaders(withToken: true),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['success']) {
        return data;
      } else {
        throw Exception(data['message'] ?? 'User tidak ditemukan');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Add User (Admin) - dengan named parameters
  Future<Map<String, dynamic>> addUser({
    required String name,
    required String email,
    required String password,
    required String phone,
    required String role,
  }) async {
    try {
      print('Adding user: $name, $email, role: $role');
      
      final response = await http.post(
        Uri.parse('$baseUrl/admin/users'),
        headers: await _getHeaders(withToken: true),
        body: jsonEncode({
          'name': name,
          'email': email,
          'password': password,
          'phone': phone,
          'role': role,
        }),
      );

      print('Add user response: ${response.statusCode}');
      print('Add user body: ${response.body}');

      final data = jsonDecode(response.body);

      if (response.statusCode == 201 && data['success']) {
        return data;
      } else {
        throw Exception(data['message'] ?? 'Gagal menambahkan user');
      }
    } catch (e) {
      print('Add user error: $e');
      throw Exception('Error: $e');
    }
  }

  // Update User (Admin)
  Future<Map<String, dynamic>> updateUser({
    required int id,
    String? name,
    String? email,
    String? password,
    String? phone,
    String? role,
  }) async {
    try {
      Map<String, dynamic> body = {};
      
      if (name != null) body['name'] = name;
      if (email != null) body['email'] = email;
      if (password != null && password.isNotEmpty) body['password'] = password;
      if (phone != null) body['phone'] = phone;
      if (role != null) body['role'] = role;

      print('Updating user $id with: $body');

      final response = await http.put(
        Uri.parse('$baseUrl/admin/users/$id'),
        headers: await _getHeaders(withToken: true),
        body: jsonEncode(body),
      );

      print('Update user response: ${response.statusCode}');
      print('Update user body: ${response.body}');

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['success']) {
        return data;
      } else {
        throw Exception(data['message'] ?? 'Gagal update user');
      }
    } catch (e) {
      print('Update user error: $e');
      throw Exception('Error: $e');
    }
  }

  // Delete User (Admin)
  Future<Map<String, dynamic>> deleteUser(int id) async {
    try {
      print('Deleting user: $id');
      
      final response = await http.delete(
        Uri.parse('$baseUrl/admin/users/$id'),
        headers: await _getHeaders(withToken: true),
      );

      print('Delete user response: ${response.statusCode}');
      print('Delete user body: ${response.body}');

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['success']) {
        return data;
      } else {
        throw Exception(data['message'] ?? 'Gagal menghapus user');
      }
    } catch (e) {
      print('Delete user error: $e');
      throw Exception('Error: $e');
    }
  }

  // Get All Pendaftaran Admin (same as user version, but from admin endpoint)
  Future<Map<String, dynamic>> adminGetAllPendaftaran() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/admin/pendaftaran'),
        headers: await _getHeaders(withToken: true),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['success']) {
        return data;
      } else {
        throw Exception(data['message'] ?? 'Gagal mendapatkan data pendaftaran');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Update Status Pendaftaran (Admin) - dengan positional parameters
  Future<Map<String, dynamic>> updateStatusPendaftaran(
    int id,
    String status,
  ) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/admin/pendaftaran/$id/status'),
        headers: await _getHeaders(withToken: true),
        body: jsonEncode({
          'status': status,
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['success']) {
        return data;
      } else {
        throw Exception(data['message'] ?? 'Gagal update status');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Delete Pendaftaran (Admin)
  Future<Map<String, dynamic>> deletePendaftaran(int id) async {
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/admin/pendaftaran/$id'),
        headers: await _getHeaders(withToken: true),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['success']) {
        return data;
      } else {
        throw Exception(data['message'] ?? 'Gagal menghapus pendaftaran');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // ==================== HELPER METHODS ====================

  // Check if user is logged in
  Future<bool> isLoggedIn() async {
    final token = await _getToken();
    return token != null;
  }

  // Get saved token
  Future<String?> getToken() async {
    return await _getToken();
  }
}
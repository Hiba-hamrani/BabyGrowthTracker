import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio;
  
  // For physical device on WiFi, use the PC's local IP address
  static const String baseUrl = 'http://192.168.8.15:8000/api';

  ApiService() : _dio = Dio(BaseOptions(
    baseUrl: baseUrl,
    headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    },
    connectTimeout: const Duration(seconds: 30),
    receiveTimeout: const Duration(seconds: 30),
  ));

  void setToken(String token) {
    _dio.options.headers['Authorization'] = 'Bearer $token';
  }

  Future<String?> login(String email, String password) async {
    try {
      final response = await _dio.post('/login', data: {
        'email': email,
        'password': password,
      });
      return response.data['access_token'];
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        return null; // Invalid credentials
      }
      rethrow;
    }
  }

  Future<String?> register(String name, String email, String password) async {
    try {
      final response = await _dio.post('/register', data: {
        'name': name,
        'email': email,
        'password': password,
      });
      return response.data['access_token'];
    } on DioException catch (e) {
      if (e.response?.statusCode == 422) {
        // Validation error (e.g., email already exists)
        throw Exception(e.response?.data['message'] ?? 'Erreur de validation');
      }
      rethrow;
    }
  }

  Future<Map<String, dynamic>?> getUser() async {
    try {
      final response = await _dio.get('/user');
      return response.data;
    } catch (e) {
      return null;
    }
  }

  Future<bool> syncData(Map<String, dynamic> data) async {
    try {
      final response = await _dio.post('/sync', data: data);
      return response.data['status'] == 'success';
    } catch (e) {
      return false;
    }
  }

  Future<List<dynamic>?> getMonthlyInfos() async {
    try {
      final response = await _dio.get('/monthly-infos');
      return response.data;
    } catch (e) {
      return null;
    }
  }

  Future<bool> updateProfile(String name) async {
    try {
      await _dio.put('/user/profile', data: {'name': name});
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<String?> updatePassword(String currentPassword, String newPassword, String newPasswordConfirmation) async {
    try {
      await _dio.put('/user/password', data: {
        'current_password': currentPassword,
        'new_password': newPassword,
        'new_password_confirmation': newPasswordConfirmation,
      });
      return null; // Success
    } on DioException catch (e) {
       return e.response?.data['message'] ?? 'Erreur lors du changement de mot de passe';
    } catch (e) {
      return 'Erreur inattendue';
    }
  }
}

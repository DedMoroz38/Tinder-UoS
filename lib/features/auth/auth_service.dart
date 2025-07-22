import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:dating_front/shared/dio_client.dart';

class AuthService {
  final _storage = const FlutterSecureStorage();
  final _dioClient = DioClient();
  final String _tokenKey = 'token';

  Future<void> _saveToken(String token) async {
    await _storage.write(key: _tokenKey, value: token);
  }

  Future<bool> login(String email, String password) async {
    try {
      final response = await _dioClient.dio.post(
        '/auth/login',
        data: {
          'email': email,
          'password': password,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        if (response.data case {'token': final String token}) {
          await _saveToken(token);
          return true;
        }
      }
      return false;
    } catch (e) {
      // Handle error
      print("Error on login: ${e}");
      return false;
    }
  }

  Future<bool> checkProfile() async {
    try {
      final response = await _dioClient.dio.get('/user/me');
      return response.statusCode == 200;
    } catch (e) {
      print(e);
      return false;
    }
  }

  Future<void> logout() async {
    await _storage.delete(key: _tokenKey);
  }

  Future<String?> getToken() async {
    return await _storage.read(key: _tokenKey);
  }

  Future<bool> isAuthenticated() async {
    final token = await getToken();
    return token != null;
  }
} 
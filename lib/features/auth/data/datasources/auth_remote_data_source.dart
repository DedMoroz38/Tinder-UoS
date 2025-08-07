import 'package:dio/dio.dart';
import '../../../../core/network/dio_client.dart';
import '../models/user_model.dart';
import '../models/course_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login(String email, String password);
  Future<void> register(Map<String, dynamic> data);
  Future<bool> checkProfile();
  Future<List<CourseModel>> getCourses();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final DioClient dioClient;

  AuthRemoteDataSourceImpl(this.dioClient);

  @override
  Future<UserModel> login(String email, String password) async {
    final response = await dioClient.dio.post('/auth/login', data: {
      'email': email,
      'password': password,
    });

    return UserModel.fromJson(response.data);
  }

  @override
  Future<void> register(Map<String, dynamic> data) async {
    await dioClient.dio.post('/auth/register', data: data);
  }

  @override
  Future<bool> checkProfile() async {
    try {
      final response = await dioClient.dio.get('/user/me');
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<List<CourseModel>> getCourses() async {
    final response = await dioClient.dio.get('http://127.0.0.1:3000/api/v1/courses/');
    return (response.data as List)
        .map((courseJson) => CourseModel.fromJson(courseJson))
        .toList();
  }
}

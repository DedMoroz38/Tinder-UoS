import 'package:dating_front/features/auth/data/models/user_model.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final FlutterSecureStorage storage;
  final String _tokenKey = 'token';

  AuthRepositoryImpl(this.remoteDataSource, this.storage);

  @override
  Future<UserEntity> login(String email, String password) async {
    final userModel = await remoteDataSource.login(email, password);
    return UserEntity(
      id: userModel.id,
      email: userModel.email,
      name: userModel.name,
    );
  }

  @override
  Future<void> register(Map<String, dynamic> data) {
    return remoteDataSource.register(data);
  }

  @override
  Future<bool> checkProfile() async {
    return await remoteDataSource.checkProfile();
  }

  @override
  Future<String?> getToken() async {
    return await storage.read(key: _tokenKey);
  }

  @override
  Future<bool> isAuthenticated() async {
    final token = await getToken();
    return token != null;
  }

  @override
  Future<void> logout() async {
    await storage.delete(key: _tokenKey);
  }
}

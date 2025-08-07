import '../repositories/auth_repository.dart';

class RegisterUser {
  final AuthRepository repository;

  RegisterUser(this.repository);

  Future<void> call(Map<String, dynamic> data) {
    return repository.register(data);
  }
}

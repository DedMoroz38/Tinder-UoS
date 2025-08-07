import '../../domain/entities/user_entity.dart';

class UserModel extends UserEntity {

  const UserModel({
    required super.id,
    required super.email,
    required super.name,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: 'mock_id',
      email: 'mock_email@example.com',
      name: 'Mock User',
    );
  }

  UserEntity toEntity() {
    return UserEntity(
      id: id,
      email: email,
      name: name,
    );
  }
}
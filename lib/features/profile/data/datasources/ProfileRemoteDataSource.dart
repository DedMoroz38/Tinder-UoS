import 'package:dating_front/features/profile/data/models/profile_model.dart';
import 'package:dio/dio.dart';
import '../../../../core/network/dio_client.dart';

abstract class ProfileRemoteDataSource {
  Future<ProfileModel> getProfile();
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final DioClient dioClient;

  ProfileRemoteDataSourceImpl(this.dioClient);

  @override 
  Future<ProfileModel> getProfile() async {
    final response = await dioClient.dio.get('/profile');
    return ProfileModel.fromJson(response.data);
  }
}

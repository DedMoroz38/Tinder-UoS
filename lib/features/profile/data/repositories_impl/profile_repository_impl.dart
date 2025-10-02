
import 'package:dating_front/features/profile/data/datasources/ProfileRemoteDataSource.dart';
import 'package:dating_front/features/profile/domain/entities/profile_entity.dart';
import 'package:dating_front/features/profile/domain/repositories/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource remoteDataSource;

  ProfileRepositoryImpl(this.remoteDataSource);

  @override
  Future<ProfileEntity> getProfile() async {
    final profileModel = await remoteDataSource.getProfile();
    return ProfileEntity(
      id: profileModel.id,
      email: profileModel.email,
      name: profileModel.name,
      images: profileModel.images.map((imageModel) => 
        ProfileImageEntity(id: imageModel.id, url: imageModel.url)
      ).toList(),
    );
  }
}

import 'package:dating_front/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:dating_front/features/auth/domain/entities/course_entity.dart';
import 'package:dating_front/features/auth/domain/repositories/course_repository.dart';
import 'package:dating_front/features/auth/data/models/course_model.dart';

class CourseRepositoryImpl implements CourseRepository {
  final AuthRemoteDataSource remoteDataSource;

  CourseRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<CourseEntity>> getCourses() async {
    final courseModels = await remoteDataSource.getCourses();
    return courseModels
        .map((model) => CourseEntity(id: model.id, name: model.name))
        .toList();
  }
} 
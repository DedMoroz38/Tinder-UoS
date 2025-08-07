import 'package:dating_front/features/auth/domain/entities/course_entity.dart';
import 'package:dating_front/features/auth/domain/repositories/course_repository.dart';

class GetCourses {
  final CourseRepository repository;

  GetCourses(this.repository);

  Future<List<CourseEntity>> call() async {
    return await repository.getCourses();
  }
} 
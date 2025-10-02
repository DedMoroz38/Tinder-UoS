import 'package:dating_front/features/auth/domain/entities/course_entity.dart';

abstract class CourseRepository {
  Future<List<CourseEntity>> getCourses();
} 
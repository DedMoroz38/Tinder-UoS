import 'package:equatable/equatable.dart';

class CourseEntity extends Equatable {
  final int id;
  final String name;

  const CourseEntity({required this.id, required this.name});

  @override
  List<Object?> get props => [id, name];
} 
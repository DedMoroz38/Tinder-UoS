import 'package:dating_front/features/auth/domain/entities/course_entity.dart';
import 'package:dating_front/features/auth/domain/usecases/get_courses.dart';
import 'package:dating_front/features/auth/presentation/providers/registration_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dating_front/service_locator.dart';

final coursesProvider = FutureProvider<List<CourseEntity>>((ref) async {
  final getCourses = sl<GetCourses>();
  return await getCourses();
});

class Step4Course extends ConsumerWidget {
  const Step4Course({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final coursesAsyncValue = ref.watch(coursesProvider);
    final registrationNotifier = ref.read(registrationProvider.notifier);
    final registrationState = ref.watch(registrationProvider);

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          coursesAsyncValue.when(
            data: (courses) {
              return DropdownButtonFormField<int>(
                value: registrationState.courseId,
                items: courses
                    .map((course) => DropdownMenuItem(
                          value: course.id,
                          child: Text(course.name),
                        ))
                    .toList(),
                onChanged: (int? newValue) {
                  if (newValue != null) {
                    ref
                        .read(registrationProvider.notifier)
                        .setCourseId(newValue);
                  }
                },
                decoration: const InputDecoration(labelText: 'Course of Study'),
              );
            },
            loading: () => const CircularProgressIndicator(),
            error: (err, stack) => Text('Error: $err'),
          ),
        ],
      ),
    );
  }
} 
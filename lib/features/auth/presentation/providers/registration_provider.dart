import 'package:flutter_riverpod/flutter_riverpod.dart';

class RegistrationState {
  final String email;
  final String password;
  final String name;
  final String? dateOfBirth;
  final int? courseId;

  RegistrationState({
    this.email = '',
    this.password = '',
    this.name = '',
    this.dateOfBirth,
    this.courseId,
  });

  RegistrationState copyWith({
    String? email,
    String? password,
    String? name,
    String? dateOfBirth,
    int? courseId,
  }) {
    return RegistrationState(
      email: email ?? this.email,
      password: password ?? this.password,
      name: name ?? this.name,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      courseId: courseId ?? this.courseId,
    );
  }
}

class RegistrationNotifier extends StateNotifier<RegistrationState> {
  RegistrationNotifier() : super(RegistrationState());

  void setEmail(String email) {
    state = state.copyWith(email: email);
  }

  void setPassword(String password) {
    state = state.copyWith(password: password);
  }

  void setName(String name) {
    state = state.copyWith(name: name);
  }

  void setDateOfBirth(String dateOfBirth) {
    state = state.copyWith(dateOfBirth: dateOfBirth);
  }

  void setCourseId(int courseId) {
    state = state.copyWith(courseId: courseId);
  }
}

final registrationProvider =
    StateNotifierProvider<RegistrationNotifier, RegistrationState>((ref) {
  return RegistrationNotifier();
}); 
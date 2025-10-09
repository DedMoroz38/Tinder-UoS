import 'package:dating_front/features/auth/domain/repositories/auth_repository.dart';
import 'package:dating_front/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:dating_front/features/auth/presentation/widgets/course_input_field.dart';
import 'package:dating_front/features/auth/presentation/widgets/date_input_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/registration_provider.dart';
import '../widgets/registration/step4_course.dart';
import '../../domain/usecases/register_user.dart';
import '../../../../service_locator.dart';

class RegistrationPage extends ConsumerStatefulWidget {
  const RegistrationPage({super.key});

  @override
  ConsumerState<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends ConsumerState<RegistrationPage> {
  final PageController _pageController = PageController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();
  final _dateController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  late final RegisterUser _registerUser;

  bool _isLoading = false;
  int _currentPage = 0;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    _dateController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _registerUser = RegisterUser(sl<AuthRepository>());
  }

  Future<void> _submitRegistration() async {
    final registrationState = ref.read(registrationProvider);
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      try {
        final data = {
          "email": _emailController.text,
          "password": _passwordController.text,
          "name": _nameController.text,
          "dateOfBirth": _dateController.text,
          "courseId": registrationState.courseId,
        };
        await _registerUser(data);
        if (!mounted) return;
        context.go('/');
      } catch (e) {
        if (!mounted) return;
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Registration Failed')));
      } finally {
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final coursesAsyncValue = ref.watch(coursesProvider);
    final registrationNotifier = ref.read(registrationProvider.notifier);
    final registrationState = ref.watch(registrationProvider);

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color.fromARGB(255, 255, 106, 0), // фиолетовый
            Color.fromARGB(255, 252, 37, 144), // синий
          ],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        // appBar: AppBar(
        //   title: const Text('Login'),
        //   backgroundColor: Colors
        //       .transparent,
        //   elevation: 0,
        // ),
        body: Padding(
          padding: const EdgeInsets.all(70.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset("assets/images/tinder_logo.png", width: 200),
              SizedBox(height: 30),
              Expanded(
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AuthTextField(
                        controller: _emailController,
                        icon: Icons.email_outlined,
                        text: 'Email',
                        validator: 'Please enter your email',
                        obscureText: false,
                        isEmail: true,
                      ),
                      const SizedBox(height: 16),
                      AuthTextField(
                        controller: _passwordController,
                        icon: Icons.lock_outline,
                        text: 'Password',
                        validator: 'Please enter your password',
                        obscureText: true,
                        isEmail: false,
                      ),
                      const SizedBox(height: 16),
                      AuthTextField(
                        controller: _nameController,
                        icon: Icons.person_2_outlined,
                        text: 'Name',
                        validator: 'Please enter your name',
                        obscureText: false,
                        isEmail: false,
                      ),
                      const SizedBox(height: 16),
                      DateInputField(
                        controller: _dateController,
                        hintText: 'Date of Birth',
                        icon: Icons.cake_outlined,
                        validator: 'Please enter your date of Birth',
                      ),
                      const SizedBox(height: 16),
                      coursesAsyncValue.when(
                        data: (courses) {
                          final courseOptions = courses
                              .map(
                                (course) => CourseOption(
                                  id: course.id,
                                  name: course.name,
                                ),
                              )
                              .toList();

                          return CourseInputField(
                            value: registrationState.courseId,
                            options: courseOptions,
                            onChanged: (newValue) {
                              if (newValue != null) {
                                registrationNotifier.setCourseId(newValue);
                              }
                            },
                            hintText: 'Course of Study',
                            icon: Icons.school_outlined,
                            validator: 'Please select a course',
                          );
                        },
                        loading: () => const CircularProgressIndicator(),
                        error: (err, stack) => Text('Error: $err'),
                      ),

                      const SizedBox(height: 24),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                        ),
                        onPressed: _isLoading ? null : _submitRegistration,
                        child: _isLoading
                            ? const CircularProgressIndicator(
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Colors.white,
                                ),
                              )
                            : const Text(
                                'Register',
                                style: TextStyle(
                                  color: Color.fromARGB(255, 118, 117, 117),
                                ),
                              ),
                      ),
                      const SizedBox(height: 24),
                      TextButton(
                        onPressed: () => context.go('/register'),
                        child: const Text(
                          'Already have an account?\n       Click here to login',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        // body: PageView(
        //   controller: _pageController,
        //   onPageChanged: (int page) {
        //     setState(() {
        //       _currentPage = page;
        //     });
        //   },
        //   children: const <Widget>[
        //     Step1EmailPassword(),
        //     Step2NameSurname(),
        //     Step3DateOfBirth(),
        //     Step4Course(),
        //   ],
        // ),
        // bottomNavigationBar: BottomAppBar(
        //   child: Row(
        //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //     children: <Widget>[
        //       if (_currentPage > 0)
        //         TextButton(
        //           onPressed: _previousPage,
        //           child: const Text('Back'),
        //         ),
        //       if (_currentPage < 3)
        //         TextButton(
        //           onPressed: _nextPage,
        //           child: const Text('Next'),
        //         )
        //       else
        //         TextButton(
        //           onPressed: _submitRegistration,
        //           child: const Text('Register'),
        //         ),
        //     ],
        //   ),
        // ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/registration_provider.dart';
import '../widgets/registration/step1_email_password.dart';
import '../widgets/registration/step2_name_surname.dart';
import '../widgets/registration/step3_date_of_birth.dart';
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
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < 3) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.ease,
      );
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.ease,
      );
    }
  }

  Future<void> _submitRegistration() async {
    final registrationState = ref.read(registrationProvider);
    final registerUser = sl<RegisterUser>();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );

    try {
      final data = {
        'email': registrationState.email,
        'password': registrationState.password,
        'name': registrationState.name,
        'dateOfBirth': registrationState.dateOfBirth,
        'courseId': registrationState.courseId,
      };
      await registerUser(data);

      if (!mounted) return;

      Navigator.of(context).pop();
      context.go('/profile');
    } catch (e) {
      if (!mounted) return;

      Navigator.of(context).pop();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Registration failed: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Register'),
      ),
      body: PageView(
        controller: _pageController,
        onPageChanged: (int page) {
          setState(() {
            _currentPage = page;
          });
        },
        children: const <Widget>[
          Step1EmailPassword(),
          Step2NameSurname(),
          Step3DateOfBirth(),
          Step4Course(),
        ],
      ),
      bottomNavigationBar: BottomAppBar(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            if (_currentPage > 0)
              TextButton(
                onPressed: _previousPage,
                child: const Text('Back'),
              ),
            if (_currentPage < 3)
              TextButton(
                onPressed: _nextPage,
                child: const Text('Next'),
              )
            else
              TextButton(
                onPressed: _submitRegistration,
                child: const Text('Register'),
              ),
          ],
        ),
      ),
    );
  }
} 
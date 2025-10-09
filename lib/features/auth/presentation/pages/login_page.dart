import 'package:dating_front/features/auth/domain/repositories/auth_repository.dart';
import 'package:dating_front/features/auth/domain/usecases/login_user.dart';
import 'package:dating_front/features/auth/presentation/widgets/buttons/auth_text_field.dart';
import 'package:dating_front/service_locator.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  late final LoginUser _loginUser;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loginUser = LoginUser(sl<AuthRepository>());
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      try {
        await _loginUser(_emailController.text, _passwordController.text);
        if (!mounted) return;
        context.go('/');
      } catch (e) {
        if (!mounted) return;
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Login Failed')));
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
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "tinder",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 30),
              Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // TextFormField(
                    //   controller: _emailController,
                    //   decoration: const InputDecoration(labelText: 'Email'),
                    //   validator: (value) {
                    //     if (value == null || value.isEmpty) {
                    //       return 'Please enter your email';
                    //     }
                    //     return null;
                    //   },
                    // ),
                    AuthTextField(
                      controller: _emailController,
                      icon: Icons.email_outlined,
                      text: 'Email',
                      validator: 'Please enter your email',
                      obscureText: false,
                    ),
                    const SizedBox(height: 16),
                    AuthTextField(
                      controller: _passwordController,
                      icon: Icons.lock_outline,
                      text: 'Password',
                      validator: 'Please enter your password',
                      obscureText: true,
                    ),
                    

                    const SizedBox(height: 24),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.white, ),
                      onPressed: _isLoading ? null : _login,
                      child: _isLoading
                          ? const CircularProgressIndicator(
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Colors.white,
                              ),
                            )
                          : const Text('Login', style: TextStyle(color: Color.fromARGB(255, 118, 117, 117)),),
                    ),
                    const SizedBox(height: 24),
                    TextButton(
                      onPressed: () => context.go('/register'),
                      child: const Text('Don\'t have an account? Register now', style: TextStyle(color: Colors.white, ),),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

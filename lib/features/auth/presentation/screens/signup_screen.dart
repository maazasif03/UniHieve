import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/routing/route_names.dart';
import '../../../../core/utils/extensions.dart';
import '../../domain/viewmodels/auth_viewmodel.dart';
import '../widgets/auth_text_field.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AuthViewModel(),
      child: const _SignupContent(),
    );
  }
}

class _SignupContent extends StatefulWidget {
  const _SignupContent();

  @override
  State<_SignupContent> createState() => _SignupContentState();
}

class _SignupContentState extends State<_SignupContent> {
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<AuthViewModel>();
    const bgColor = Color(0xFF656AF3);

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: context.w(24)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: context.h(40)),
              // Logo
              Container(
                width: context.r(220),
                height: context.r(220),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.white.withOpacity(0.18),
                      blurRadius: context.r(50),
                      spreadRadius: context.r(15),
                    ),
                  ],
                ),
                child: Center(
                  child: Image.asset(
                    'assets/images/uni_hieve_logo.png',
                    width: context.r(150),
                    height: context.r(150),
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              SizedBox(height: context.h(32)),
              // Title
              Text(
                'Welcome to UniHive',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: context.sp(24),
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: context.h(12)),
              // Subtitle
              Text(
                'Create your account',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: context.sp(14),
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: context.h(40)),
              // Error Message
              if (viewModel.errorMessage != null) ...[
                Text(
                  viewModel.errorMessage!,
                  style: TextStyle(
                    color: Colors.redAccent.shade100,
                    fontSize: context.sp(13),
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: context.h(16)),
              ],
              // Input Fields
              AuthTextField(
                hintText: 'Full Name',
                controller: _fullNameController,
              ),
              SizedBox(height: context.h(16)),
              AuthTextField(
                hintText: 'Email',
                controller: _emailController,
              ),
              SizedBox(height: context.h(16)),
              AuthTextField(
                hintText: 'Password',
                controller: _passwordController,
                isPassword: true,
              ),
              SizedBox(height: context.h(32)),
              // Signup Button
              SizedBox(
                width: double.infinity,
                height: context.h(56),
                child: ElevatedButton(
                  onPressed: viewModel.isLoading
                      ? null
                      : () {
                          viewModel.signup(
                            context,
                            _fullNameController.text,
                            _emailController.text,
                            _passwordController.text,
                          );
                        },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF656AF3),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(context.r(16)),
                    ),
                    elevation: 0,
                  ),
                  child: viewModel.isLoading
                      ? SizedBox(
                          height: context.r(24),
                          width: context.r(24),
                          child: const CircularProgressIndicator(
                            color: Color(0xFF656AF3),
                            strokeWidth: 2.5,
                          ),
                        )
                      : Text(
                          'Create Account',
                          style: TextStyle(
                            fontSize: context.sp(16),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                ),
              ),
              SizedBox(height: context.h(40)),
              // Footer
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Already have an account? ",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: context.sp(14),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacementNamed(context, RouteNames.login);
                    },
                    child: Text(
                      "Sign In",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: context.sp(14),
                        fontWeight: FontWeight.w700,
                        decoration: TextDecoration.underline,
                        decorationColor: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: context.h(24)),
            ],
          ),
        ),
      ),
    );
  }
}

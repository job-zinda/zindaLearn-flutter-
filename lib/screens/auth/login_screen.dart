
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:zindaonlinetution/core/utils/validator.dart';
import 'package:zindaonlinetution/screens/auth/forgot_password_screen.dart';
import '../../core/constants/app_gaps.dart';
import '../../core/utils/responsive.dart';
import '../../core/constants/app_colors.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  String? emailError;
  String? passwordError;

  bool isEmailTouched = false;
  bool isPasswordTouched = false;

  @override
  void initState() {
    super.initState();

    //  VALIDATE ONLY AFTER TOUCHED
    emailController.addListener(() {
      if (isEmailTouched) {
        setState(() {
          emailError = Validators.email(emailController.text);
        });
      }
    });

    passwordController.addListener(() {
      if (isPasswordTouched) {
        setState(() {
          passwordError = Validators.password(passwordController.text);
        });
      }
    });
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  ///  LOGIN FUNCTION
  void validateAndLogin(BuildContext context) {
    setState(() {
      isEmailTouched = true;
      isPasswordTouched = true;

      emailError = Validators.email(emailController.text);
      passwordError = Validators.password(passwordController.text);
    });

    if (emailError != null || passwordError != null) return;

    context.read<AuthProvider>().login(
          email: emailController.text.trim(),
          password: passwordController.text.trim(),
          context: context,
        );
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: context.r(20)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: context.r(40)),

              // TITLE
              const Text(
                "Welcome back",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),

              AppGaps.h6,

              const Text(
                "Sign in to continue",
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                ),
              ),

              SizedBox(height: context.r(30)),

              //  EMAIL
              const Text("Email"),
              AppGaps.h6,

              Focus(
                onFocusChange: (hasFocus) {
                  if (!hasFocus) {
                    setState(() {
                      isEmailTouched = true;
                      emailError =
                          Validators.email(emailController.text);
                    });
                  }
                },
                child: CustomTextField(
                  controller: emailController,
                  hint: "Enter your email",
                ),
              ),

              if (emailError != null)
                Padding(
                  padding: const EdgeInsets.only(top: 5),
                  child: Text(
                    emailError!,
                    style:
                        const TextStyle(color: Colors.red, fontSize: 12),
                  ),
                ),

              AppGaps.h20,

              //  PASSWORD
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Password"),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              const ForgotPasswordScreen(),
                        ),
                      );
                    },
                    child: const Text(
                      "Forgot password?",
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),

              AppGaps.h6,

              Focus(
                onFocusChange: (hasFocus) {
                  if (!hasFocus) {
                    setState(() {
                      isPasswordTouched = true;
                      passwordError =
                          Validators.password(passwordController.text);
                    });
                  }
                },
                child: CustomTextField(
                  controller: passwordController,
                  hint: "Enter password",
                  isPassword: true,
                  isVisible: auth.isPasswordVisible,
                  onToggle: () => context
                      .read<AuthProvider>()
                      .togglePassword(),
                ),
              ),

              if (passwordError != null)
                Padding(
                  padding: const EdgeInsets.only(top: 5),
                  child: Text(
                    passwordError!,
                    style:
                        const TextStyle(color: Colors.red, fontSize: 12),
                  ),
                ),

              SizedBox(height: context.r(30)),

              //  LOGIN BUTTON
              CustomButton(
                text: "Login",
                isLoading: auth.isLoading,
                onTap: () => validateAndLogin(context),
              ),

              AppGaps.h24,

              //  REGISTER
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text("Don't have an account?"),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                const RegisterScreen(),
                          ),
                        );
                      },
                      child: const Text(
                        "Register",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              AppGaps.h20,
            ],
          ),
        ),
      ),
    );
  }
}
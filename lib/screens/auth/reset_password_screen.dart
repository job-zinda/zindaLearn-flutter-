import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:zindaonlinetution/core/utils/validator.dart';
import '../../providers/auth_provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_gaps.dart';
import '../../core/utils/responsive.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();

  String? passwordError;
  String? confirmError;

  bool isPasswordTouched = false;
  bool isConfirmTouched = false;

  @override
  void initState() {
    super.initState();

    //  validation after touch
    passwordController.addListener(() {
      if (isPasswordTouched) {
        setState(() {
          passwordError = Validators.password(passwordController.text);
        });
      }
    });

    confirmController.addListener(() {
      if (isConfirmTouched) {
        setState(() {
          confirmError = Validators.confirmPassword(
            confirmController.text,
            passwordController.text,
          );
        });
      }
    });
  }

  @override
  void dispose() {
    passwordController.dispose();
    confirmController.dispose();
    super.dispose();
  }

  void submit(BuildContext context) {
    setState(() {
      isPasswordTouched = true;
      isConfirmTouched = true;

      passwordError = Validators.password(passwordController.text);

      confirmError = Validators.confirmPassword(
        confirmController.text,
        passwordController.text,
      );
    });

    if (passwordError != null || confirmError != null) return;

    // Call provider ( API)
    context.read<AuthProvider>().resetPassword(
          password: passwordController.text.trim(),
          context: context,
        );
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("Reset Password"),
        backgroundColor: AppColors.background,
        elevation: 0,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: context.r(20)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: context.r(30)),

            const Text(
              "Create new password",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
            ),

            AppGaps.h8,

            const Text(
              "Your new password must be different",
              style: TextStyle(color: Colors.grey),
            ),

            SizedBox(height: context.r(30)),

            // NEW PASSWORD
            const Text("New Password"),
            AppGaps.h6,

            Focus(
              onFocusChange: (hasFocus) {
                if (!hasFocus) {
                  setState(() {
                    isPasswordTouched = true;
                    passwordError = Validators.password(
                      passwordController.text,
                    );
                  });
                }
              },
              child: CustomTextField(
                controller: passwordController,
                hint: "Enter new password",
                isPassword: true,
                isVisible: auth.isPasswordVisible,
                onToggle: () => context.read<AuthProvider>().togglePassword(),
              ),
            ),

            if (passwordError != null)
              Padding(
                padding: EdgeInsets.only(top: context.r(5)),
                child: Text(
                  passwordError!,
                  style: const TextStyle(color: Colors.red, fontSize: 12),
                ),
              ),

            AppGaps.h20,

            // CONFIRM PASSWORD (NO EYE)
            const Text("Confirm Password"),
            AppGaps.h6,

            Focus(
              onFocusChange: (hasFocus) {
                if (!hasFocus) {
                  setState(() {
                    isConfirmTouched = true;
                    confirmError = Validators.confirmPassword(
                      confirmController.text,
                      passwordController.text,
                    );
                  });
                }
              },
              child: CustomTextField(
                controller: confirmController,
                hint: "Confirm password",
                isPassword: true,
                isVisible: false, //
              ),
            ),

            if (confirmError != null)
              Padding(
                padding: EdgeInsets.only(top: context.r(5)),
                child: Text(
                  confirmError!,
                  style: const TextStyle(color: Colors.red, fontSize: 12),
                ),
              ),

            SizedBox(height: context.r(30)),

            // BUTTON
            CustomButton(
              text: "Reset Password",
              isLoading: auth.isLoading,
              onTap: () => submit(context),
            ),
          ],
        ),
      ),
    );
  }
}


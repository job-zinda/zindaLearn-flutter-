import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:zindaonlinetution/core/utils/validator.dart';
import '../../providers/auth_provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_gaps.dart';
import '../../core/utils/responsive.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {

  final emailController = TextEditingController();

  String? emailError;
  bool isEmailTouched = false;

  @override
  void initState() {
    super.initState();

    //  validation only after touched
    emailController.addListener(() {
      if (isEmailTouched) {
        setState(() {
          emailError = Validators.email(emailController.text);
        });
      }
    });
  }

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  void submit(BuildContext context) {
    setState(() {
      isEmailTouched = true;
      emailError = Validators.email(emailController.text);
    });

    if (emailError != null) return;

    context.read<AuthProvider>().forgotPassword(
      email: emailController.text.trim(),
      context: context,
    );
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("Forgot Password"),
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
              "Reset your password",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w600,
              ),
            ),

            AppGaps.h8,

            const Text(
              "Enter your email to receive reset link",
              style: TextStyle(color: Colors.grey),
            ),

            SizedBox(height: context.r(30)),

            /// EMAIL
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
                padding: EdgeInsets.only(top: context.r(5)),
                child: Text(
                  emailError!,
                  style: const TextStyle(
                    color: Colors.red,
                    fontSize: 12,
                  ),
                ),
              ),

            SizedBox(height: context.r(30)),

            // BUTTON
            CustomButton(
              text: "Send Reset Link",
              isLoading: auth.isLoading,
              onTap: () => submit(context),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:zindaonlinetution/core/utils/validator.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_gaps.dart';
import '../../core/utils/responsive.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_label.dart';
import '../../widgets/custom_textfield.dart';
import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();

  String? nameError;
  String? emailError;
  String? passwordError;
  String? confirmError;

  bool touched = false;

  final syllabusList = ["CBSE", "STATE"];

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmController.dispose();
    super.dispose();
  }

  void validateAndRegister(BuildContext context) {
    setState(() {
      touched = true;

      nameError = Validators.required(nameController.text, "Name");
      emailError = Validators.email(emailController.text);
      passwordError = Validators.password(passwordController.text);
      confirmError = Validators.confirmPassword(
        confirmController.text,
        passwordController.text,
      );
    });

    if (nameError != null ||
        emailError != null ||
        passwordError != null ||
        confirmError != null) {
      return;
    }

    context.read<AuthProvider>().register(
      name: nameController.text.trim(),
      email: emailController.text.trim(),
      password: passwordController.text.trim(),
      confirmPassword: confirmController.text.trim(),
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
          padding: EdgeInsets.all(context.r(16)),
          child: Container(
            padding: EdgeInsets.all(context.r(20)),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(context.r(20)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Create Account",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),

                AppGaps.h20,

                // NAME
                CustomLabel(text: "FULL NAME"),
                CustomTextField(controller: nameController, hint: "Enter name"),
                if (touched && nameError != null) errorText(nameError),

                // EMAIL
                CustomLabel(text: "EMAIL"),
                CustomTextField(
                  controller: emailController,
                  hint: "Enter email",
                ),
                if (touched && emailError != null) errorText(emailError),

                // PASSWORD
                CustomLabel(text: "PASSWORD"),
                CustomTextField(
                  controller: passwordController,
                  hint: "Enter password",
                  isPassword: true,
                  isVisible: auth.isPasswordVisible,
                  onToggle: () => context.read<AuthProvider>().togglePassword(),
                ),
                if (touched && passwordError != null) errorText(passwordError),

                // CONFIRM PASSWORD
                CustomLabel(text: "CONFIRM PASSWORD"),
                CustomTextField(
                  controller: confirmController,
                  hint: "Confirm password",
                  isPassword: true,
                ),
                if (touched && confirmError != null) errorText(confirmError),

                // // SYLLABUS
                // CustomLabel(text: "SYLLABUS"),
                // DropdownButtonFormField<String>(
                //   value: auth.selectedSyllabus,
                //   items: syllabusList
                //       .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                //       .toList(),
                //   onChanged: (val) {
                //     context.read<AuthProvider>().setSyllabus(val!);
                //   },
                //   decoration: InputDecoration(
                //     filled: true,
                //     fillColor: Colors.white,
                //     border: OutlineInputBorder(
                //       borderRadius: BorderRadius.circular(12),
                //     ),
                //   ),
                // ),

                SizedBox(height: context.r(25)),

                // BUTTON
                CustomButton(
                  text: "Register",
                  isLoading: auth.isLoading,
                  onTap: () => validateAndRegister(context),
                ),

                AppGaps.h20,

                // LOGIN
                Center(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text("Already have an account?"),
                      TextButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const LoginScreen(),
                            ),
                          );
                        },
                        child: const Text(
                          "Login",
                          style: TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget errorText(String? msg) {
    return Padding(
      padding: const EdgeInsets.only(top: 5),
      child: Text(
        msg!,
        style: const TextStyle(color: Colors.red, fontSize: 12),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../core/constants/app_colors.dart';
import '../core/utils/responsive.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final bool isPassword;
  final bool isVisible;
  final VoidCallback? onToggle;
  final Function(String)? onChanged;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputType? keyboardType;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.hint,
    this.isPassword = false,
    this.isVisible = false,
    this.onToggle,
    this.onChanged,
    this.inputFormatters,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: isPassword ? !isVisible : false,
      onChanged: onChanged,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters ??
          (isPassword
              ? [LengthLimitingTextInputFormatter(20)]
              : null),
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(context.r(12)),
          borderSide: BorderSide(color: AppColors.border),
        ),
        suffixIcon: isPassword && onToggle != null
            ? IconButton(
                icon: Icon(
                  isVisible
                      ? Icons.visibility
                      : Icons.visibility_off,
                ),
                onPressed: onToggle,
              )
            : null,
      ),
    );
  }
}
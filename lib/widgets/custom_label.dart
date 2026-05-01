import 'package:flutter/material.dart';
import '../core/utils/responsive.dart';

class CustomLabel extends StatelessWidget {
  final String text;

  const CustomLabel({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: context.r(12), bottom: context.r(6)),
      child: Text(
        text,
        style: TextStyle(
          fontSize: context.sp(12),
          fontWeight: FontWeight.w600,
          color: Colors.grey,
        ),
      ),
    );
  }
}
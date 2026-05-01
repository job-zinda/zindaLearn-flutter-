import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_gaps.dart';
import '../core/utils/responsive.dart';

class TermsConditionsScreen extends StatelessWidget {
  const TermsConditionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("Terms & Conditions"),
        backgroundColor: AppColors.card,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(context.r(16)),
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(context.r(16)),
            border: Border.all(color: AppColors.border),
          ),
          padding: EdgeInsets.all(context.r(16)),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Welcome to Zinda Online Tuition",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              AppGaps.h10,
              Text(
                "By using this app, you agree to the following terms and conditions. Please read them carefully.",
                style: TextStyle(color: AppColors.textSecondary, height: 1.5),
              ),
              AppGaps.h16,
              Text(
                "1. Account & Usage",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              AppGaps.h6,
              Text(
                "- You are responsible for maintaining the confidentiality of your account.\n"
                "- Do not misuse the app or attempt to access restricted areas.",
                style: TextStyle(color: AppColors.textSecondary, height: 1.5),
              ),
              AppGaps.h14,
              Text(
                "2. Course Content",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              AppGaps.h6,
              Text(
                "- All course materials are for personal learning only.\n"
                "- Do not copy, share, or resell content without permission.",
                style: TextStyle(color: AppColors.textSecondary, height: 1.5),
              ),
              AppGaps.h14,
              Text(
                "3. Payments & Refunds",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              AppGaps.h6,
              Text(
                "Payments, cancellations, and refunds (if applicable) are handled according to the rules shared inside the app or by our support team.",
                style: TextStyle(color: AppColors.textSecondary, height: 1.5),
              ),
              AppGaps.h14,
              Text(
                "4. Changes to Terms",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              AppGaps.h6,
              Text(
                "We may update these terms from time to time. Continued use of the app means you accept the updated terms.",
                style: TextStyle(color: AppColors.textSecondary, height: 1.5),
              ),
              AppGaps.h14,
              Text(
                "5. Contact",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              AppGaps.h6,
              Text(
                "If you have any questions about these terms, please contact us via Help & Support.",
                style: TextStyle(color: AppColors.textSecondary, height: 1.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_gaps.dart';
import '../core/utils/responsive.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("Privacy Policy"),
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
                "Your Privacy Matters",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              AppGaps.h10,
              Text(
                "This privacy policy explains how we collect, use, and protect your information when you use Zinda Online Tuition.",
                style: TextStyle(color: AppColors.textSecondary, height: 1.5),
              ),
              AppGaps.h16,
              Text(
                "1. Information We Collect",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              AppGaps.h6,
              Text(
                "- Basic profile details (like name and email)\n"
                "- App usage data to improve the experience\n"
                "- Messages you send to support (Call/Chat requests)",
                style: TextStyle(color: AppColors.textSecondary, height: 1.5),
              ),
              AppGaps.h14,
              Text(
                "2. How We Use Information",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              AppGaps.h6,
              Text(
                "- To provide and improve app features\n"
                "- To respond to your support requests\n"
                "- To maintain app security and prevent misuse",
                style: TextStyle(color: AppColors.textSecondary, height: 1.5),
              ),
              AppGaps.h14,
              Text(
                "3. Data Sharing",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              AppGaps.h6,
              Text(
                "We do not sell your personal data. We may share information only when required to provide services, comply with law, or protect users.",
                style: TextStyle(color: AppColors.textSecondary, height: 1.5),
              ),
              AppGaps.h14,
              Text(
                "4. Data Security",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              AppGaps.h6,
              Text(
                "We use reasonable safeguards to protect your data. However, no system is 100% secure.",
                style: TextStyle(color: AppColors.textSecondary, height: 1.5),
              ),
              AppGaps.h14,
              Text(
                "5. Contact",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              AppGaps.h6,
              Text(
                "For privacy questions, please contact us via Help & Support.",
                style: TextStyle(color: AppColors.textSecondary, height: 1.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

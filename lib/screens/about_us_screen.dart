import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_gaps.dart';
import '../core/utils/responsive.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("About Us"),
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
                "Zinda Online Tuition",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              AppGaps.h10,
              Text(
                "We help students learn with expert teachers, structured courses, and personalized support—anytime, anywhere.",
                style: TextStyle(color: AppColors.textSecondary, height: 1.5),
              ),
              AppGaps.h16,
              Text(
                "Our Mission",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              AppGaps.h6,
              Text(
                "To make high-quality learning accessible and affordable, while keeping the experience simple and effective for every student.",
                style: TextStyle(color: AppColors.textSecondary, height: 1.5),
              ),
              AppGaps.h14,
              Text(
                "What We Offer",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              AppGaps.h6,
              Text(
                "- Online tuition with interactive sessions\n"
                "- Talent based courses (music, dance, arts)\n"
                "- Skill based courses (coding, communication)\n"
                "- Dedicated Help & Support",
                style: TextStyle(color: AppColors.textSecondary, height: 1.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

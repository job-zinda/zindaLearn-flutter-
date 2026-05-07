import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:zindaonlinetution/core/constants/app_textstyle.dart';
import 'package:zindaonlinetution/screens/teachers_screen.dart';
import '../core/constants/app_gaps.dart';
import '../core/utils/responsive.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../providers/app_provider.dart';
import '../widgets/custom_app_bar.dart';

class LearningTypeScreen extends StatefulWidget {
  const LearningTypeScreen({super.key});

  @override
  State<LearningTypeScreen> createState() => _LearningTypeScreenState();
}

class _LearningTypeScreenState extends State<LearningTypeScreen> {
  @override
  void initState() {
    super.initState();

    /// API CALL
    Future.microtask(() {
      context.read<AppProvider>().fetchSessions();
    });
  }

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: const AppAppBar(title: "Choose Learning Type"),

      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(context.r(16)),
        child: SizedBox(
          height: context.r(55),
          child: ElevatedButton(
            onPressed: app.sessionType == null
                ? null
                : () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const TeachersScreen()),
                    );
                  },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              disabledBackgroundColor: Colors.grey.shade300,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(context.r(14)),
              ),
            ),
            child: const Text(
              "Continue",
              style: TextStyle(fontSize: 16, color: Colors.white),
            ),
          ),
        ),
      ),

      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(context.r(AppSpacing.screenPadding)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppGaps.h8,

              const Text(
                "Select how you want to learn",
                style: AppTextStyles.subHeading,
              ),

              SizedBox(height: context.r(30)),

              // LOADING
              if (app.isLoading)
                const Center(child: CircularProgressIndicator()),

              // DATA
              if (!app.isLoading)
                Expanded(
                  child: ListView.builder(
                    itemCount: app.sessionList.length,
                    itemBuilder: (context, index) {
                      final item = app.sessionList[index];
                      final isSelected = app.sessionType == item;

                      return Padding(
                        padding: EdgeInsets.only(bottom: context.r(20)),
                        child: GestureDetector(
                          onTap: () {
                            context.read<AppProvider>().setSessionType(item);
                          },

                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 250),

                            height: context.r(220),
                            padding: EdgeInsets.all(context.r(18)),

                            transform: isSelected
                                ? (Matrix4.identity()..scale(1.02))
                                : Matrix4.identity(),

                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(
                                context.r(18),
                              ),

                              border: Border.all(
                                color: isSelected
                                    ? AppColors.primary
                                    : AppColors.border,
                                width: isSelected ? 2 : 1,
                              ),

                              boxShadow: [
                                if (isSelected)
                                  BoxShadow(
                                    color: AppColors.primary.withOpacity(0.2),
                                    blurRadius: context.r(12),
                                    offset: const Offset(0, 5),
                                  ),
                              ],
                            ),

                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      height: context.r(50),
                                      width: context.r(50),
                                      decoration: BoxDecoration(
                                        color: AppColors.primary.withOpacity(
                                          0.1,
                                        ),
                                        borderRadius: BorderRadius.circular(
                                          context.r(14),
                                        ),
                                      ),
                                      child: Icon(
                                        item == "group"
                                            ? Icons.groups
                                            : Icons.person,
                                        color: AppColors.primary,
                                        size: context.r(26),
                                      ),
                                    ),

                                    if (isSelected)
                                      const Icon(
                                        Icons.check_circle,
                                        color: Colors.green,
                                        size: 26,
                                      ),
                                  ],
                                ),

                                AppGaps.h20,

                                Text(
                                  item == "group"
                                      ? "Group / Batch Session"
                                      : "One-to-One Session",
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                AppGaps.h10,

                                Text(
                                  item == "group"
                                      ? "Learn together with peers in structured batch environments. Improve collaboration and knowledge sharing."
                                      : "Get personalized attention with one-to-one sessions tailored to your learning speed and goals.",
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey,
                                    height: 1.4,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

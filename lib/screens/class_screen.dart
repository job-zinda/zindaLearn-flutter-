import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:zindaonlinetution/core/constants/app_textstyle.dart';
import 'package:zindaonlinetution/screens/learning_type_screen.dart';
import '../core/constants/app_gaps.dart';
import '../core/utils/responsive.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../providers/app_provider.dart';

class ClassScreen extends StatefulWidget {
  const ClassScreen({super.key});

  @override
  State<ClassScreen> createState() => _ClassScreenState();
}

class _ClassScreenState extends State<ClassScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<AppProvider>().fetchClasses();
    });
  }

  IconData getIcon(String item) {
    switch (item) {
      case "1-4":
        return Icons.view_week_outlined;
      case "5-7":
        return Icons.auto_stories;
      case "8-10":
        return Icons.cast_for_education;
      case "11-12":
        return Icons.calculate;
      default:
        return Icons.school;
    }
  }

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,

      // bottomNavigationBar: const MainBottomNav(currentIndex: 0),

      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(context.r(AppSpacing.screenPadding)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
           
              Row(
                children: [
                  IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.arrow_back),
                      ),
                      AppGaps.w8,
          const Text("Choose Class", style: AppTextStyles.heading),
                ],
              ),

    

              AppGaps.h6,

              const Text(
                "Select your class to continue your learning journey.",
                style: AppTextStyles.subHeading,
              ),

              AppGaps.h20,

              TextField(
                decoration: InputDecoration(
                  hintText: "Search classes",
                  filled: true,
                  fillColor: Colors.white,
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              AppGaps.h20,

              // LOADING
              if (app.isLoading)
                const Expanded(
                  child: Center(child: CircularProgressIndicator()),
                ),

              // DATA
              if (!app.isLoading)
                Expanded(
                  child: ListView.builder(
                    itemCount: app.classList.length,
                    itemBuilder: (context, index) {
                      final item = app.classList[index];
                      final isSelected = app.selectedClass == item;

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 20),

                        child: GestureDetector(
                          onTap: () async {
                            context.read<AppProvider>().setClass(item);

                            await Future.delayed(
                              const Duration(milliseconds: 150),
                            );

                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>LearningTypeScreen(),
                              ),
                            );
                          },

                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 250),

                            height: context.r(200),
                            padding: EdgeInsets.all(context.r(18)),

                            transform: isSelected
                                ? (Matrix4.identity()..scale(1.02))
                                : Matrix4.identity(),

                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(18),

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
                                    blurRadius: 12,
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
                                      height: 50,
                                      width: 50,
                                      decoration: BoxDecoration(
                                        color: AppColors.primary.withOpacity(
                                          0.1,
                                        ),
                                        borderRadius: BorderRadius.circular(14),
                                      ),
                                      child: Icon(
                                        getIcon(item),
                                        color: AppColors.primary,
                                      ),
                                    ),

                                    if (isSelected)
                                      const Icon(
                                        Icons.check_circle,
                                        color: Colors.green,
                                      ),
                                  ],
                                ),

                                AppGaps.h20,

                                Text(
                                  "Class $item",
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                AppGaps.h10,

                                const Text(
                                  "All subjects available with expert teachers and structured learning.",
                                  style: TextStyle(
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

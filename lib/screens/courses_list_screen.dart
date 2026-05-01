import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_gaps.dart';
import '../core/constants/app_spacing.dart';
import '../core/utils/responsive.dart';
import '../providers/app_provider.dart';
import 'course_details_screen.dart';

class CoursesListScreen extends StatelessWidget {
  final String title;
  final List<Map<String, dynamic>> courses;

  const CoursesListScreen({
    super.key,
    required this.title,
    required this.courses,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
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
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: context.sp(20),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              AppGaps.h12,
              const Text(
                "Select a course to continue.",
                style: TextStyle(color: Colors.grey),
              ),
              AppGaps.h20,
              Expanded(
                child: ListView.builder(
                  itemCount: courses.length,
                  itemBuilder: (context, index) {
                    final item = courses[index];
                    final icon = item["icon"] as IconData? ?? Icons.book;
                    final t = item["title"] as String? ?? "";
                    final sub = item["subtitle"] as String? ?? "";

                    return Container(
                      margin: EdgeInsets.only(bottom: context.r(14)),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(context.r(16)),
                        onTap: () {
                          context.read<AppProvider>().setSelectedCourseTitle(t);
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => CourseDetailsScreen(
                                title: t,
                                subtitle: sub,
                                icon: icon,
                              ),
                            ),
                          );
                        },
                        child: Container(
                          padding: EdgeInsets.all(context.r(16)),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(context.r(16)),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Row(
                            children: [
                              Container(
                                height: context.r(44),
                                width: context.r(44),
                                decoration: BoxDecoration(
                                  color: AppColors.primary.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(
                                    context.r(12),
                                  ),
                                ),
                                child: Icon(icon, color: AppColors.primary),
                              ),
                              AppGaps.w12,
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      t,
                                      style: TextStyle(
                                        fontSize: context.sp(16),
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    AppGaps.h4,
                                    Text(
                                      sub,
                                      style: TextStyle(
                                        fontSize: context.sp(12),
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const Icon(Icons.chevron_right),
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

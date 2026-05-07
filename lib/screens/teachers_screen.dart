import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:zindaonlinetution/core/constants/app_textstyle.dart';
import 'package:zindaonlinetution/screens/teacher_detailes_screen.dart';
import 'package:zindaonlinetution/widgets/custom_bottom_nav.dart';
import '../core/constants/app_gaps.dart';
import '../core/utils/responsive.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../providers/app_provider.dart';
import '../widgets/custom_app_bar.dart';

class TeachersScreen extends StatefulWidget {
  const TeachersScreen({super.key});

  @override
  State<TeachersScreen> createState() => _TeachersScreenState();
}

class _TeachersScreenState extends State<TeachersScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<AppProvider>().fetchTeachers();
    });
  }

  String getImage(String? url) {
    if (url == null || url.isEmpty) {
      return "https://via.placeholder.com/150";
    }
    return url;
  }

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppProvider>();
    final list = app.filteredTeachers;

    final title = switch (app.selectedCourseType) {
      AppCourseType.talentBased => "Talent Teachers",
      AppCourseType.skillBased => "Skill Teachers",
      _ => "Available Teachers",
    };

    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppAppBar(title: title),

      bottomNavigationBar: const MainBottomNav(currentIndex: 1),

      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(context.r(AppSpacing.screenPadding)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppGaps.h6,

              Text(
                app.selectedCourseTitle == null
                    ? "Choose the best teacher for your learning"
                    : "For: ${app.selectedCourseTitle}",
                style: AppTextStyles.subHeading,
              ),

              AppGaps.h20,

              if (app.isLoading)
                const Expanded(
                  child: Center(child: CircularProgressIndicator()),
                ),

              if (!app.isLoading)
                Expanded(
                  child: list.isEmpty
                      ? const Center(
                          child: Text("No teachers found for this selection"),
                        )
                      : ListView.builder(
                          itemCount: list.length,
                          itemBuilder: (context, index) {
                            final teacher = list[index];

                            final name = teacher["name"] ?? "No Name";
                            final subject = teacher["subject"] ?? "No Subject";
                            final rating = teacher["rating"] ?? 0;
                            final description =
                                teacher["description"] ??
                                "No description available";
                            final image = getImage(teacher["image"]);

                            return Padding(
                              padding: const EdgeInsets.only(bottom: 16),
                              child: Container(
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(16),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.05),
                                      blurRadius: 8,
                                      offset: const Offset(0, 3),
                                    ),
                                  ],
                                ),

                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        CircleAvatar(
                                          radius: 28,
                                          backgroundImage: NetworkImage(image),
                                        ),

                                        AppGaps.w12,

                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                name,
                                                style: const TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),

                                              AppGaps.h4,

                                              Text(
                                                subject,
                                                style: const TextStyle(
                                                  fontSize: 13,
                                                  color: AppColors.primary,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),

                                        Row(
                                          children: [
                                            const Icon(
                                              Icons.star,
                                              color: Colors.orange,
                                              size: 18,
                                            ),
                                            AppGaps.w4,
                                            Text(
                                              rating.toString(),
                                              style: const TextStyle(
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),

                                    AppGaps.h12,

                                    Text(
                                      description,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        color: Colors.grey,
                                        height: 1.4,
                                      ),
                                    ),

                                    AppGaps.h10,

                                    Row(
                                      children: [
                                        // const Icon(
                                        //   Icons.access_time,
                                        //   size: 16,
                                        //   color: Colors.grey,
                                        // ),
                                        // const SizedBox(width: 6),
                                        // Text(
                                        //   "Available: $time",
                                        //   style: const TextStyle(
                                        //     fontSize: 13,
                                        //     color: Colors.grey,
                                        //   ),
                                        // ),
                                      ],
                                    ),

                                    AppGaps.h14,

                                    SizedBox(
                                      width: double.infinity,
                                      height: 45,
                                      child: ElevatedButton(
                                        onPressed: () {
                                          context
                                              .read<AppProvider>()
                                              .setSelectedTeacher(teacher);
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  TeacherDetailsScreen(),
                                            ),
                                          );
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: AppColors.primary,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                          ),
                                        ),
                                        child: const Text(
                                          "View Details",
                                          style: TextStyle(color: Colors.white),
                                        ),
                                      ),
                                    ),
                                  ],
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

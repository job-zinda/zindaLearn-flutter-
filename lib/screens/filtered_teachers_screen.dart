import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_gaps.dart';
import '../core/constants/app_spacing.dart';
import '../core/constants/app_textstyle.dart';
import '../core/utils/responsive.dart';
import '../providers/app_provider.dart';
import 'teacher_detailes_screen.dart';

class FilteredTeachersScreen extends StatefulWidget {
  const FilteredTeachersScreen({super.key});

  @override
  State<FilteredTeachersScreen> createState() => _FilteredTeachersScreenState();
}

class _FilteredTeachersScreenState extends State<FilteredTeachersScreen> {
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
      _ => "Teachers",
    };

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
                  Text(title, style: AppTextStyles.heading),
                ],
              ),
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

                            return Container(
                              margin: EdgeInsets.only(bottom: context.r(16)),
                              padding: EdgeInsets.all(context.r(14)),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(
                                  context.r(16),
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.05),
                                    blurRadius: context.r(8),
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
                                        radius: context.r(28),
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
                                              style: TextStyle(
                                                fontSize: context.sp(16),
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            AppGaps.h4,
                                            Text(
                                              subject,
                                              style: TextStyle(
                                                fontSize: context.sp(13),
                                                color: AppColors.primary,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Row(
                                        children: [
                                          Icon(
                                            Icons.star,
                                            color: Colors.orange,
                                            size: context.r(18),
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
                                    style: TextStyle(
                                      fontSize: context.sp(13),
                                      color: Colors.grey,
                                      height: 1.4,
                                    ),
                                  ),
                                  AppGaps.h14,
                                  SizedBox(
                                    width: double.infinity,
                                    height: context.r(45),
                                    child: ElevatedButton(
                                      onPressed: () {
                                        context
                                            .read<AppProvider>()
                                            .setSelectedTeacher(teacher);
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                const TeacherDetailsScreen(),
                                          ),
                                        );
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: AppColors.primary,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            context.r(10),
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

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:zindaonlinetution/screens/contact_screen.dart';
import 'package:zindaonlinetution/screens/review_screen.dart';
import '../core/constants/app_gaps.dart';
import '../core/utils/responsive.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_textstyle.dart';
import '../../providers/app_provider.dart';

class TeacherDetailsScreen extends StatelessWidget {
  const TeacherDetailsScreen({super.key});

  Widget buildStars(BuildContext context, double rating) {
    return Row(
      children: List.generate(5, (index) {
        return Icon(
          index < rating.round() ? Icons.star : Icons.star_border,
          color: Colors.orange,
          size: context.r(18),
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppProvider>();
    final teacher = app.selectedTeacher;

    if (teacher == null) {
      return const Scaffold(body: Center(child: Text("No teacher data")));
    }

    final name = teacher["name"] ?? "No Name";
    final subject = teacher["subject"] ?? "Subject";
    final classLevel = teacher["class"] ?? "Class";
    final rating = (teacher["rating"] ?? 0).toDouble();
    final description = teacher["description"] ?? "No description available";
    // final time = teacher["time"] ?? "Not available";
    final image = teacher["image"] ?? "https://via.placeholder.com/150";

    final subjects = teacher["subjects"] ?? [];

    return Scaffold(
      backgroundColor: AppColors.background,

      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(context.r(AppSpacing.screenPadding)),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back),
                  ),
                  AppGaps.w10,
                  const Text("Teacher Details", style: AppTextStyles.heading),
                ],
              ),

              AppGaps.h20,

              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: context.r(50),
                        backgroundImage: NetworkImage(image),
                      ),

                      AppGaps.h12,

                      Text(
                        name,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      AppGaps.h6,

                      Text(
                        "$subject | $classLevel",
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppColors.primary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      AppGaps.h10,

                      buildStars(context, rating),

                      AppGaps.h20,

                      Align(
                        alignment: Alignment.centerLeft,
                        child: const Text(
                          "About",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      AppGaps.h6,

                      Text(
                        description,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                          height: 1.4,
                        ),
                      ),

                      AppGaps.h20,

                      if (subjects.isNotEmpty) ...[
                        Align(
                          alignment: Alignment.centerLeft,
                          child: const Text(
                            "Subjects",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        AppGaps.h8,

                        Wrap(
                          spacing: context.r(8),
                          children: subjects.map<Widget>((sub) {
                            return Chip(
                              label: Text(sub),
                              backgroundColor: AppColors.primary.withOpacity(
                                0.1,
                              ),
                            );
                          }).toList(),
                        ),

                        AppGaps.h20,
                      ],

                      AppGaps.h6,

                      Row(children: [
                        
                        ],
                      ),

                      AppGaps.h20,

                      Align(
                        alignment: Alignment.centerLeft,
                        child: const Text(
                          "Reviews",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      AppGaps.h10,
                      Container(
                        padding: EdgeInsets.all(context.r(12)),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(context.r(12)),
                        ),
                        child: const Text(
                          "Great teacher with clear explanations!",
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => WriteReviewScreen(),
                          ),
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.primary),
                      ),
                      child: const Text(
                        "Add Review",
                        style: TextStyle(color: AppColors.primary),
                      ),
                    ),
                  ),

                  AppGaps.w10,

                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ContactUsScreen(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                      ),
                      child: const Text(
                        "Contact Us",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),

              AppGaps.h10,
            ],
          ),
        ),
      ),
    );
  }
}

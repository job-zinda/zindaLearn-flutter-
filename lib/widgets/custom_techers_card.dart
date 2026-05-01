import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_gaps.dart';
import '../core/utils/responsive.dart';

class TeacherCard extends StatelessWidget {
  final String name;
  final String subject;
  final String description;
  final double rating;
  final String imageUrl;
  final List<String> slots;

  const TeacherCard({
    super.key,
    required this.name,
    required this.subject,
    required this.description,
    required this.rating,
    required this.imageUrl,
    required this.slots,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: context.r(16)),
      padding: EdgeInsets.all(context.r(16)),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(context.r(16)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: context.r(6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: context.r(22),
                backgroundImage: NetworkImage(imageUrl),
              ),

              AppGaps.w10,

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: context.sp(15),
                      ),
                    ),
                    Text(
                      subject,
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: context.sp(12),
                      ),
                    ),
                  ],
                ),
              ),

              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: context.r(8),
                  vertical: context.r(4),
                ),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(context.r(8)),
                ),
                child: Text("⭐ $rating"),
              ),
            ],
          ),

          AppGaps.h10,

          Text(
            description,
            style: TextStyle(fontSize: context.sp(12), color: Colors.grey),
          ),

          AppGaps.h12,

          /// TIME SLOTS
          Wrap(
            spacing: context.r(8),
            children: slots
                .map(
                  (e) => Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: context.r(10),
                      vertical: context.r(6),
                    ),
                    decoration: BoxDecoration(
                      color: Colors.deepPurple.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(context.r(8)),
                    ),
                    child: Text(
                      e,
                      style: TextStyle(
                        fontSize: context.sp(11),
                        color: Colors.deepPurple,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),

          AppGaps.h12,

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(context.r(12)),
                ),
              ),
              child: const Text("View Details"),
            ),
          ),
        ],
      ),
    );
  }
}

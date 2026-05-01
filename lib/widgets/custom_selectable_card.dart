import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_gaps.dart';
import '../core/utils/responsive.dart';

class SelectableCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool isSelected;
  final VoidCallback onTap;

  const SelectableCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: EdgeInsets.only(bottom: context.r(20)),
        padding: EdgeInsets.all(context.r(20)),

        constraints: BoxConstraints(minHeight: context.r(130)),

        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(context.r(18)),

          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
            width: isSelected ? 1.5 : 1,
          ),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: context.r(10),
              offset: const Offset(0, 4),
            ),
          ],
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(context.r(14)),
              decoration: BoxDecoration(
                color: Colors.deepPurple.withOpacity(0.1),
                borderRadius: BorderRadius.circular(context.r(14)),
              ),
              child: Icon(icon, color: Colors.deepPurple, size: context.r(26)),
            ),

            AppGaps.h16,

            Text(
              title,
              style: TextStyle(
                fontSize: context.sp(17),
                fontWeight: FontWeight.w600,
              ),
            ),

            AppGaps.h8,

            Text(
              subtitle,
              style: TextStyle(
                fontSize: context.sp(13),
                color: Colors.grey,
                height: 1.4, // better readability
              ),
            ),
          ],
        ),
      ),
    );
  }
}

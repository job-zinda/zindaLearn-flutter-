import 'package:flutter/material.dart';
import 'package:zindaonlinetution/screens/about_us_screen.dart';
import '../core/constants/app_colors.dart';
import 'package:zindaonlinetution/screens/contact_screen.dart';
import 'package:zindaonlinetution/screens/edit_profile_screen.dart';
import 'package:zindaonlinetution/screens/privacy_policy_screen.dart';
import 'package:zindaonlinetution/screens/terms_conditions_screen.dart';
import '../core/constants/app_gaps.dart';
import '../core/utils/responsive.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Widget menuTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(title, style: const TextStyle(color: AppColors.textPrimary)),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 16,
        color: AppColors.textSecondary,
      ),
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        title: const Text("Profile"),
        backgroundColor: AppColors.card,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),

      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: context.r(24)),
            decoration: const BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
            ),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 45,
                  backgroundImage: NetworkImage(""),
                ),

                AppGaps.h12,

                const Text(
                  "NAME",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                AppGaps.h4,

                const Text(
                  "Email",
                  style: TextStyle(color: AppColors.textSecondary),
                ),

                AppGaps.h12,

                ElevatedButton(
                  onPressed: () async {
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const EditProfileScreen(
                          name: "name",
                          email: "email",
                        ),
                      ),
                    );

                    if (result != null) {
                      // You can update UI using setState (if StatefulWidget)
                      print(result["name"]);
                      print(result["email"]);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text("Edit Profile"),
                ),
              ],
            ),
          ),

          AppGaps.h16,

          Container(
            margin: EdgeInsets.symmetric(horizontal: context.r(16)),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                menuTile(
                  icon: Icons.menu_book,
                  title: "My Courses",
                  onTap: () {},
                ),

                const Divider(height: 1, color: AppColors.border),

                menuTile(
                  icon: Icons.rate_review,
                  title: "My Reviews",
                  onTap: () {},
                ),

                const Divider(height: 1, color: AppColors.border),

                menuTile(
                  icon: Icons.support_agent,
                  title: "Help & Support",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ContactUsScreen(),
                      ),
                    );
                  },
                ),

                const Divider(height: 1, color: AppColors.border),

                menuTile(
                  icon: Icons.description_outlined,
                  title: "Terms & Conditions",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const TermsConditionsScreen(),
                      ),
                    );
                  },
                ),

                const Divider(height: 1, color: AppColors.border),

                menuTile(
                  icon: Icons.privacy_tip_outlined,
                  title: "Privacy Policy",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const PrivacyPolicyScreen(),
                      ),
                    );
                  },
                ),

                const Divider(height: 1, color: AppColors.border),

                menuTile(
                  icon: Icons.info_outline,
                  title: "About Us",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const AboutUsScreen()),
                    );
                  },
                ),

                const Divider(height: 1, color: AppColors.border),

                menuTile(icon: Icons.logout, title: "Logout", onTap: () {}),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

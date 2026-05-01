import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:zindaonlinetution/screens/chat_screen.dart';
import '../providers/contact_provider.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_spacing.dart';
import '../core/constants/app_gaps.dart';
import '../core/utils/responsive.dart';

class ContactUsScreen extends StatefulWidget {
  const ContactUsScreen({super.key});

  @override
  State<ContactUsScreen> createState() => _ContactUsScreenState();
}

class _ContactUsScreenState extends State<ContactUsScreen> {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ContactProvider>();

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
                  const Text(
                    "Contact Admin",
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ],
              ),

              AppGaps.h20,

              Text(
                "Choose an option",
                style: TextStyle(
                  fontSize: context.sp(20),
                  fontWeight: FontWeight.bold,
                ),
              ),

              AppGaps.h8,

              const Text(
                "You can request a call from admin or start a chat request.",
                style: TextStyle(color: Colors.grey, height: 1.5),
              ),

              AppGaps.h20,

              SizedBox(
                width: double.infinity,
                height: context.r(50),
                child: ElevatedButton.icon(
                  onPressed: provider.isLoading
                      ? null
                      : () {
                          context.read<ContactProvider>().sendMessage(
                                message: "Call request: Please call me back.",
                                context: context,
                              );
                        },
                  icon: provider.isLoading
                      ? const SizedBox()
                      : const Icon(Icons.call),
                  label: provider.isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text("Call Admin"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(context.r(14)),
                    ),
                  ),
                ),
              ),

              AppGaps.h12,

              SizedBox(
                width: double.infinity,
                height: context.r(50),
                child: OutlinedButton.icon(
                  onPressed: provider.isLoading
                      ? null
                      : () async {
                          await context.read<ContactProvider>().sendMessage(
                                message: "Chat request: I want to chat with admin.",
                                context: context,
                                popOnSuccess: false,
                              );

                          if (!context.mounted) return;
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const ChatScreen(),
                            ),
                          );
                        },
                  icon: const Icon(Icons.chat),
                  label: const Text("Chat Us"),
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(context.r(14)),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

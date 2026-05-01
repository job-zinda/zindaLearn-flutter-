import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/chat_provider.dart';
import '../widgets/custom_bottom_nav.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_gaps.dart';
import '../core/utils/responsive.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final controller = TextEditingController();

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<ChatProvider>().loadMessages();
    });
  }

  @override
  Widget build(BuildContext context) {
    final chat = context.watch<ChatProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,

      bottomNavigationBar: const MainBottomNav(currentIndex: 2),

      body: SafeArea(
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(context.r(16)),
              child: Row(
                children: [
                  Icon(Icons.chat, color: AppColors.primary),
                  AppGaps.w10,
                  Text(
                    "Chat with Admin",
                    style: TextStyle(
                      fontSize: context.sp(18),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            // MESSAGES
            Expanded(
              child: chat.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : ListView.builder(
                      padding: EdgeInsets.all(context.r(12)),
                      itemCount: chat.messages.length,
                      itemBuilder: (context, index) {
                        final msg = chat.messages[index];

                        return Align(
                          alignment: msg.isUser
                              ? Alignment.centerRight
                              : Alignment.centerLeft,

                          child: Container(
                            margin: EdgeInsets.symmetric(vertical: context.r(6)),
                            padding: EdgeInsets.all(context.r(12)),

                            decoration: BoxDecoration(
                              color: msg.isUser
                                  ? AppColors.primary
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(context.r(14)),
                            ),

                            child: Text(
                              msg.message,
                              style: TextStyle(
                                color: msg.isUser ? Colors.white : Colors.black,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),

            // INPUT
            Container(
              padding: EdgeInsets.all(context.r(10)),
              decoration: const BoxDecoration(color: Colors.white),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: controller,
                      decoration: InputDecoration(
                        hintText: "Type message...",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(context.r(12)),
                        ),
                      ),
                    ),
                  ),

                  AppGaps.w10,

                  IconButton(
                    icon: const Icon(Icons.send, color: AppColors.primary),
                    onPressed: () {
                      context.read<ChatProvider>().send(controller.text);
                      controller.clear();
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

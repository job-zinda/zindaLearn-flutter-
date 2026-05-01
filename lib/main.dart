import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:zindaonlinetution/providers/app_provider.dart';
import 'package:zindaonlinetution/providers/auth_provider.dart';
import 'package:zindaonlinetution/providers/chat_provider.dart';
import 'package:zindaonlinetution/providers/contact_provider.dart';
import 'package:zindaonlinetution/providers/home_provider.dart';
import 'package:zindaonlinetution/screens/chat_screen.dart';
import 'package:zindaonlinetution/screens/class_screen.dart';
import 'package:zindaonlinetution/screens/home_screen.dart';
import 'package:zindaonlinetution/screens/profile_screen.dart';
import 'package:zindaonlinetution/screens/splash/splash_screen.dart';
import 'package:zindaonlinetution/screens/teachers_screen.dart';
import 'core/constants/app_colors.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ContactProvider()),
        ChangeNotifierProvider(create: (_) => ChatProvider()),
        ChangeNotifierProvider(create: (_) => HomeProvider()),
      ],

      child: MaterialApp(
        debugShowCheckedModeBanner: false,

        theme: ThemeData(
          scaffoldBackgroundColor: AppColors.background,

          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.white,
            elevation: 0,
            centerTitle: true,
            titleTextStyle: TextStyle(
              color: Colors.black,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
            iconTheme: IconThemeData(color: Colors.black),
          ),

          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),

        home: const SplashScreen(),

        initialRoute: "/splash",

         routes: {
          "/splash": (context) => const SplashScreen(),

         
          "/home": (context) => const HomeScreen(),

          "/class": (context) => const ClassScreen(),
          "/teachers": (context) => const TeachersScreen(),
          "/chat": (context) => const ChatScreen(),
           "/profile": (context) => const ProfileScreen(),
        },
      ),
    );
  }
}

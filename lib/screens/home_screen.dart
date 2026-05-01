import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:zindaonlinetution/widgets/custom_banner.dart';

import '../core/constants/app_gaps.dart';
import '../core/utils/responsive.dart';
import '../providers/home_provider.dart';
import '../providers/app_provider.dart';
import '../screens/courses_list_screen.dart';
import '../widgets/custom_bottom_nav.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<HomeProvider>().fetchHome();
    });
  }

  /// SECTION TITLE
  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        title,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget categoryCard({
    required String title,
    required String description,
    required String image,
  }) {
    return _AnimatedCategoryCard(
      title: title,
      description: description,
      image: image,
      onTap: () {
        final app = context.read<AppProvider>();

        if (title == "Online Tuition") {
          app.setCourseType(AppCourseType.onlineTuition);
          Navigator.pushNamed(context, "/class");
          return;
        }

        if (title == "Talent Based Courses") {
          app.setCourseType(AppCourseType.talentBased);
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => CoursesListScreen(
                title: "Talent Based Courses",
                courses: app.talentCourses,
              ),
            ),
          );
          return;
        }

        if (title == "Skill Based Courses") {
          app.setCourseType(AppCourseType.skillBased);
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => CoursesListScreen(
                title: "Skill Based Courses",
                courses: app.skillCourses,
              ),
            ),
          );
          return;
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final home = context.watch<HomeProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      bottomNavigationBar: const MainBottomNav(currentIndex: 0),

      body: SafeArea(
        child: home.isLoading
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppGaps.h16,

                    AppGaps.h20,

                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        "Welcome Back",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    AppGaps.h6,

                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        "Choose your learning path",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),

                    AppGaps.h20,

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: BannerCarousel(banners: home.banners),
                    ),

                    AppGaps.h28,

                    sectionTitle("Our Courses"),

                    AppGaps.h12,

                    Column(
                      children: [
                        categoryCard(
                          title: "Online Tuition",
                          description:
                              "Interactive live classes with expert tutors, structured lessons, and continuous assessments to ensure strong academic performance.",
                          image:
                              "https://images.unsplash.com/photo-1606326608606-aa0b62935f2b",
                        ),

                        categoryCard(
                          title: "Talent Based Courses",
                          description:
                              "Enhance creativity through music, dance, drawing, and arts. Designed to build confidence and personal expression.",
                          image:
                              "https://images.unsplash.com/photo-1511379938547-c1f69419868d",
                        ),

                        categoryCard(
                          title: "Skill Based Courses",
                          description:
                              "Learn coding, communication, and real-world skills that prepare you for career growth and future opportunities.",
                          image:
                              "https://images.unsplash.com/photo-1518770660439-4636190af475",
                        ),
                      ],
                    ),

                    AppGaps.h28,

                    sectionTitle("What Students Say"),

                    AppGaps.h12,

                    SizedBox(
                      height: 160,
                      child: ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        scrollDirection: Axis.horizontal,
                        itemCount: home.testimonials.length,
                        itemBuilder: (context, index) {
                          final item = home.testimonials[index];

                          return Container(
                            width: 260,
                            margin: const EdgeInsets.only(right: 12),
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.04),
                                  blurRadius: 6,
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    const CircleAvatar(
                                      radius: 16,
                                      child: Icon(Icons.person),
                                    ),
                                    AppGaps.w8,
                                    Text(
                                      item["name"] ?? "",
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),

                                AppGaps.h10,

                                Text(
                                  item["text"] ?? "",
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),

                    AppGaps.h30,
                  ],
                ),
              ),
      ),
    );
  }
}

class _AnimatedCategoryCard extends StatefulWidget {
  final String title;
  final String description;
  final String image;
  final VoidCallback onTap;

  const _AnimatedCategoryCard({
    required this.title,
    required this.description,
    required this.image,
    required this.onTap,
  });

  @override
  State<_AnimatedCategoryCard> createState() => _AnimatedCategoryCardState();
}

class _AnimatedCategoryCardState extends State<_AnimatedCategoryCard> {
  double scale = 1.0;

  void _onTapDown(TapDownDetails details) {
    setState(() => scale = 0.96);
  }

  void _onTapUp(TapUpDetails details) {
    setState(() => scale = 1.0);
  }

  void _onTapCancel() {
    setState(() => scale = 1.0);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,

      child: AnimatedScale(
        scale: scale,
        duration: const Duration(milliseconds: 120),

        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 10),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(20),
                ),
                child: Image.network(
                  widget.image,
                  height: context.r(220),
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    AppGaps.h8,

                    Text(
                      widget.description,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

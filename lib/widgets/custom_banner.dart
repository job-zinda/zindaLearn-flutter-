import 'dart:async';
import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_gaps.dart';
import '../core/utils/responsive.dart';

class BannerCarousel extends StatefulWidget {
  final List banners;

  const BannerCarousel({super.key, required this.banners});

  @override
  State<BannerCarousel> createState() => _BannerCarouselState();
}

class _BannerCarouselState extends State<BannerCarousel> {
  final PageController _controller = PageController();

  int currentIndex = 0;
  Timer? timer;

  String getImage(dynamic item) {
    if (item is String) return item;
    if (item is Map && item["image"] != null) return item["image"];
    return "";
  }

  @override
  void initState() {
    super.initState();

    timer = Timer.periodic(const Duration(seconds: 3), (Timer timer) {
      if (_controller.hasClients && widget.banners.isNotEmpty) {
        currentIndex++;

        if (currentIndex >= widget.banners.length) {
          currentIndex = 0;
        }

        _controller.animateToPage(
          currentIndex,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.banners.isEmpty) {
      return const SizedBox();
    }

    return Column(
      children: [

        /// 🔹 SLIDER
        SizedBox(
          height: context.r(180),
          child: PageView.builder(
            controller: _controller,
            itemCount: widget.banners.length,
            onPageChanged: (index) {
              setState(() => currentIndex = index);
            },
            itemBuilder: (context, index) {
              final item = widget.banners[index];
              final imageUrl = getImage(item);

              return Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(context.r(18)),
                  image: DecorationImage(
                    image: NetworkImage(imageUrl),
                    fit: BoxFit.cover,
                  ),
                ),
              );
            },
          ),
        ),

        AppGaps.h10,

        /// 🔥 DOTS
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(widget.banners.length, (index) {
            final isActive = currentIndex == index;

            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: EdgeInsets.symmetric(horizontal: context.r(4)),
              height: context.r(8),
              width: isActive ? context.r(20) : context.r(8),
              decoration: BoxDecoration(
                color: isActive
                    ? AppColors.primary
                    : Colors.grey.shade300,
                borderRadius: BorderRadius.circular(context.r(10)),
              ),
            );
          }),
        ),
      ],
    );
  }
}
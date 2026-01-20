import 'dart:async';
import 'package:flutter/material.dart';

class HomeAdCarousel extends StatefulWidget {
  const HomeAdCarousel({super.key});

  @override
  State<HomeAdCarousel> createState() => _HomeAdCarouselState();
}

class _HomeAdCarouselState extends State<HomeAdCarousel> {
  final PageController _pageController = PageController();
  int activeIndex = 0;

  final List<String> adImages = [
    "assets/ads/ad1.jpg",
    "assets/ads/ad2.jpg",
    "assets/ads/ad3.jpg",
  ];

  Timer? autoSlideTimer;

  @override
  void initState() {
    super.initState();
    startAutoSlide();
  }

  void startAutoSlide() {
    autoSlideTimer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (_pageController.hasClients) {
        int nextPage = (activeIndex + 1) % adImages.length;
        _pageController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    autoSlideTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;
    final double carouselHeight = screenHeight * 0.25;
    final double finalHeight = carouselHeight.clamp(180, 220);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: finalHeight,
          width: double.infinity,
          child: PageView.builder(
            controller: _pageController,
            itemCount: adImages.length,
            onPageChanged: (index) {
              setState(() => activeIndex = index);
            },
            itemBuilder: (context, index) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  adImages[index],
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 10),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(adImages.length, (index) {
            bool isActive = index == activeIndex;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: isActive ? 12 : 8,
              height: isActive ? 12 : 8,
              decoration: BoxDecoration(
                color: isActive
                    ? const Color.fromRGBO(122, 77, 255, 1)
                    : const Color.fromRGBO(122, 77, 255, 1).withOpacity(0.4),
                shape: BoxShape.circle,
              ),
            );
          }),
        ),
      ],
    );
  }
}

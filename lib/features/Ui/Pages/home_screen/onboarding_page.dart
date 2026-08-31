import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sea_trip_app/core/Utils/app_colors.dart';

import '../../../../core/Utils/app_route.dart';

class OnboardingModel {
  final String background;
  final String image;
  final String title;
  final String description;

  OnboardingModel({
    required this.background,
    required this.image,
    required this.title,
    required this.description,
  });
}

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _pageController = PageController();

  int currentPage = 0;

  final List<OnboardingModel> pages = [
    OnboardingModel(
      background: "assets/images/beach1.png",
      image: "assets/images/sea.png",
      title: "Explore The Sea",
      description:
      "Discover amazing beaches and unforgettable sea adventures.",
    ),
    OnboardingModel(
      background: "assets/images/beach2.png",
      image: "assets/images/sea.png",
      title: "Book Easily",
      description:
      "Book your favorite sea trip in just a few simple steps.",
    ),
    OnboardingModel(
      background: "assets/images/beach3.png",
      image: "assets/images/sea.png",
      title: "Enjoy Your Journey",
      description:
      "Make memories with your friends  on every trip.",
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// Background Image
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 500),
            child: Image.asset(
              pages[currentPage].background,
              key: ValueKey(pages[currentPage].background),
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                /// Skip
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 10.h,
                  ),
                  child: Align(
                    alignment: Alignment.topRight,
                    child: TextButton(
                      onPressed: () {
                        Navigator.pushReplacementNamed(
                          context,
                          AppRoute.loginRoute,
                        );
                      },
                      child: Text(
                        "Skip",
                        style: TextStyle(
                          color: AppColors.amberColor,
                          fontSize: 20.sp,
                        ),
                      ),
                    ),
                  ),
                ),

                /// Pages
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: pages.length,
                    onPageChanged: (index) {
                      setState(() {
                        currentPage = index;
                      });
                    },
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.all(24.w),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              pages[index].image,
                              height: 300.h,
                            ),

                            SizedBox(height: 40.h),

                            Text(
                              pages[index].title,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 30.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            SizedBox(height: 20.h),

                            Text(
                              pages[index].description,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: AppColors.blackColor,
                                fontSize: 18.sp,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),

                /// Indicators
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    pages.length,
                        (index) => AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: EdgeInsets.symmetric(horizontal: 4.w),
                      width: currentPage == index ? 25.w : 8.w,
                      height: 8.h,
                      decoration: BoxDecoration(
                        color: currentPage == index
                            ? AppColors.blueColor
                            : Colors.white38,
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 20.h),

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: SizedBox(
                    width: double.infinity,
                    height: 55.h,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.blueColor,
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                      ),
                      onPressed: () {
                        if (currentPage == pages.length - 1) {
                          Navigator.pushReplacementNamed(
                            context,
                            AppRoute.loginRoute,
                          );
                        } else {
                          _pageController.nextPage(
                            duration: const Duration(milliseconds: 400),
                            curve: Curves.easeInOut,
                          );
                        }
                      },
                      child: Text(
                        currentPage == pages.length - 1
                            ? "Get Started"
                            : "Next",
                        style: TextStyle(
                          color: AppColors.whiteColor,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 30.h),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sea_trip_app/features/Ui/Pages/home_screen/home_screen.dart';

import 'core/Utils/app_route.dart';
import 'core/Utils/app_theme.dart';
import 'features/Ui/Pages/home_screen/onboarding_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(

      designSize: const Size(430, 932),
      minTextAdapt: true,
      splitScreenMode: true,
      builder:(context, child) {

        return MaterialApp(
          title: 'Sea Trip',
          debugShowCheckedModeBanner: false,

          theme: AppTheme.lightTheme,


          home: const HomeScreen(),

          routes: {

            AppRoute.homeRoute: (context) => HomeScreen(),
          },

        );
      } ,
    );
  }
}



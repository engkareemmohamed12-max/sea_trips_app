
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sea_trip_app/core/Utils/app_colors.dart';

class AppStyles {

  static final TextStyle bold24 = GoogleFonts.poppins(

    fontSize: 24,
    fontWeight: FontWeight.w400,
    color: AppColors.blueColor


  );


  static final TextStyle bold20 = GoogleFonts.poppins(

      fontSize: 20,
      fontWeight: FontWeight.w400,
      color: AppColors.blueColor


  );


  static final TextStyle semi20Primary = GoogleFonts.poppins(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.primaryColor,
  );


  static final TextStyle regular14Text = GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.primaryColor,
  );


}
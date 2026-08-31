import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../Utils/app_colors.dart';


typedef OnChanged = void Function(String)? ;
typedef OnValidator = String? Function(String?)? ;

class CustomTextField extends StatelessWidget {
  final Color? cursorColor ;
  final String? hintText ;
  final TextStyle? hintStyle ;
  final String? labelText ;
  final TextStyle? labelStyle ;
  final TextStyle? style ;
  final Widget? prefixIcons;
  final Widget? suffixIcons;
  OnChanged onChanged ;
  TextEditingController? controller;
  int? maxLines;
  OnValidator validator ;
  final bool obscureText;
  TextInputType keyboardType ;
  final double? height;


  CustomTextField({super.key ,  this.cursorColor , this.hintText , this.hintStyle , this.labelText , this.labelStyle ,
    this.style , this.prefixIcons , this.suffixIcons , this.onChanged , this.controller , this.maxLines ,
    this.validator , this.obscureText = false , this.keyboardType = TextInputType.text , this.height
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: TextFormField(
        cursorColor: cursorColor,
        obscureText: obscureText,
        keyboardType: keyboardType,
        maxLines: maxLines ?? 1,
        style: TextStyle(
          fontSize: 12.sp,
        ),
        decoration: InputDecoration(
          enabledBorder: _builtDecorationBorder(radius: 12.r,
              borderColor: Theme.of(context).dividerColor),


          focusedBorder : _builtDecorationBorder(radius: 12.r,
              borderColor: Theme.of(context).dividerColor),


          errorBorder: _builtDecorationBorder(radius: 12.r,
              borderColor: AppColors.amberColor),


          focusedErrorBorder: _builtDecorationBorder(radius: 12.r,
              borderColor: AppColors.amberColor),

          hintText: hintText,
          hintStyle: hintStyle,
          labelText: labelText,
          labelStyle: labelStyle,

          prefixIcon: prefixIcons,
          suffixIcon: suffixIcons,


        ),
        onChanged: onChanged,
        controller: controller,
        validator: validator,

      ),
    );
  }

  OutlineInputBorder _builtDecorationBorder({required double radius , required Color borderColor}){
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(radius),
      borderSide: BorderSide(
          color: borderColor,
          width: 2.w
      ),
    );
  }
}

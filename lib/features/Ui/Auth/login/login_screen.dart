import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sea_trip_app/core/Utils/app_colors.dart';
import 'package:sea_trip_app/core/Utils/app_route.dart';
import 'package:sea_trip_app/core/Utils/dialoge_utils.dart';
import 'package:sea_trip_app/core/widgets/custom_elevated_bottom.dart';
import 'package:sea_trip_app/features/Ui/Auth/login/login_state/login_state.dart';
import 'package:sea_trip_app/features/Ui/Pages/home_screen/home_screen.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../google_login/google_cubit/google_login_view_model.dart';
import '../google_login/google_state/google_login_state.dart';
import 'login_cubit/login_view_model.dart';
import 'login_functions/login_function.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController(text: 'kareem@gmail.com');
  final TextEditingController passwordController = TextEditingController(text: 'Kareem1234!');

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();


  bool isHidden = true;

  bool isLoading = false;

  void login() {
    if (formKey.currentState!.validate()) {
      viewModel.login(
        email: emailController.text,
        password: passwordController.text,
      );
    }
  }

  LoginViewModel viewModel = getIt<LoginViewModel>();

  GoogleLoginViewModel googleLoginViewModel =
  getIt<GoogleLoginViewModel>();


  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return  MultiBlocListener(
      listeners: [
        BlocListener<LoginViewModel, LoginState>(
          bloc: viewModel,
          listener: (context, state) {
            if (state is LoginLoading){

              DialogUtils.showLoading(
                  context: context,
                  loadindMessage: 'Waiting....'
              );
            } else if (state is AuthErrorState) {
              DialogUtils.hideLoading(context: context);
              DialogUtils.showMessage(
                context: context,
                message: state.appExceptions.message,
                title: 'Error',
                postName: 'Ok',
              );
            } else if (state is LoginSuccess) {
              Navigator.pushReplacementNamed(
                context,
                AppRoute.homeRoute,
              );
            }
          },
        ),

        BlocListener<GoogleLoginViewModel, GoogleLoginState>(
          bloc: googleLoginViewModel,
          listener: (context, state) {
            if (state is GoogleLoginLoading) {
              DialogUtils.showLoading(
                context: context,
                loadindMessage: 'Waiting....',
              );
            }

            if (state is GoogleLoginError) {
              DialogUtils.hideLoading(context: context);

              DialogUtils.showMessage(
                context: context,
                message: state.appExceptions.message,
                title: 'Error',
                postName: 'Ok',
              );
            }

            if (state is GoogleLoginSuccess) {
              DialogUtils.hideLoading(context: context);

              Navigator.pushReplacementNamed(
                context,
                AppRoute.homeRoute,
              );
            }
          },
        ),
      ],
      child: Scaffold(
        backgroundColor: AppColors.whiteColor,

        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: SingleChildScrollView(
              child: Form(
                key: formKey,
                child: Center(
                  child: Column(
                    children: [
                      SizedBox(height: 30.h),

                      Image.asset(
                        'assets/images/sea.png',
                        width: 130.w,
                      ),

                      SizedBox(height: 10.h),

                      Text(
                        'Welcome Back!',
                        style: TextStyle(
                          fontSize: 22.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.blackColor,
                        ),
                      ),

                      SizedBox(height: 5.h),

                      Text(
                        'Login to continue your journey',
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.greyColor,
                        ),
                      ),

                      SizedBox(height: 25.h),

                      CustomTextField(
                        controller: emailController,
                        hintText: 'Email',
                        keyboardType: TextInputType.emailAddress,
                        prefixIcons: Icon(
                          Icons.email_outlined,
                          color: AppColors.greyColor,
                          size: 20.sp,
                        ),
                        validator: (value) {
                          return LoginFunctions.emailValidation(
                            email: value,
                          );
                        },
                      ),

                      SizedBox(height: 12.h),

                      CustomTextField(
                        controller: passwordController,
                        hintText: 'Password',
                        obscureText: isHidden,
                        prefixIcons: Icon(
                          Icons.lock_outline,
                          color: AppColors.greyColor,
                          size: 20.sp,
                        ),
                        suffixIcons: IconButton(
                          onPressed: () {
                            setState(() {
                              isHidden = !isHidden;
                            });
                          },
                          icon: Icon(
                            isHidden
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            color: AppColors.greyColor,
                            size: 20.sp,
                          ),
                        ),
                        validator: (value) {
                          return LoginFunctions.passwordValidation(
                            password: value,
                          );
                        },
                      ),

                      SizedBox(height: 25.h),

                      Align(
                        alignment: Alignment.centerRight,
                        child: InkWell(
                          onTap: () {
                            // Forget Password
                          },
                          child: Text(
                            'Forget Password?',
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.bold,
                              color: AppColors.blueColor,
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 25.h),

                      CustomizedElevatedButton(
                        onPressed: login,
                        child: Text(
                          'Login',
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: AppColors.whiteColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),

                      SizedBox(height: 25.h),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Don't have an account ? ",
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: AppColors.blackColor,
                              fontWeight: FontWeight.w400,
                            ),
                          ),

                          InkWell(
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                AppRoute.registerRoute,
                              );
                            },
                            child: Text(
                              'Sign Up',
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: AppColors.blueColor,
                              ),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 25.h),

                      Row(
                        children: [
                          Expanded(
                            child: Divider(
                              color: AppColors.blueColor,
                              indent: 18.w,
                              endIndent: 30.w,
                            ),
                          ),

                          Text(
                            'or',
                            style: TextStyle(
                              fontSize: 18.sp,
                              color: AppColors.blackColor,
                            ),
                          ),

                          Expanded(
                            child: Divider(
                              color: AppColors.blueColor,
                              indent: 30.w,
                              endIndent: 18.w,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 25.h),

                      CustomizedElevatedButton(
                        isLoading: false,
                        isOutlined: true,
                        backgroundColor: AppColors.whiteColor,
                        onPressed: () {
                          googleLoginViewModel.googleLogin();
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          spacing: 30.sp,
                          children: [
                            Image.asset(
                              'assets/images/google_logo.png',
                              width: 22.w,
                              height: 22.h,
                            ),

                            Text(
                              'Google Login',
                              style: TextStyle(
                                fontSize: 16.sp,
                                color: AppColors.blackColor,
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 25.h),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );

  }
}
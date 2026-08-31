import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sea_trip_app/core/Utils/app_styles.dart';
import 'package:sea_trip_app/features/Ui/Auth/register/register_cubit/register_view_model.dart';
import 'package:sea_trip_app/features/Ui/Auth/register/register_function/register_function.dart';
import 'package:sea_trip_app/features/Ui/Auth/register/register_state/register_state.dart';

import '../../../../core/Utils/app_colors.dart';
import '../../../../core/Utils/app_route.dart';
import '../../../../core/Utils/dialoge_utils.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/widgets/custom_elevated_bottom.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../login/login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {


  final TextEditingController nameController = TextEditingController(text: 'kareem');
  final TextEditingController emailController = TextEditingController(text: 'kareem@gmail.com');
  final TextEditingController passwordController = TextEditingController(text: 'Kareem1234!');
  final TextEditingController rePasswordController = TextEditingController(text: 'Kareem1234!');
  final TextEditingController phoneController = TextEditingController(text: '01067810248');

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  bool isHidden = true;

  bool isLoading = false;


  void register() async {
    if (formKey.currentState!.validate()) {
      viewModel.register(
        email: emailController.text,
        password: passwordController.text,
        name: nameController.text,
        rePassword: rePasswordController.text,
        phone: phoneController.text,
      );
    }
  }

  RegisterViewModel viewModel = getIt<RegisterViewModel>();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    rePasswordController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<RegisterViewModel , RegisterState>(
      bloc: viewModel,
      listener: (context, state) async {

        if (state is RegisterLoading){
          DialogUtils.showLoading(
            context: context,
            loadindMessage: 'Loading...',
          );
        } else if(state is AuthErrorState){

          DialogUtils.hideLoading(context: context);
          DialogUtils.showMessage(
            context: context,
            message: state.appExceptions.message,
            title: 'Error',
            postName: 'Ok',
          );

        } else if(state is RegisterSuccess){

          DialogUtils.hideLoading(context: context);
          DialogUtils.showMessage(
            context: context,
            message: 'Register Successfully',
            title: 'Success',
            postName: 'Ok',
            postAction: () {
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (context) => const LoginScreen()),
              );
            },
          );

        }


      },

      child: Scaffold(
        backgroundColor: AppColors.whiteColor,

        appBar: AppBar(
          backgroundColor: AppColors.whiteColor,
          centerTitle: true,
          title: Text('Register' , style: AppStyles.bold20,),
          elevation: 0,
          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(
              Icons.arrow_back_ios_new,
              color: AppColors.blackColor,
              size: 20.sp,
            ),
          ),
        ),

        body: SafeArea(
            child: Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: 20.w),
              child: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Center(
                    child: Column(
                      children: [

                        SizedBox(height: 30.h,),

                        Image.asset(
                          'assets/images/sea.png',
                          width: 130.w,
                        ),

                        SizedBox(height: 10.h),

                        CustomTextField(
                          controller: nameController,
                          hintText: 'Name',
                          keyboardType: TextInputType.name,
                          prefixIcons: Icon(
                            Icons.person_outline,
                            color: AppColors.greyColor,
                            size: 20.sp,
                          ),
                          validator: (value) {
                            return RegisterFunctions.nameValidation(
                              value,
                            );
                          },
                        ),


                        SizedBox(height: 12.h),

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
                            return RegisterFunctions.emailValidation(
                              email: value,
                            );
                          },
                        ),

                        SizedBox(height: 12.h),


                        CustomTextField(
                          controller: phoneController,
                          hintText: 'Phone',
                          keyboardType: TextInputType.phone,
                          prefixIcons: Icon(
                            Icons.phone,
                            color: AppColors.greyColor,
                            size: 20.sp,
                          ),
                          validator: (value) {
                            return RegisterFunctions.phoneValidation(
                              phone: value,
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
                            return RegisterFunctions.passwordValidation(
                              password: value,
                            );
                          },
                        ),

                        SizedBox(height: 12.h,),


                        CustomTextField(
                          controller: rePasswordController,
                          hintText: 'RePassword',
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
                            return RegisterFunctions.confirmPasswordValidation(
                              password: passwordController.text,
                              confirmPassword: value,
                            );
                          },
                        ),





                        SizedBox(height: 12.h,),

                        CustomizedElevatedButton(
                          onPressed: register,
                          child: Text(
                            'Create Account',
                            style: TextStyle(
                              fontSize: 16.sp,
                              color: AppColors.whiteColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),


                        SizedBox(height: 25.h,),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Already Have An Account ? ",
                              style: TextStyle(
                                  fontSize: 14.sp,
                                  color: AppColors.blackColor,
                                  fontWeight: FontWeight.w400
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                Navigator.pushNamed(
                                  context,
                                  AppRoute.loginRoute,
                                );
                              },
                              child: Text(
                                'Login',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: AppColors.blueColor,
                                ),
                              ),
                            ),
                          ],
                        ),




                      ],
                    ),
                  ),
                ),
              ),
            )
        ),
      ),

    );
  }
}

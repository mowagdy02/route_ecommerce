import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:route_ecommerce/core/di/di.dart';
import 'package:route_ecommerce/core/utils/dialog_utils.dart';
import 'package:route_ecommerce/features/ui/auth/auth_states.dart';
import 'package:route_ecommerce/features/ui/auth/login/cubit/login_view_model.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_styles.dart';
import '../../../../core/utils/app_routes.dart';
import '../../widgets/custom_text_field.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  LoginViewModel viewModel = getIt<LoginViewModel>();
  var formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginViewModel , AuthStates>(
      bloc: viewModel,
      listener: (BuildContext context, AuthStates state) {
        if(state is AuthLoadingState){

          DialogUtils.showLoading(context: context, message: "Loading...") ;

        }else if(state is AuthErrorState){
          DialogUtils.hideLoading(context: context);
          DialogUtils.showMessage(context: context, message: state.errorMessage.message
          ,posActionText: "OK",title: "Error"
          ) ;
        }
        else if(state is AuthSuccessState){
          DialogUtils.hideLoading(context: context);
          DialogUtils.showMessage(context: context, message: "Login Successfully"
          ,posActionText: "OK",title: "Success"
          ) ;
        }

        },
      child: Scaffold(
        backgroundColor: Colors.black,

        body: SafeArea(
          child: Container(
            width: double.infinity,
            height: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 24.w,vertical: 60.h),
      
            decoration: BoxDecoration(
              color: AppColors.primaryColor,
              borderRadius: BorderRadius.zero,
            ),
      
            child: SingleChildScrollView(
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                     Image.asset(
                        "assets/images/route_logo.png",
                        height: 80.h,
                      ),
                      
                      SizedBox(height: 20.h),
                      
                      /// Title
                      Text(
                        "Welcome Back To Route",
                        style: AppStyles.semi20White,
                      ),
                      
                      SizedBox(height: 4.h),
                      
                      Text(
                        "Please sign in with your mail",
                        style: AppStyles.light14White,
                      ),
                      
                      SizedBox(height: 20.h),
                      
                      /// Username
                      AppTextField(
                        label: "User email",
                        hint: "enter your email",
                        controller: emailController,
                      ),
                      
                      SizedBox(height: 16.h),
                      
                      /// Password
                      AppTextField(
                        label: "Password",
                        hint: "enter your password",
                        controller: passwordController,
                        obscureText: true,
                        suffixIcon: const Icon(Icons.visibility_off),
                      ),
                      
                      SizedBox(height: 8.h),
                      
                      Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          "Forgot password",
                          style: AppStyles.light14White,
                        ),
                      ),
                      
                      SizedBox(height: 20.h),
                      
                      /// Login Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            if(formKey.currentState!.validate()){
                              viewModel.login(email: emailController.text, password: passwordController.text);
                            }
                          },
                      
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey.shade200,
                            padding: EdgeInsets.symmetric(vertical: 16.h),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                          ),
                      
                          child: Text(
                            "Login",
                            style: AppStyles.medium16Primary,
                          ),
                        ),
                      ),
                      
                      SizedBox(height: 12.h),
                      
                      /// Create Account
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                      
                          Text(
                            "Don't have an account? ",
                            style: AppStyles.light14White,
                          ),
                      
                          TextButton(
                            onPressed: () {
                              Navigator.pushNamed(
                                context,
                                AppRoutes.registerRoute,
                              );
                            },
                            child: Text(
                              "Create Account",
                              style: AppStyles.medium16White,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
              ),
              ),
            ),
          ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:route_ecommerce/core/di/di.dart';
import 'package:route_ecommerce/features/ui/auth/register/cubit/register_view_model.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_routes.dart';
import '../../../../core/utils/app_styles.dart';
import '../../../../core/utils/dialog_utils.dart';
import '../../widgets/custom_text_field.dart';
import '../auth_states.dart';
import '../login/cubit/login_view_model.dart';

class RegisterScreen extends StatefulWidget {
  RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final nameController = TextEditingController();

  final phoneController = TextEditingController();

  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  final rePasswordController = TextEditingController();

  var formkey = GlobalKey<FormState>();

RegisterViewModel viewModel = getIt<RegisterViewModel>();

void register(){
  if(formkey.currentState!.validate()){
    viewModel.register(email: emailController.text,
        password: passwordController.text,
        rePassword: rePasswordController.text,
        phone: phoneController.text,
        name: nameController.text
    );
  }
}

  @override
  Widget build(BuildContext context) {
    return
      BlocListener<RegisterViewModel , AuthStates>(
        bloc: viewModel,
        listener: (BuildContext context, AuthStates state) {
          if(state is AuthLoadingState){

            DialogUtils.showLoading(context: context, message: "Waiting...") ;

          }else if(state is AuthErrorState){
            DialogUtils.hideLoading(context: context);
            DialogUtils.showMessage(context: context, message: state.errorMessage.message
                ,posActionText: "OK",title: "Error"
            ) ;
          }
          else if(state is AuthSuccessState){
            DialogUtils.hideLoading(context: context);
            DialogUtils.showMessage(context: context, message: "Register Successfully"
                ,posActionText: "OK",title: "Success"
            ) ;
          }

        },
        child:

        Scaffold(
      backgroundColor: Colors.black,

      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 20.w,vertical: 60.h),

          color: AppColors.primaryColor,

          child: SingleChildScrollView(
            child: Form(
              key: formkey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [

                    /// Logo
                    Center(
                      child: Image.asset(
                        "assets/images/route_logo.png",
                        height: 80.h,
                      ),
                    ),

                    SizedBox(height: 24.h),

                    /// Full Name
                    AppTextField(
                      label: "Full Name",
                      hint: "enter your full name",
                      controller: nameController,
                    ),

                    SizedBox(height: 16.h),

                    /// Mobile Number
                    AppTextField(
                      label: "Mobile Number",
                      hint: "enter your mobile no.",
                      controller: phoneController,
                    ),

                    SizedBox(height: 16.h),

                    /// Email
                    AppTextField(
                      label: "E-mail address",
                      hint: "enter your email address",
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

                    SizedBox(height: 28.h),
                  AppTextField(
                    label: "rePassword",
                    hint: "confirm your password",
                    controller: rePasswordController,
                    obscureText: true,
                    suffixIcon: const Icon(Icons.visibility_off),
                  ),

                  SizedBox(height: 28.h),

                    /// Sign Up Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          register();
                        },

                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey.shade200,
                          padding: EdgeInsets.symmetric(vertical: 16.h),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                        ),

                        child: Text(
                          "Sign Up",
                          style: AppStyles.medium16Primary,
                        ),
                      ),
                    ),
                  ],
                ),
            ),
            ),
          ),
        ),
      ));
  }
}
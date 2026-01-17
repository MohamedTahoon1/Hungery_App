import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungery/core/helpers/spacer.dart';
import 'package:hungery/core/network/api_error.dart';
import 'package:hungery/core/root/root.dart';
import 'package:hungery/core/theme/app_color.dart';
import 'package:hungery/core/widgets/text_form_field.dart';
import 'package:hungery/features/auth/data/user_repo.dart';
import 'package:hungery/features/auth/widgets/login_btn.dart';

class SignUpScreen extends StatefulWidget {
  SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  UserRepo userRepo = UserRepo();

  Future<void> signUp() async {
    try {
      final user_signUp = await userRepo.signUp(
        nameController.text.trim(),
        emailController.text.trim(),
        passwordController.text.trim(),
      );
      if (user_signUp != null) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => Root()),
        );
      }
    } catch (e) {
      String errorMsg = "something went wrong";
      if (e is ApiError) {
        errorMsg = e.message;
      }
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(errorMsg),
            backgroundColor: Colors.redAccent.shade400,
            behavior: SnackBarBehavior.floating,
            elevation: 10,
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: AppColor.primary,
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  verticalSpace(180.h),
                  Image.asset('assets/images/Hungry_.png'),
                  verticalSpace(20.h),
                  Text(
                    'Create Account',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  verticalSpace(120.h),
                  CoustemTextForm(
                    text: 'Name',
                    isPassword: false,
                    textEditingController: nameController,
                  ),
                  verticalSpace(30.h),
                  CoustemTextForm(
                    text: 'Email',
                    isPassword: false,
                    textEditingController: emailController,
                  ),
                  verticalSpace(30.h),
                  CoustemTextForm(
                    text: 'Password',
                    isPassword: true,
                    textEditingController: passwordController,
                  ),
                  verticalSpace(30.h),
                  CoustemTextForm(
                    text: 'Confirm Password',
                    isPassword: true,
                    textEditingController: confirmPasswordController,
                  ),
                  verticalSpace(60.h),
                  LoginButtom(
                    onTap: () {
                      if (_formKey.currentState!.validate()) {
                        print('Login successful');
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

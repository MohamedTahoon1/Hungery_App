import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hungery/core/helpers/extension.dart';
import 'package:hungery/core/helpers/spacer.dart';
import 'package:hungery/core/network/api_error.dart';
import 'package:hungery/core/root/root.dart';
import 'package:hungery/core/theme/app_color.dart';
import 'package:hungery/core/widgets/text_form_field.dart';
import 'package:hungery/features/auth/data/user_repo.dart';
import 'package:hungery/features/auth/ui/sign_up_screen.dart';
import 'package:hungery/features/auth/widgets/login_btn.dart';

class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool isLoading = false;

  UserRepo userRepo = UserRepo();

  Future<void> login() async {
    setState(() => isLoading = true);
    if (_formKey.currentState!.validate()) {
      try {
        final user = await userRepo.login(
          emailController.text.trim(),
          passwordController.text.trim(),
        );
        if (user != null) {
          Navigator.push(context, MaterialPageRoute(builder: (c) => Root()));
        }
        setState(() => isLoading = false);
      } catch (e) {
        setState(() => isLoading = false);
        String errorMsg = "unhandler error in login";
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
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: GestureDetector(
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
                    SvgPicture.asset(
                      "assets/svg/Hungry_.svg",
                      width: 300,
                      color: Colors.green,
                    ),
                    verticalSpace(20.h),
                    Text(
                      'Welcome Back',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    verticalSpace(120.h),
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
                    isLoading
                        ? CircularProgressIndicator(color: AppColor.background)
                        : LoginButtom(onTap: login),
                    verticalSpace(20.h),
                    LoginButtom(
                      onTap: () => context.pushAndRemoveUntilNavigation(
                        screenToNavigate: SignUpScreen(),
                      ),
                      text: "SignUp",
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

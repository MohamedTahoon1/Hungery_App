import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hungery/core/helpers/extension.dart';
import 'package:hungery/core/theme/app_color.dart';
import 'package:hungery/features/auth/ui/login_screen.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _textFade;
  late Animation<Offset> _burgerSlide;

  @override
  void initState() {
    super.initState();
   _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    
    _burgerSlide = Tween<Offset>(
      begin: Offset(0, 1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutBack,
    ));
    _textFade = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Interval(0.2, 1.0 ,curve: Curves.easeIn),
    ));
    _controller.forward();
    Timer(Duration(seconds: 3), () {
      context.pushAndRemoveUntilNavigation(screenToNavigate: LoginScreen());
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.primary,
      body: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: 250.h,
            child: FadeTransition(
              opacity: _textFade,
              child: SvgPicture.asset(
                'assets/svg/Hungry_.svg',
                width: 200.w,
              ),
            ),
          ),
          Positioned(
            bottom: 0.h,
            child: SlideTransition(
              position: _burgerSlide,
              child: Image.asset(
                'assets/images/humburgar.png',
                width: 435.w,
                height: 400.h,
                
                
              ),
            ),
          )

        ],
      )
    );
  }
}

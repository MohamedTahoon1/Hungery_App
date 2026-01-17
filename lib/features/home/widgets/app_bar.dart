import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungery/core/helpers/spacer.dart';
import 'package:hungery/core/theme/app_text_style.dart';
import 'package:hungery/features/home/widgets/logo.dart';

class CustomeAppBar extends StatelessWidget {
  const CustomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Logo(),
              verticalSpace(10.h),
              const Text('Hello, Memmo!', style: AppTextStyles.caption),
            ],
          ),
          Spacer(),
          CircleAvatar(backgroundImage: AssetImage('assets/images/Avatar.png')),
        ],
      ),
    );
  }
}

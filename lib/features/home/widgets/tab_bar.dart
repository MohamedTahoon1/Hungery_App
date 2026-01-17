// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hungery/core/theme/app_color.dart';

class CustomeTabBar extends StatelessWidget {
  const CustomeTabBar({
    Key? key,
    required this.category,
    required this.backgroundColor,
  }) : super(key: key);

  final String category;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(category, style: TextStyle(color: AppColor.background)),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
      backgroundColor: backgroundColor,
    );
  }
}


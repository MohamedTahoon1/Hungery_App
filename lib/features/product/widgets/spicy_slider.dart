// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hungery/core/helpers/spacer.dart';
import 'package:hungery/core/widgets/custome_text.dart';

class Spicy_Slider extends StatefulWidget {
  final double value;
  final ValueChanged<double> onchange;
  const Spicy_Slider({Key? key, required this.value, required this.onchange})
    : super(key: key);

  @override
  State<Spicy_Slider> createState() => _Spicy_SliderState();
}

class _Spicy_SliderState extends State<Spicy_Slider> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Image.asset('assets/images/sand.png', width: 120.w, height: 250.h),
        Column(
          children: [
            CustomText(
              text:
                  'Customize Your Burger\n to Your Tastes. Ultimate Experience',
              size: 13,
              weight: FontWeight.w600,
            ),
            verticalSpace(20),
            Slider(value: widget.value, max: 1, onChanged: widget.onchange),
            verticalSpace(10),
            Row(
              children: [
                CustomText(text: "🧊"),
                horizontalSpace(97.w),
                CustomText(text: "🌶️"),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

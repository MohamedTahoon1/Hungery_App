import 'package:flutter/material.dart';
import 'package:hungery/core/helpers/spacer.dart';
import 'package:hungery/core/theme/app_color.dart';
import 'package:hungery/core/widgets/custome_text.dart';


class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.text,
    this.onTap,
    this.width,
    this.color,
    this.height,
    this.radius,
    this.textColor,
    this.widget,
    this.gap,
  });

  final String text;
  final Function()? onTap;
  final double? width;
  final double? height;
  final Color? color;
  final double? radius;
  final Color? textColor;
  final Widget? widget;
  final double? gap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height ?? 50,
        padding: EdgeInsets.symmetric(horizontal: 20,vertical: 10),
        decoration: BoxDecoration(
          color: color ?? AppColor.primary,
          borderRadius: BorderRadius.circular(radius ?? 10),
        ),
        child: Row(
          mainAxisAlignment:  MainAxisAlignment.center,
          children: [
            CustomText(text: text, color: textColor ?? Colors.white, size: 14, weight: FontWeight.w500),
            verticalSpace(gap ?? 0),
            widget ?? SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}
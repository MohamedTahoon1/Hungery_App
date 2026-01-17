import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungery/core/helpers/spacer.dart';
import 'package:hungery/core/theme/app_color.dart';
import 'package:hungery/core/widgets/custome_btm.dart';
import 'package:hungery/core/widgets/custome_text.dart';
import 'package:hungery/core/widgets/custome_total_btm.dart';

class Dialog_Screen extends StatefulWidget {
  const Dialog_Screen({super.key});

  @override
  State<Dialog_Screen> createState() => _Dialog_ScreenState();
}

class _Dialog_ScreenState extends State<Dialog_Screen> {
  @override
  Widget build(BuildContext context) {
    return CustomTotalBtm(
      price: "\$25.00",
      buttonText: "Pay Now",
      height: 130.h,
      width: double.infinity,
      onPressed: () {
        // Handle checkout action
        showDialog(
          context: context,
          builder: (context) => Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 34.0,
                vertical: 40.0,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.check_circle, color: AppColor.primary, size: 80),
                  verticalSpace(20),
                  const CustomText(
                    text: "Success !",
                    size: 25,
                    weight: FontWeight.bold,
                    color: AppColor.success,
                  ),
                  verticalSpace(20.h),
                  const CustomText(
                    text: "Your payment was successfuly ",
                    size: 16,
                    weight: FontWeight.w700,
                  ),
                  verticalSpace(20),
                  CustomButton(
                    text: "Go Back",
                    onTap: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

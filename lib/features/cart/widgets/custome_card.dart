// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hungery/core/helpers/spacer.dart';
import 'package:hungery/core/theme/app_color.dart';
import 'package:hungery/core/widgets/custome_btm.dart';
import 'package:hungery/core/widgets/custome_text.dart';

class CustomeCard_Cart extends StatefulWidget {
  final GestureTapCallback? onremove;
  final GestureTapCallback? onAdd;
  final int? count;
  const CustomeCard_Cart({Key? key, this.onremove, this.onAdd, this.count})
    : super(key: key);

  @override
  State<CustomeCard_Cart> createState() => _CustomeCard_CartState();
}

class _CustomeCard_CartState extends State<CustomeCard_Cart> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 20.0),
      child: Column(
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20.0,
                vertical: 20.0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      Image.asset("assets/images/humburgar.png", width: 100.w),
                      CustomText(text: "Hamburger", weight: FontWeight.bold),
                      CustomText(
                        text: "Veggie Burger",
                        weight: FontWeight.w400,
                        color: AppColor.textSecondary,
                      ),
                    ],
                  ),

                  Column(
                    children: [
                      Row(
                        children: [
                          GestureDetector(
                            onTap: widget.onremove,
                            child: CircleAvatar(
                              radius: 15.r,
                              backgroundColor: AppColor.primary,
                              child: Icon(
                                Icons.remove,
                                color: AppColor.background,
                                size: 20.sp,
                              ),
                            ),
                          ),
                          horizontalSpace(10.w),
                          CustomText(
                            text: "${widget.count}",
                            weight: FontWeight.bold,
                            size: 18.sp,
                          ),
                          horizontalSpace(10.w),
                          GestureDetector(
                            onTap: widget.onAdd,
                            child: CircleAvatar(
                              radius: 15.r,
                              backgroundColor: AppColor.primary,
                              child: Icon(
                                Icons.add,
                                color: AppColor.background,
                                size: 20.sp,
                              ),
                            ),
                          ),
                        ],
                      ),
                      verticalSpace(40.h),
                      CustomButton(
                        text: "Remove",
                        width: 100.w,
                        height: 50.h,
                        radius: 13.r,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

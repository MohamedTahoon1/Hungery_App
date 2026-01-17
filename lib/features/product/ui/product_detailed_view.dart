import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungery/core/helpers/spacer.dart';
import 'package:hungery/core/widgets/custome_btm.dart';
import 'package:hungery/core/widgets/custome_text.dart';
import 'package:hungery/features/product/widgets/list_of_foods.dart';
import 'package:hungery/features/product/widgets/spicy_slider.dart';

class ProductDetailedView extends StatefulWidget {
  const ProductDetailedView({super.key});

  @override
  State<ProductDetailedView> createState() => _ProductDetailedViewState();
}

class _ProductDetailedViewState extends State<ProductDetailedView> {
  double value = 0.4;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Spicy_Slider(
                value: value,
                onchange: (v) => setState(() => value = v),
              ),
              verticalSpace(120.h),
              CustomText(text: "Toppings"),
              verticalSpace(90.h),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                clipBehavior: Clip.none,
                child: ListOfFoods(),
              ),
              verticalSpace(70.h),
              CustomText(text: "Side options"),
              verticalSpace(95.h),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                clipBehavior: Clip.none,
                child: ListOfFoods(),
              ),
              verticalSpace(100.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      CustomText(
                        text: "Total",
                        size: 20,
                        weight: FontWeight.w700,
                      ),
                      verticalSpace(20.h),
                      CustomText(
                        text: "\$18.19",
                        size: 30,
                        weight: FontWeight.w700,
                      ),
                      verticalSpace(100.h),
                    ],
                  ),
                  CustomButton(text: "Add To Cart"),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

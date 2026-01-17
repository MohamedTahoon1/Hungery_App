import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungery/core/helpers/spacer.dart';
import 'package:hungery/core/theme/app_color.dart';
import 'package:hungery/core/widgets/custome_text.dart';
import 'package:hungery/features/checkout/widgets/dialog.dart';
import 'package:hungery/features/checkout/widgets/payment_method_card.dart';

class CheckOutScreen extends StatefulWidget {
  CheckOutScreen({super.key});

  @override
  State<CheckOutScreen> createState() => _CheckOutScreenState();
}

class _CheckOutScreenState extends State<CheckOutScreen> {
  String _selectedPayment = "visa";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              verticalSpace(20),
              const CustomText(
                text: 'Order Summary',
                size: 25,
                weight: FontWeight.bold,
              ),
              verticalSpace(20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(text: "Order", color: Colors.grey.shade400),
                      verticalSpace(10),
                      CustomText(text: "Taxes", color: Colors.grey.shade400),
                      verticalSpace(10),
                      CustomText(
                        text: "Delivery Fees",
                        color: Colors.grey.shade400,
                      ),
                      verticalSpace(30),
                      const CustomText(
                        text: "Total:",
                        size: 18,
                        weight: FontWeight.bold,
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      CustomText(text: "\$20.00", color: Colors.grey.shade400),
                      verticalSpace(10),
                      CustomText(text: "\$2.50", color: Colors.grey.shade400),
                      verticalSpace(10),
                      CustomText(text: "\$2.50", color: Colors.grey.shade400),
                      verticalSpace(30),
                      const CustomText(
                        text: "\$25.00",
                        size: 18,
                        weight: FontWeight.bold,
                      ),
                    ],
                  ),
                ],
              ),
              verticalSpace(40.h),
              const CustomText(
                text: "Payment methods",
                size: 20,
                weight: FontWeight.bold,
              ),
              verticalSpace(20),

              /// Visa Option
              PaymentMethodCard(
                isSelected: _selectedPayment == "visa",
                child: RadioListTile<String>(
                  value: "visa",
                  groupValue: _selectedPayment,
                  onChanged: (value) {
                    setState(() {
                      _selectedPayment = value!;
                    });
                  },
                  activeColor: AppColor.background,
                  title: Text("Debit card"),
                  subtitle: const Text(
                    "**** **** **** 1234",
                    style: TextStyle(fontSize: 10),
                  ),
                  secondary: Image.asset(
                    "assets/images/visa.png",
                    width: 50,
                    height: 50,
                  ),
                ),
              ),

              verticalSpace(10),

              /// Cash on Delivery Option
              PaymentMethodCard(
                isSelected: _selectedPayment == "cash",
                child: RadioListTile<String>(
                  value: "cash",
                  groupValue: _selectedPayment,
                  onChanged: (value) {
                    setState(() {
                      _selectedPayment = value!;
                    });
                  },
                  activeColor: AppColor.background,
                  title: Text("Cash on Delivery"),
                  secondary: CircleAvatar(
                    backgroundColor: AppColor.primary,
                    child: const Icon(
                      CupertinoIcons.money_dollar,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                ),
              ),
              verticalSpace(30.h),
              Row(
                children: [
                  Checkbox(
                    value: true,
                    onChanged: (_) {
                      // Handle checkbox state change
                    },
                    activeColor: AppColor.error,
                  ),
                  CustomText(
                    text: "Save card details for future payments",
                    weight: FontWeight.normal,
                    color: AppColor.textSecondary,
                  ),
                ],
              ),
              verticalSpace(20.h),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Dialog_Screen(),
    );
  }
}

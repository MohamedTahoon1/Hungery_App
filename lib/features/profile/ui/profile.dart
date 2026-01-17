import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungery/core/helpers/spacer.dart';
import 'package:hungery/core/theme/app_color.dart';
import 'package:hungery/features/profile/widgets/custom_text_field.dart';
import 'package:hungery/features/profile/widgets/visa_widget.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: AppColor.primary,
        body: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              verticalSpace(150.h),
              CircleAvatar(
                radius: 50,
                backgroundColor: Colors.white,
                child: Icon(Icons.person, size: 50, color: AppColor.primary),
              ),
              verticalSpace(20.h),
              CustomTextField(label: 'Name'),
              CustomTextField(
                label: 'Email',
                keyboardType: TextInputType.emailAddress,
              ),
              CustomTextField(
                label: "Delivery address",
                keyboardType: TextInputType.streetAddress,
              ),
              CustomTextField(label: 'Password', obscureText: true),
              verticalSpace(30.h),
              Divider(indent: 30, endIndent: 30),
              verticalSpace(10.h),
              VisaCustomWidget(
                imagePath: "assets/images/visa.png",
                title: "Debit Card",
                subtitle: "3566 **** **** 0505",
                value: "Visa",
                groupValue: "Visa",
                onChanged: (value) {
                  setState(() {
                    value = value!;
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

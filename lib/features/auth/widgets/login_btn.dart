// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginButtom extends StatefulWidget {
  final VoidCallback onTap;
  final String? text;
  LoginButtom({Key? key, required this.onTap, this.text}) : super(key: key);

  @override
  State<LoginButtom> createState() => _LoginButtomState();
}

class _LoginButtomState extends State<LoginButtom> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: widget.onTap,
      child: Container(
        height: 50,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30.r),
        ),
        child: Center(
          child: Text(
            widget.text ?? 'Login',
            style: TextStyle(
              color: Color(0xFF08431D),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}

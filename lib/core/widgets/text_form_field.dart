// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:flutter/material.dart';

class CoustemTextForm extends StatefulWidget {
  final String text;
  final bool? isPassword;
  final TextEditingController? textEditingController;

  CoustemTextForm({
    Key? key,
    required this.text,
     this.isPassword,
     this.textEditingController,
  }) : super(key: key);

  @override
  State<CoustemTextForm> createState() => _CoustemTextFormState();
}

class _CoustemTextFormState extends State<CoustemTextForm> {
  late bool _isObscured;

  @override
  void initState() {
    _isObscured = widget.isPassword!;
    super.initState();
  }

  togglePasswordVisibility() {
    setState(() {
      _isObscured = !_isObscured;
    });
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: _isObscured,
      controller: widget.textEditingController,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter ${widget.text}';
        }
        return null;
      },
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(vertical: 5, horizontal: 16),

        suffix: widget.isPassword!
            ? IconButton(
                onPressed: togglePasswordVisibility,
                icon: Icon(
                  _isObscured ? Icons.visibility : Icons.visibility_off,
                  color: Colors.black,
                ),
              )
            : null,
        fillColor: Colors.white,
        filled: true,
        border: OutlineInputBorder(),
        labelText: widget.text,

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(20)),
          borderSide: BorderSide(color: Colors.white, width: 1.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(20)),
          borderSide: BorderSide(color: Colors.white, width: 1.0),
        ),
        labelStyle: TextStyle(color: Colors.black),
      ),
    );
  }
}

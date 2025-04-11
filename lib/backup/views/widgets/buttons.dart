// ignore_for_file: sort_child_properties_last

import 'package:flutter/material.dart';

class AppButton extends StatelessWidget {
  final Color buttonColor;
  final String buttonText;
  final double buttonHieght;
  final double buttonWidth;
  final Function onpressed;
  final double radius;
  final Color textcolor;
  const AppButton({
    super.key,
    required this.buttonColor,
    required this.buttonText,
    required this.buttonHieght,
    required this.buttonWidth,
    required this.onpressed,
    required this.radius,
    required this.textcolor,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        onpressed();
      },
      child: Text(
        buttonText,
        style: TextStyle(
            color: textcolor,
            fontWeight: FontWeight.bold,
            fontSize: 20),
      ),
      style: ElevatedButton.styleFrom(
          backgroundColor: buttonColor,
          fixedSize: Size(buttonWidth, buttonHieght),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(radius))),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';

class CustomTextButton extends StatelessWidget {
  final VoidCallback onTap;
  final Color fontColor;
  final String title;

  const CustomTextButton(
      {super.key,
      required this.onTap,
      required this.fontColor,
      required this.title});

  @override
  Widget build(BuildContext context) {
    return TextButton(
        onPressed: onTap,
        child: Text(
          title,
          style: TextStyle(color: fontColor,fontSize: ResponsiveUtil.textSize(context, 14),fontFamily: StringConstant.poppins),
        ));
  }
}

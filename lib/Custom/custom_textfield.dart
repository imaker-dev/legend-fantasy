import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/string_constant.dart';

class CustomerTextField extends StatelessWidget {
  final String hintText;
  final bool? secureText;
  final bool? suffixIconVisible;
  final double? height;
  final double? width;
  final ValueChanged<String?>? onChanged;
  final ValueChanged<bool?>? suffixChange;
  final TextEditingController controller;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Widget? suffixIcon;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputType? keyboardType;
  final int? maxLength;
  final int? maxLines;
  final Color? borderColor;
  final Color? borderColorBg;
  final Color? backgroundColor;

  const CustomerTextField(
      { super.key,
      required this.hintText,
      this.secureText,
      this.suffixIconVisible,
      this.width,
      this.height,
      this.onChanged,
      required this.controller,
      this.padding,
      this.margin,
      this.suffixChange,
      this.inputFormatters,
      this.keyboardType,
      this.maxLength,
      this.suffixIcon,
      this.maxLines,this.borderColor,this.borderColorBg,this.backgroundColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      margin: margin,
      height: height,
      width: width,
      child: TextFormField(
        inputFormatters: inputFormatters,
        controller: controller,
        keyboardType: keyboardType, 
        maxLength: maxLength,
        maxLines:maxLines??1 ,
        obscureText: secureText ?? false,
        decoration: InputDecoration(
            counterText: "",
            enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
                borderSide:  BorderSide(
                  color:borderColor?? textFieldBorderColor,
                )),
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
                borderSide:  BorderSide(
                  color:borderColor?? textFieldBorderColor,
                )),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: BorderSide(
                color:borderColorBg?? splashBgColor,
              ),
            ),
            suffixIcon: suffixIcon,
            hintText: hintText,
            hintStyle: const TextStyle(
                color: hintTextColor,
                fontSize: 14,
                fontFamily: StringConstant.poppins),
            filled: true,
            fillColor: backgroundColor??fillColor),
        onChanged:onChanged,
      ),
    );
  }
}

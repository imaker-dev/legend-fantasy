import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';

class CustomButton extends StatelessWidget {
  final String title;
  final Widget? titleWidget;
  final VoidCallback? onPress;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Color bgColor;
  final double? height;
  final double? width;
  final double borderRadius;
  final Color? borderColor;
  final double? borderWith;
  final TextStyle textStyle;

  const CustomButton({
    super.key,
    required this.title,
    required this.onPress,
    this.padding,
    this.margin,
    required this.bgColor,
    this.height,
    this.width,
    required this.borderRadius,
    this.borderColor,
    this.borderWith,
    this.titleWidget,
    required this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      overlayColor: WidgetStateProperty.all(transparent),
      onTap: onPress,
      child: Container(
        height: height,
        width: width,
        margin: margin,
        padding: padding,
        decoration: BoxDecoration(
            border: Border.all(
                color: borderColor ?? transparent,
                width: borderWith ?? 0),
            color: bgColor,
            borderRadius: BorderRadius.circular(borderRadius)),
        child: Center(
          child: titleWidget ?? Text(
            title,
            style: textStyle ,textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}

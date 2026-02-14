import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';

class CustomContestFilterCard extends StatelessWidget {
  final String title;
  final TextStyle? titleTextStyle;
  final double? cardBorderRadius;
  final Color? cardBgColor;

  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? selectFontColor;
  final Color? unSelectFontColor;
  final EdgeInsetsGeometry? margin;
  final Widget itemWidget;
  final double? cardWidth;

  const CustomContestFilterCard(
      {super.key,
      required this.title,
      this.cardBorderRadius,

      this.fontSize,
      this.fontWeight,
      this.selectFontColor,
      this.unSelectFontColor,
      this.margin,
      required this.itemWidget,
      this.cardBgColor,
      this.titleTextStyle,
      this.cardWidth});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: cardWidth ?? MediaQuery.of(context).size.width,
      margin: margin,
      padding: const EdgeInsets.only(top: 16, right: 16, left: 16, bottom: 16),
      decoration: BoxDecoration(
          color: cardBgColor ?? white,
          borderRadius: BorderRadius.circular(cardBorderRadius ?? 10)),
      child: Column(
        children: [
          Align(
            alignment: Alignment.centerLeft,
              child: Text(
            title,
            style: titleTextStyle ??
                 TextStyle(
                    color: blackBg, fontSize: fontSize, fontWeight: fontWeight),
          )),
          itemWidget
        ],
      ),
    );
  }
}

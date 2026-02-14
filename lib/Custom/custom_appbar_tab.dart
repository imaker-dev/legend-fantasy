import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/height_box.dart';

class CustomAppBarTab extends StatelessWidget {
  final TabController tabController;
  final int index;
  final Icon icon;
  final String svg;
  final String? title;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? height;
  final double? width;
  final Color selectBackgroundColor;
  final Color? unSelectBackgroundColor;

  const CustomAppBarTab(
      {super.key,
      required this.tabController,
      required this.index,
      required this.icon,
      required this.svg,
      this.title,
      this.padding,
      this.margin,
      this.height,
      this.width,
      required this.selectBackgroundColor,
      this.unSelectBackgroundColor});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          margin: margin,
          padding: padding,
          alignment: Alignment.center,
          decoration: BoxDecoration(
              color: index == tabController.index
                  ? selectBackgroundColor
                  : unSelectBackgroundColor ?? Colors.transparent,
              shape: BoxShape.circle),
          child: SvgPicture.network(svg,height: 20,width: 20,),
        ),
        MarqueeWidget(child: Text(title ?? "",style: TextThemeFile.text12Kunnari(context),)),
        sb(4)
      ],
    );
  }
}

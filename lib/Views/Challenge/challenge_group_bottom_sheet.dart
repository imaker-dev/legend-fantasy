import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/height_box.dart';

class ChallengeGroupBottomSheet extends StatelessWidget {
  final String title;
  final String subTitle;
  final Widget cancelWidget;
  final Widget sucessWidget;
  const ChallengeGroupBottomSheet({super.key, required this.title, required this.subTitle, required this.cancelWidget, required this.sucessWidget});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 16,right: 16,top: 12,bottom: 12),
      decoration: const BoxDecoration(
        color: white,
        borderRadius: BorderRadius.only(topLeft: Radius.circular(12),topRight: Radius.circular(12))
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(title,textAlign: TextAlign.center,style: TextThemeFile.black16BoldPoppins(context),),
          sb(20),
          Text(subTitle,textAlign: TextAlign.center,style: TextThemeFile.black14RegularPoppins(context),),
          sb(20),
          sucessWidget,
          cancelWidget,
        ],
      ),
    );
  }
}

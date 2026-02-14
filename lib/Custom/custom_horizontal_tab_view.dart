import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/height_box.dart';
 //will use in future
class CustomHorizontalTabView extends StatelessWidget {
  final List<Tab> tabs;
  final Color indicatorColor;
  final Color labelColor;
  final Color unselectedLabelColor;
  final double indicatorWeight;
  final TabController controller;
  final Color bgColor;
  final TabAlignment? tabAlignment;
  final bool? isScrollable;

  const CustomHorizontalTabView({super.key, required this.tabs, required this.indicatorColor, required this.labelColor, required this.unselectedLabelColor, required this.indicatorWeight, required this.controller, required this.bgColor, this.tabAlignment, this.isScrollable});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: deviceWidth(context),
      height: deviceHeight(context) * .05,
      decoration:  BoxDecoration(
        color: bgColor
      ),
      child: TabBar(
        controller: controller,
        padding:const EdgeInsets.only(left: 0),
        isScrollable: isScrollable ?? true,
        tabAlignment:tabAlignment ?? TabAlignment.start,
        indicatorColor: indicatorColor,
        indicatorWeight: indicatorWeight,
        labelColor: labelColor,
        unselectedLabelColor: unselectedLabelColor,
        labelStyle:TextThemeFile.tabBarStyle(context),
        tabs: tabs,
        dividerHeight: 1,
        dividerColor: arrowBackground,
      ),
    );
  }
}

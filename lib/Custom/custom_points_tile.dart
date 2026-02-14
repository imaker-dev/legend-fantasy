import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';

class CustomPointsTile extends StatelessWidget {
  final String title;
  final String points;
  final String actual;
  final TextStyle? titleStyle;
  final TextStyle? pointsStyle;
  final TextStyle? actualStyle;

  const CustomPointsTile(
      {super.key,
      required this.title,
      required this.points,
      required this.actual,
       this.titleStyle,
       this.pointsStyle,
       this.actualStyle});

  @override
  Widget build(BuildContext context) {
    return  Container(
      padding:const EdgeInsets.fromLTRB(14, 11, 14, 11),
      decoration:const BoxDecoration(
          border: Border(
            bottom: BorderSide(color: playerDivider,width: 1.5),
          )
      ),
      child: Row(
        children: [
          Expanded(child: Text(title,style:titleStyle?? TextThemeFile.lightActiveText05semiBold12Poppins(context),)),
          Expanded(child: Text(points,textAlign: TextAlign.center,style:pointsStyle?? TextThemeFile.lightActiveText05semiBold12Poppins(context),)),
          Expanded(child: Text(actual,textAlign: TextAlign.right,style:actualStyle?? TextThemeFile.lightActiveText05semiBold12Poppins(context),))
        ],
      ),
    );
  }
}

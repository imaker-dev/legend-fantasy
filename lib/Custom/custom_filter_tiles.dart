import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';

import '../Constant/text_theme_file.dart';

class CustomFilterTiles extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final bool isFilter;
  final bool firstTap;
  const CustomFilterTiles({super.key, required this.title, required this.onTap, required this.isFilter, required this.firstTap, });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 8, right: 8),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          InkWell(
            onTap: onTap,
            child: Text(
              title,
              style :firstTap? TextThemeFile.black12Poppins(context):TextThemeFile.activeText12Poppins(context),
            ),
          ),
          firstTap?Icon(isFilter?
              Icons.arrow_upward:Icons.arrow_downward,
            color: black,
            size: 12,
          ):Container()
        ],
      ),
    );
  }
}

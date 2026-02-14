
import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/height_box.dart';
class CustomAchievementCard extends StatelessWidget {
  final String levelNo;
  final String tagLine;
  final int levelTotalCount;
  final int levelAchieveCount;
  final Color bgColor;
  final String imageUrl;
   const CustomAchievementCard({super.key, required this.levelNo,
    required this.tagLine, required this.levelTotalCount,required this.levelAchieveCount, required this.bgColor, required this.imageUrl,});

  @override
  Widget build(BuildContext context) {
    double progress = levelTotalCount > 0
        ? 1 - ((levelTotalCount - levelAchieveCount) / levelTotalCount)
        : 0.0;
    return Container(
      width: deviceWidth(context)*.9,
      padding:const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: white,
        border: Border.all(color: arrowBackground,width: 1),
        borderRadius: BorderRadius.circular(8)
      ),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        children: [
            Container(
              margin:const EdgeInsets.only(right: 10),
              height: getHeight(53, context),
                width: getWidth(65, context),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: arrowBackground,width: 1),
                  gradient:const LinearGradient(
                    begin:Alignment.bottomCenter,
                    end:  Alignment.topCenter,
                    colors: [
                      achievementGradient1,
                      achievementGradient2,
                    ],
                    stops: [0.11, 0.8],
                  ),
                ),
              child: Image.asset(ImagePathConstant.achievementImage,fit: BoxFit.fill,),
            ),
            Flexible(
              child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${StringConstant.level.toUpperCase()} $levelNo',
                  style: TextThemeFile.black16BoldPoppins(context),),
                Text(tagLine,style: TextThemeFile.activeText11Poppins(context),softWrap: true,),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: deviceWidth(context) * 0.8 - 140,
                      margin:
                      const EdgeInsets.only(top: 8, bottom: 8),
                      decoration: BoxDecoration(
                        border: Border.all(color: arrowBackground,width: 1),
                        borderRadius: BorderRadius.circular(14)
                      ),
                      child:  LinearProgressIndicator(
                        value: progress,
                        backgroundColor: arrowBackground,
                        color: blue,
                        minHeight: 5,
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    sbw(5),
                    Text('$levelTotalCount',style:TextThemeFile.activeText11Poppins(context),)
                  ],
                ),
              ],
              ),
            )
        ],
      ),
    );
  }
}

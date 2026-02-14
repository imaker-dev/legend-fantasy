import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/user_stats_model.dart';
import 'package:fantasy_app/Utils/localization_language.dart';

class CustomSkillScoreRecentMatchesCard extends StatelessWidget {
  final RecentMatches recentMatches;
  const CustomSkillScoreRecentMatchesCard({super.key, required this.recentMatches});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin:const EdgeInsets.only(bottom: 15),
      padding:const EdgeInsets.fromLTRB(9, 11, 9, 11),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          color: transparent.withOpacity(.3),
          border:const GradientBoxBorder(
              gradient: LinearGradient(
                  colors: [
                    skillScoreGradient2,skillScoreGradient1
                  ]))
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(formatDateToIST(int.parse(recentMatches.matchDetails?.startDate??'0'),format: 'MMM dd,yyyy'),style: TextThemeFile.lightGrey12NormalPoppins(context),),
              Text(LocalizationService().getString('bestTeamPercentile', StringConstant.bestTeamPercentile),style: TextThemeFile.lightGrey12NormalPoppins(context),)
            ],
          ),
          sb(9),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    height: 30,width: 30,
                    decoration:const BoxDecoration(
                      shape: BoxShape.circle, color: white
                    ),
                      child:  ClipOval(child: CachedNetworkImage(
                          imageUrl: recentMatches.matchDetails?.team1Image
                              ?? ImagePathConstant.teamDummyImage,
                          fit: BoxFit.contain,
                          placeholder: (context,url) => Image.network(ImagePathConstant.teamDummyImage),
                          errorWidget: (context, url, error) => Image.network(ImagePathConstant.teamDummyImage)))
                  ),
                  sbw(5),
                  Text(recentMatches.matchDetails?.team1?.teamSName??'',style: TextThemeFile.white14SemiBoldPoppins(context),),
                  sbw(9),
                  Text(StringConstant.vs,style: TextThemeFile.devinder12MediumPoppins(context),),
                  sbw(9),
                  Container(
                      height: 30,width: 30,
                      decoration:const BoxDecoration(
                          shape: BoxShape.circle, color: white
                      ),
                      child:  ClipOval(child: CachedNetworkImage(
                          imageUrl: recentMatches.matchDetails?.team2Image
                              ?? ImagePathConstant.teamDummyImage,
                          fit: BoxFit.contain,
                          placeholder: (context,url) => Image.network(ImagePathConstant.teamDummyImage),
                          errorWidget: (context, url, error) => Image.network(ImagePathConstant.teamDummyImage))
                      )
                  ),
                  sbw(5),
                  Text(recentMatches.matchDetails?.team2?.teamSName??'',style: TextThemeFile.white14SemiBoldPoppins(context),),
                ],
              ),
              Text('${recentMatches.percentile.toString()}%',style: TextThemeFile.white14SemiBoldPoppins(context),)
            ],
          )
        ],
      ),
    );
  }
}

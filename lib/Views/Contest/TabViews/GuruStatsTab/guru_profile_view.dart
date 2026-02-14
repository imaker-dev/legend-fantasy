
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/custom_career_stats_card.dart';
import 'package:fantasy_app/Custom/custom_list_tile.dart';
import 'package:fantasy_app/Custom/custom_recently_played_card.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/team_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';

class GuruProfileView extends StatefulWidget {
  const GuruProfileView({super.key});

  @override
  State<GuruProfileView> createState() => _GuruProfileViewState();
}

class _GuruProfileViewState extends State<GuruProfileView> {
  commonBottomModelSheet(String title, String subTitle, String type) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(color: white),
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '$title USERNAME ?',
            textAlign: TextAlign.center,
            style: TextThemeFile.black16BoldPoppins(context),
          ),
          Container(
              margin: const EdgeInsets.fromLTRB(18, 10, 18, 16),
              child: Text(
                subTitle,
                style: TextThemeFile.activeText16Poppins(context),
                textAlign: TextAlign.center,
              )),
          CustomButton(
            title: type == "report"
                ? StringConstant.report.toUpperCase()
                : 'YES ${title.toUpperCase()}',
            onPress: () {
              pop(context);
            },
            padding: EdgeInsets.zero,
            margin: const EdgeInsets.only(bottom: 16, left: 18, right: 18),
            bgColor: green,
            height: getHeight(40, context),
            width: deviceWidth(context),
            borderRadius: 68,
            textStyle: TextThemeFile.white12BoldPoppins(context),
          ),
          CustomButton(
            title: StringConstant.cancel.toUpperCase(),
            onPress: () {
              pop(context);
            },
            padding: EdgeInsets.zero,
            margin: const EdgeInsets.only(bottom: 16, left: 18, right: 18),
            bgColor: transparent,
            height: getHeight(40, context),
            width: deviceWidth(context),
            borderRadius: 68,
            borderWith: 1,
            borderColor: blackBg,
            /*fontColor: blackBg,
            fontWeight: FontWeight.bold,
            fontSize: ResponsiveUtil.textSize(context, 12),*/textStyle: TextThemeFile.black12BoldPoppins(context),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: inviteBackground,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(55),
        child: GradientAppBar(
          title: StringConstant.userProfile,
          actions:
           [
              InkWell(
                  onTap: () {
                   // shareUserCode('fsdfdfdf');
                  },
                  overlayColor: WidgetStateProperty.all(transparent),
                  child: SvgPicture.asset(
                    height: 20,
                    width: 20,
                    ImagePathConstant.shareIcon,
                  )),
              //sbw(20),
              IconButton(
                  onPressed: () {
                    showModalBottomSheet(
                      constraints:const BoxConstraints(
                        maxWidth: double.infinity
                      ),
                        context: context,
                        builder: (builder) {
                          return Container(

                              padding:
                                  const EdgeInsets.fromLTRB(0, 4, 0, 0),
                              decoration: const BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(1.0),
                                      topRight: Radius.circular(1.0))),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  CustomListTile(
                                    onTap: () {
                                      showModalBottomSheet(
                                          constraints:const BoxConstraints(
                                              maxWidth: double.infinity
                                          ),
                                          backgroundColor: transparent,
                                          context: context,
                                          builder: (builder) {
                                            return commonBottomModelSheet(
                                                'Report this',
                                                StringConstant.reportDesc,
                                                'report');
                                          });
                                    },
                                    title: StringConstant.reportProfile,
                                    leadingIconPath: ImagePathConstant
                                        .reportProfileImage,
                                    leadingIconHeight:
                                        getHeight(25, context),
                                    leadingIconWidth: getWidth(25, context),
                                  ),
                                  sb(5),
                                  divider(),
                                  CustomListTile(
                                    onTap: () {
                                      showModalBottomSheet(
                                          constraints:const BoxConstraints(
                                              maxWidth: double.infinity
                                          ),
                                          backgroundColor: transparent,
                                          context: context,
                                          builder: (builder) {
                                            return commonBottomModelSheet(
                                                'Block',
                                                StringConstant.reportDesc,
                                                'block');
                                          });
                                    },
                                    title: StringConstant.block,
                                    leadingIconPath:
                                        ImagePathConstant.blockUserImage,
                                    leadingIconHeight: 25,
                                    leadingIconWidth: 25,
                                  ),
                                ],
                              ));
                        });
                  },
                  icon: const Icon(
                    Icons.more_vert,
                    color: white,
                  ),
                style: ButtonStyle(overlayColor: WidgetStateProperty.all(transparent))),
             sbw(10),
            ],
        ),
      ),
      body: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
        return SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              // minHeight: constraints.maxHeight,
              minWidth: constraints.maxWidth,
            ),
            child: IntrinsicHeight(
              child: Column(
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 24, right: 16, left: 16),
                    width: deviceWidth(context),
                    padding: const EdgeInsets.only(
                        top: 16, left: 12, right: 12, bottom: 10),
                    decoration: BoxDecoration(
                        color: white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: myMatchCardBg, width: 1)),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Container(
                              height: getHeight(80, context),
                              width: getWidth(80, context),
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                              ),
                              child: const CircleAvatar(
                                radius: 25,
                                backgroundImage: NetworkImage(
                                  ImagePathConstant.networkImage,
                                ),
                              ),
                            ),
                            sbw(8),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      'Username'.toUpperCase(),
                                      style:  TextThemeFile.black16SemiBoldPoppins(context),
                                    ),
                                    sbw(5),
                                    if (true)
                                      SizedBox(height: getHeight(20, context),
                                        width: getWidth(20, context),
                                        child: Image.asset(
                                            ImagePathConstant.userVerifiedImage),
                                      )
                                  ],
                                ),
                                Text(
                                  'Full Name'.toUpperCase(),
                                  style: TextThemeFile.activeText12Poppins(context),
                                ),
                                Container(
                                  margin: const EdgeInsets.fromLTRB(0, 8, 0, 0),
                                  padding:
                                      const EdgeInsets.fromLTRB(16, 8, 16, 8),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(140),
                                      border: Border.all(
                                          color: myMatchCardBg, width: 2)),
                                  child: Text(
                                    '${StringConstant.skillScore.toUpperCase()} 1022',
                                    style:TextThemeFile.black10BoldPoppins(context),
                                  ),
                                )
                              ],
                            )
                          ],
                        ),
                        Container(
                          margin:
                              const EdgeInsets.only(top: 8, right: 3, left: 3),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    '20.2k',
                                    style:TextThemeFile.black12BoldPoppins(context),
                                  ),
                                  sbw(3),
                                  Text(
                                    StringConstant.followers,
                                    style: TextThemeFile.activeText9Poppins(context),
                                  )
                                ],
                              ),
                              Row(
                                children: [
                                  Text(
                                    '44',
                                    style: TextThemeFile.black12BoldPoppins(context),
                                  ),
                                  sbw(3),
                                  Text(
                                    StringConstant.followers,
                                    style: TextThemeFile.activeText9Poppins(context),
                                  )
                                ],
                              ),
                              Flexible(
                                child: Container(
                                  padding: const EdgeInsets.fromLTRB(6, 3, 6, 3),
                                  decoration: BoxDecoration(
                                    color: blackBg,
                                    borderRadius: BorderRadius.circular(24),
                                  ),
                                  child: Text(
                                    '250k${StringConstant.youtubeSubscriber}',
                                    style: TextThemeFile.white10PoppinsRegular(context),
                                    softWrap: true,
                                    overflow: TextOverflow.visible,
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.only(top: 13),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              InkWell(
                                onTap: (){
                                  showModalBottomSheet(
                                      context: context,
                                      constraints:const BoxConstraints(
                                          maxWidth: double.infinity
                                      ),
                                      builder: (builder){
                                    return commonBottomModelSheet(StringConstant.unfollow, StringConstant.unfollowDesc, 'unfollow');
                                  });
                                },
                                overlayColor: WidgetStateColor.transparent,
                                child: Container(
                                  padding:
                                      const EdgeInsets.fromLTRB(12, 8, 12, 8),
                                  decoration: BoxDecoration(
                                      border: Border.all(
                                          color: myMatchCardBg, width: 1),
                                      borderRadius: BorderRadius.circular(68),
                                      color: fieldBoxBg),
                                  child: Text(
                                    StringConstant.following.toUpperCase(),
                                    style: TextThemeFile.black12BoldPoppins(context),
                                  ),
                                ),
                              ),
                              InkWell(
                                overlayColor: WidgetStateColor.transparent,
                                onTap: (){
                                 // callNextScreen(context, AppRoute.chatScreenPage);
                                },
                                child: Container(
                                  padding:
                                      const EdgeInsets.fromLTRB(12, 8, 12, 8),
                                  decoration: BoxDecoration(
                                      border: Border.all(
                                          color: myMatchCardBg, width: 1),
                                      borderRadius: BorderRadius.circular(68),
                                      color: fieldBoxBg),
                                  child: Text(
                                    StringConstant.message.toUpperCase(),
                                    style: TextThemeFile.black12BoldPoppins(context),
                                  ),
                                ),
                              ),
                              InkWell(
                                overlayColor: WidgetStateColor.transparent,
                                child: Container(
                                  padding:
                                      const EdgeInsets.fromLTRB(12, 8, 12, 8),
                                  decoration: BoxDecoration(
                                      border: Border.all(
                                          color: myMatchCardBg, width: 1),
                                      borderRadius: BorderRadius.circular(68),
                                      color: green),
                                  child: Text(
                                    StringConstant.challenge.toUpperCase(),
                                    style: TextThemeFile.white12BoldPoppins(context),
                                  ),
                                ),
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                const CustomCareerStatsCard(contestCount: '35', matchesCount: '25', losingCount: '8', winningCount: '30', joiningLine: 'Playing legend 11 since May 2024',),
                  Container(
                    margin:const EdgeInsets.fromLTRB(16, 0, 16, 0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                            child: Text(
                          StringConstant.recentlyPlayed,
                          style: TextThemeFile.black16BoldPoppins(context),
                        )),
                        InkWell(
                            onTap: () {},
                            overlayColor: WidgetStateColor.transparent,
                            child: Text(
                              StringConstant.viewAll,
                              style: TextThemeFile.black12Poppins(context),
                            )),
                        sbw(8),
                        Icon(
                          Icons.arrow_forward_ios,
                          size: getIconSize(18, context),
                        )
                      ],
                    ),
                  ),
                  SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: Row(
                  children:List.generate(5, (index){
                    return   CustomRecentlyPlayedCard(
                        team1Name: 'GT',
                        team2Name: 'MI',
                        team2ImageUrl: ImagePathConstant.networkImage2,
                        team1ImageUrl: ImagePathConstant.networkImage2,
                        sportName: 'Cricket',
                        winningTagLine: 'GT Beat by 4 Wickets',
                        date: '13 may 2023',
                        createdTeamCount: '2',
                        highestPoint: '235',
                        highestPointTeamName: 'T1',
                        dreamTeamPoints: '135.24', teamData: TeamData(), upcomingMatchData: UpcomingMatchData(),);
                  }) ,
                                      )
                                    )
                ],
              ),
            ),
          ),
        );
      }),
    );
  }

  // Future<void> shareUserCode(String userCode) async {
  //   await FlutterShare.share(
  //     title: 'Share Profile',
  //     text: 'Here is my app user code: $userCode',
  //     chooserTitle: 'Choose an app to share',
  //   );
  // }
}

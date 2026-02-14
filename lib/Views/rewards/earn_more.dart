import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Utils/localization_language.dart';

class EarnMore extends StatefulWidget {
  const EarnMore({super.key});

  @override
  State<EarnMore> createState() => _EarnMoreState();
}

class _EarnMoreState extends State<EarnMore> {
  bool onClickOnTime = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bodyBg,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(48),
        child: GradientAppBar(
          title: LocalizationService().getString('earnMore', StringConstant.earnMore).toUpperCase(),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              color: inviteBackClick,
              height: deviceHeight(context) * .36,
              width: deviceWidth(context),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    sb(ResponsiveUtil.screenHeight(context) * .02),
                    Text(LocalizationService().getString('howToEarnCoins', StringConstant.howToEarnCoins),
                        style: TextThemeFile.black16SemiBold(context)),
                    sb(ResponsiveUtil.screenHeight(context) * .02),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          radius: 35,
                          backgroundColor: white,
                          child: Image.asset(
                            ImagePathConstant.offerImage,
                            height: 40,
                            width: 40,
                          ),
                        ),
                        sbw(10),
                        Image.asset(
                          ImagePathConstant.blueArrow,
                          height: 40,
                          width: 40,
                        ),
                        sbw(10),
                        CircleAvatar(
                          radius: 35,
                          backgroundColor: white,
                          child: SvgPicture.asset(
                            ImagePathConstant.goldStar,
                            height: 40,
                            width: 40,
                          ),
                        ),
                      ],
                    ),
                    sb(ResponsiveUtil.screenHeight(context) * .03),
                    Text(LocalizationService().getString('joinAnyContestReward', StringConstant.joinAnyContestReward),    textAlign: TextAlign.center,
                        style: TextThemeFile.black16SemiBold(context)),
                    Text(LocalizationService().getString('joinAnyContestRewardDetails', StringConstant.joinAnyContestRewardDetails),
                      style: TextThemeFile.black12Poppins(context),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            sb(ResponsiveUtil.screenHeight(context) * .04),
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(children: [
                TextSpan(
                    text:LocalizationService().getString('earn', StringConstant.earn),
                    style: TextThemeFile.black16MediumPoppins(context)),
                TextSpan(
                    text:LocalizationService().getString('rewardCoin', StringConstant.rewardCoin),
                    style: TextThemeFile.red16Medium(context)),
                TextSpan(
                    text:LocalizationService().getString('performActions', StringConstant.performActions),
                    style: TextThemeFile.black16MediumPoppins(context)),
              ]),
            ),
            Container(
              margin: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: white,
                border: Border.all(color: arrowBackground),
                borderRadius: BorderRadius.circular(16.0),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            onClickOnTime = false;
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          decoration: BoxDecoration(
                              color: onClickOnTime == false
                                  ? lightRed
                                  : fieldBoxBg,
                              borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(16))),
                          height: 34,
                          //width: 95,
                          child: Center(
                              child: Text(
                                LocalizationService().getString('everyTime', StringConstant.everyTime).toUpperCase(),
                            style: TextStyle(
                              color: onClickOnTime == false
                                  ? mainColor
                                  : activeText,
                              fontSize: ResponsiveUtil.textSize(context, 12),
                              fontWeight: FontWeight.w500,
                            ),
                          )),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            onClickOnTime = true;
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          decoration: BoxDecoration(
                            color:
                                onClickOnTime == true ? lightRed : fieldBoxBg,
                            //  borderRadius: BorderRadius.circular(1)
                          ),
                          height: 34,
                          //  width: 110,
                          child: Center(
                              child: Text(
                                LocalizationService().getString('oneTime', StringConstant.oneTime).toUpperCase(),
                            style: TextStyle(
                                color: onClickOnTime == true
                                    ? mainColor
                                    : activeText,
                                fontSize: ResponsiveUtil.textSize(context, 12),
                                fontWeight: FontWeight.w500),
                          )),
                        ),
                      ),
                    ],
                  ),
                  divider(),
                  onClickOnTime == false
                      ? Column(
                          children: [
                            ListTile(
                              minTileHeight: 40,
                              title: Text(
                                LocalizationService().getString('paidContestJoined', StringConstant.paidContestJoined),
                                style: TextThemeFile.black12Poppins(context),
                              ),
                              trailing: SizedBox(
                                  width: deviceWidth(context) * 0.4,
                                child: Text(
                                  LocalizationService().getString('paidContestJoinedDetail', StringConstant.paidContestJoinedDetail),
                                  style: TextThemeFile.black10BoldPoppins(context),
                                ),
                              ),
                            ),
                            divider(),
                            ListTile(
                              minTileHeight: 40,
                              title: Text(
                                LocalizationService().getString('freeContestJoined', StringConstant.freeContestJoined),
                                style: TextThemeFile.black12Poppins(context),
                              ),
                              trailing: SizedBox(
                                width: deviceWidth(context) * 0.4,
                                child: Text(
                                  LocalizationService().getString('freeContestJoinedDetail', StringConstant.freeContestJoinedDetail),
                                  style: TextThemeFile.black10BoldPoppins(context),
                                ),
                              ),
                            ),
                          ],
                        )
                      : Column(
                          children: [
                            ListTile(
                              minTileHeight: 30,
                              title: Text(
                                LocalizationService().getString('emailVerification', StringConstant.emailVerification),
                                style: TextThemeFile.black12Poppins(context),
                              ),
                              trailing: Text(
                                LocalizationService().getString('coin5', StringConstant.coin5),
                                style: TextThemeFile.black10BoldPoppins(context),
                              ),
                            ),
                            divider(),
                            ListTile(
                              minTileHeight: 30,
                              title: Text(
                                LocalizationService().getString('phonebookSync', StringConstant.phonebookSync),
                                style: TextThemeFile.black12Poppins(context),
                              ),
                              trailing: Text(
                                LocalizationService().getString('coin5', StringConstant.coin5),
                                style: TextThemeFile.black10BoldPoppins(context),
                              ),
                            ),
                            divider(),
                            ListTile(
                              minTileHeight: 30,
                              title: Text(
                                LocalizationService().getString('profilePictureChange', StringConstant.profilePictureChange),
                                style: TextThemeFile.black12Poppins(context),
                              ),
                              trailing: Text(
                                LocalizationService().getString('coin5', StringConstant.coin5),
                                style:
                                    TextThemeFile.black10BoldPoppins(context),
                              ),
                            ),
                            divider(),
                            ListTile(
                              minTileHeight: 30,
                              title: Text(
                                LocalizationService().getString('teamNameChanged', StringConstant.teamNameChanged),
                                style: TextThemeFile.black12Poppins(context),
                              ),
                              trailing: Text(
                                LocalizationService().getString('coin5', StringConstant.coin5),
                                style: TextThemeFile.black10BoldPoppins(context),
                              ),
                            ),
                            divider(),
                            ListTile(
                              minTileHeight: 30,
                              title: Text(
                                LocalizationService().getString('friendFollowed', StringConstant.friendFollowed),
                                style: TextThemeFile.black12Poppins(context),
                              ),
                              trailing: Text(
                                LocalizationService().getString('coin5', StringConstant.coin5),
                                style: TextThemeFile.black10BoldPoppins(context),
                              ),
                            ),
                            divider(),
                            ListTile(
                              minTileHeight: 30,
                              title: Text( LocalizationService().getString('panVerification', StringConstant.panVerification),
                                style: TextThemeFile.black12Poppins(context),
                              ),
                              trailing: Text(
                                LocalizationService().getString('coin5', StringConstant.coin5),
                                style: TextThemeFile.black10BoldPoppins(context),
                              ),
                            ),
                            divider(),
                            ListTile(
                              minTileHeight: 30,
                              title: Text(
                                LocalizationService().getString('firstTeamCreated', StringConstant.firstTeamCreated),
                                style: TextThemeFile.black12Poppins(context),
                              ),
                              trailing: Text(
                                LocalizationService().getString('coin5', StringConstant.coin5),
                                style: TextThemeFile.black10BoldPoppins(context),
                              ),
                            ),
                            divider(),
                            ListTile(
                              minTileHeight: 30,
                              title: Text(
                                LocalizationService().getString('bankVerification', StringConstant.bankVerification),
                                style: TextThemeFile.black12Poppins(context),
                              ),
                              trailing: Text(
                                LocalizationService().getString('coin5', StringConstant.coin5),
                                style: TextThemeFile.black10BoldPoppins(context),
                              ),
                            ),
                            divider(),
                            ListTile(
                              minTileHeight: 30,
                              title: Text(
                                LocalizationService().getString('firstWithdrawal', StringConstant.firstWithdrawal),
                                style: TextThemeFile.black12Poppins(context),
                              ),
                              trailing: Text(
                                LocalizationService().getString('coin5', StringConstant.coin5),
                                style: TextThemeFile.black10BoldPoppins(context),
                              ),
                            ),
                            divider(),
                            ListTile(
                              minTileHeight: 30,
                              title: Text(
                                LocalizationService().getString('firstDeposit', StringConstant.firstDeposit),
                                style: TextThemeFile.black12Poppins(context),
                              ),
                              trailing: Text(
                                LocalizationService().getString('coin5', StringConstant.coin5),
                                style: TextThemeFile.black10BoldPoppins(context),
                              ),
                            ),
                          ],
                        ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

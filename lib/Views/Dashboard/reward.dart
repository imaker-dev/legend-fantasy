import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Views/rewards/my_rewards.dart';
import 'package:fantasy_app/Views/rewards/reward_shop.dart';
import 'package:fantasy_app/main.dart';

class Reward extends StatelessWidget {
  const Reward({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: WillPopScope(
        onWillPop: () async {
          callNextScreenWithEnd(context, AppRoute.dashBoardViewPage,
              argument: {'index': 0});
          return false;
        },
        child: Scaffold(
          backgroundColor: bodyBg,
          appBar: AppBar(
            backgroundColor: white,
            elevation: 0, toolbarHeight: 50,
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(30),
              child: Container(
                margin: const EdgeInsets.only(bottom: 8),
                width: deviceWidth(context) * .95,
                decoration: BoxDecoration(
                  color: arrowBackground,
                  borderRadius: BorderRadius.circular(50),
                ),
                child: TabBar(
                  dividerHeight: 0,
                  dividerColor: white,
                  overlayColor: WidgetStateProperty.all(transparent),
                  padding: const EdgeInsets.all(6), // Remove padding
                  labelPadding: EdgeInsets.zero, // Remove extra label padding
                  indicatorPadding: EdgeInsets.zero, // Remove indicator padding
                  indicator: ShapeDecoration(
                    color: mainColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50),
                    ),
                  ),
                  labelColor: white,
                  unselectedLabelColor: activeText,
                  indicatorSize: TabBarIndicatorSize.tab,
                  tabs: [
                    Tab(
                      child: Container(
                        width: double.infinity, // Ensures full width of the tab
                        alignment: Alignment.center,
                        child:  Text(LocalizationService().getString('rewardShop', StringConstant.rewardShop)),
                      ),
                    ),
                    Tab(
                      child: Container(
                        width: double.infinity, // Ensures full width of the tab
                        alignment: Alignment.center,
                        child: Text(LocalizationService().getString('myReward', StringConstant.myReward)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          body:  Column(
            children: [
              if(betaVersion != '')...[
                Container(
                  color: lightRed.withOpacity(.6),
                  margin: const EdgeInsets.only(top: 20),
                  padding: const EdgeInsets.all(16.0),
                  child: Text("*Note: $betaVersion",style: TextThemeFile.red13MediumPoppins(context),),
                ),
              ],
              Expanded(
                child: TabBarView(
                  children: [RewardShop(), MyRewards()],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


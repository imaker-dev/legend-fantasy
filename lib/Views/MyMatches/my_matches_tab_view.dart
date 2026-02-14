import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Views/MyMatches/SportsView/my_matches_sport_view.dart';
import 'package:fantasy_app/main.dart';

class MyMatchesTabView extends StatefulWidget {
  final int index;
  final int sportId;

  const MyMatchesTabView({
    super.key,
    required this.index,
    required this.sportId,
  });

  @override
  State<MyMatchesTabView> createState() => _MyMatchesTabViewState();
}

class _MyMatchesTabViewState extends State<MyMatchesTabView>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  @override
  void initState() {
    super.initState();
    DeveloperModeChecker.checkAndShowDialog(context);
    DeveloperModeChecker.closeDialog(context);
    tabController = TabController(vsync: this, length: 3,);
    tabController.addListener(_handleTabSelection);
  }

  void _handleTabSelection() {
    //setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: deviceHeight(context) * .05,
          child: TabBar(
            dividerColor: teamCardIcon,
            indicatorColor: mainColor,
            labelColor: mainColor,
            unselectedLabelColor: activeText,
            controller: tabController,
            overlayColor: WidgetStateColor.transparent,
            labelStyle: TextThemeFile.tabBarStyle(
                context) /*TextStyle(fontWeight: FontWeight.bold,fontSize: ResponsiveUtil.textSize(context, 16))*/,
            tabs: [
              Tab(
                text: LocalizationService().getString('upcoming', StringConstant.upcoming),
              ),
              Tab(
                text: LocalizationService().getString('live', StringConstant.live),
              ),
              Tab(
                text: LocalizationService().getString('completed', StringConstant.completed),
              ),
            ],
          ),
        ),
        Expanded(
            child: TabBarView(
              controller: tabController,
              children:   [
                MyMatchesSportView(
                  formData: {"state": const ["Scheduled"],"sportId": widget.sportId,"stateTitle":"","pageSize":StringConstant.pageSize,"page":1}, screenType: StringConstant.upcoming,
                ),
                MyMatchesSportView(
                  formData:{"state": const ["Live"],"sportId":widget.sportId,if (initialTab != 1) "stateTitle": "Play Ongoing","pageSize":StringConstant.pageSize,"page":1}, screenType: StringConstant.live,
                ),
                MyMatchesSportView(
                  formData:{"state": const ["Completed","Cancelled"],"sportId":widget.sportId,"stateTitle":"","pageSize":StringConstant.pageSize,"page":1}, screenType: StringConstant.completed,
                ),
              ],
            ))
      ],
    );
  }
}

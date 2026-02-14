import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Views/Dashboard/home_tab_view.dart';
import 'package:fantasy_app/Views/Winners/winners_tab_view.dart';
import 'package:fantasy_app/all_repo/winner_repo.dart';
import 'package:fantasy_app/main.dart';

class WinnersView extends StatefulWidget {
  const WinnersView({super.key});
  @override
  State<WinnersView> createState() => _WinnersViewState();
}
class _WinnersViewState extends State<WinnersView>
    with SingleTickerProviderStateMixin {
  late TabController tabController;
  @override
  void initState() {
    super.initState();
    tabController =
        TabController(vsync: this, length: sportModel.data?.length??0, initialIndex: sportTab);
    tabController.addListener(handleTabChanges);
  }
  //get sport and tab index
  void handleTabChanges() {
    setState(() {
      sportTab=tabController.index;
      initialTab=int.parse(sportModel.data?[tabController.index].sportsType??'0')-1;
    });
  }
  WinnerDetailsRepo winnerDetailsRepo = WinnerDetailsRepo();
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: sportModel.data?.length??0,
      child: WillPopScope(
        onWillPop: () async {
          callNextScreenWithEnd(context, AppRoute.dashBoardViewPage,
              argument: {'index': 0});
          return false;
        },
        child: Scaffold(backgroundColor: bodyBg,
          appBar: AppBar(
            automaticallyImplyLeading: false,
            titleSpacing: 0, elevation: 0,
            flexibleSpace: Container(
              padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
              decoration: const BoxDecoration(
                  gradient: LinearGradient(end: Alignment.centerRight,
                      colors: [dashboardGradient1, dashboardGradient2],
                      stops: [0.2, 1.0])
              ),
              child: HomeTabView(tabController: tabController),
            ),
          ),
          body: Column(
            children: [
              if(betaVersion != '')...[
                Container(
                  color: lightRed.withOpacity(.6),
                  margin: const EdgeInsets.only(top: 10),
                  padding: const EdgeInsets.all(16.0),
                  child: Text("*Note: $betaVersion",style: TextThemeFile.red13MediumPoppins(context),),
                ),
              ],
              Expanded(
                child: TabBarView(
                    controller: tabController,
                    children: List.generate(sportModel.data?.length??0, (index){
                      return WinnersTabView(
                        index: int.parse(sportModel.data?[index].sportsType??'0'),
                      );
                    })
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

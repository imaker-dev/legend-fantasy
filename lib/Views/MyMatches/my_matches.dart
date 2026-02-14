import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Views/Dashboard/home_tab_view.dart';
import 'package:fantasy_app/Views/MyMatches/my_matches_tab_view.dart';
import 'package:fantasy_app/main.dart';

class MyMatches extends StatefulWidget {
  const MyMatches({super.key});

  @override
  State<MyMatches> createState() => _MyMatchesState();
}

class _MyMatchesState extends State<MyMatches>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(vsync: this, length: sportModel.data?.length??0,initialIndex: sportTab);
    tabController.addListener(handleTabChanges);
  }

  void handleTabChanges(){
    setState(() {
      sportTab=tabController.index;
      initialTab=int.parse(sportModel.data?[tabController.index].sportsType??'0')-1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: sportModel.data?.length??0,
      child: WillPopScope(
        onWillPop: () async {
          //on back using device back button
          callNextScreenWithEnd(context, AppRoute.dashBoardViewPage,
              argument: {'index': 0});
          return false;
        },
        child: Scaffold(
          backgroundColor: bodyBg,
          appBar: AppBar(
            automaticallyImplyLeading: false,
            titleSpacing: 0,
            elevation: 0,
            flexibleSpace: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                    end: Alignment.centerRight,
                    colors: [dashboardGradient1, dashboardGradient2],
                    stops: [0.2, 1.0])
              ),
              child: HomeTabView(tabController: tabController),
            ),
          ),
          body: TabBarView(
            controller: tabController,
            physics: const NeverScrollableScrollPhysics(),
            children: List.generate(sportModel.data?.length??0, (index){
              return MyMatchesTabView(
                index: tabController.index,
                sportId: int.parse(sportModel.data?[index].sportsType??'0'),
              );
            })
          ),
        ),
      ),
    );
  }
}

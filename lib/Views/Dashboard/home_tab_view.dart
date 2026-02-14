import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_appbar_tab.dart';
import 'package:fantasy_app/main.dart';

class HomeTabView extends StatelessWidget {
  final TabController tabController;

  const HomeTabView({super.key, required this.tabController});

  @override
  Widget build(BuildContext context) {
    return TabBar(
        controller: tabController,
        dividerColor: WidgetStateColor.transparent,
        isScrollable:tabController.length >5 ?true:false,
        tabAlignment: tabController.length >5?TabAlignment.start:null,
        indicatorColor: white,
        indicatorPadding: EdgeInsets.zero,
        labelPadding: EdgeInsets.zero,
         indicatorSize: TabBarIndicatorSize.tab,
        indicator: const UnderlineTabIndicator(
           borderSide: BorderSide(color: white,width: 4),
           borderRadius: BorderRadius.only(topLeft: Radius.circular(30),topRight: Radius.circular(30))
       ),
        unselectedLabelStyle:TextThemeFile.topAppbarItemUnSelectedStyle(context),
        labelColor: white,
        labelStyle:  TextThemeFile.white14BoldKunnari(context),
        overlayColor: WidgetStateProperty.all(transparent),
        tabs:List.generate(tabController.length, (index){
          String sportName=sportModel.data?[index].name??'';
          return Container(
            margin:const EdgeInsets.only(left: 10,right: 10),
            child: CustomAppBarTab(
              tabController: tabController,
              index: index,
              icon: const Icon(Icons.sports_cricket_outlined,size: 22.5,),
              selectBackgroundColor: transparent,
              margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
              padding:const EdgeInsets.all(3),
              title: tabController.index == index
                  ? sportName.toUpperCase()
                  : sportName ,
              svg: sportModel.data?[index].imageLink??'',
            ),
          );
        })
    );
  }
}

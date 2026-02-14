import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Views/Dashboard/SportsView/cricket_view.dart';
import 'package:fantasy_app/Views/Dashboard/home_tab_view.dart';
import 'package:fantasy_app/bloc_files/dashboard/dashboard_cubit.dart';
import 'package:fantasy_app/main.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => HomeViewState();
}
class HomeViewState extends State<HomeView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    DeveloperModeChecker.checkAndShowDialog(context);
    DeveloperModeChecker.closeDialog(context);
    initialTab=int.parse(sportModel.data?[0].sportsType??'0')-1;
    _tabController = TabController(vsync: this, length: sportModel.data?.length??0,initialIndex: sportTab);
    _tabController.addListener(handleTabChanges);
  }
   //tab change function
  void handleTabChanges(){
    setState(() {
      sportTab=_tabController.index;
      initialTab=int.parse(sportModel.data?[_tabController.index].sportsType??'0')-1;

    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: sportModel.data?.length??0,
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
                    stops: [0.2, 1.0])),
             child: HomeTabView(tabController: _tabController),
          ),
        ),
        body:  BlocListener<DashboardCubit, DashboardState>(
  listener: (context, state) {
    if(state is DashboardUserData) {
      aadharVerifyStatus=context.read<DashboardCubit>().aadharVerifyStatus??false;
    }
    if(state is DashboardAPI){
      context.read<DashboardCubit>().getProfileImage();
      context.read<DashboardCubit>().fetchUser();
    }
    if(state is DashboardError){
      showTopSnackBar(context, state.error, errorToast);
    }
  },
  child: BlocBuilder<DashboardCubit, DashboardState>(
          builder: (context, state) {
            if(state is DashboardUserData) {
              aadharVerifyStatus=context.read<DashboardCubit>().aadharVerifyStatus??false;
            }
            if (state is DashboardInitial) {
              //get dashboard data
              context.read<DashboardCubit>().callApi();
            }
    return TabBarView(
          controller: _tabController,
          children: List.generate(sportModel.data?.length??0, (index){
            return CricketView(sportId: int.parse(sportModel.data?[index].sportsType??'0'),);
          })
        );
  },
),
),
      ),
    );
  }
}

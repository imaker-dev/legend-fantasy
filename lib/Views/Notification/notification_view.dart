import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_loader_skeleton.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/notification_model.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Views/Notification/notification_tab_view.dart';
import 'package:fantasy_app/all_repo/notification_repo.dart';
import 'package:fantasy_app/bloc_files/notification_cubit.dart';

//ignore: must_be_immutable
class NotificationView extends StatelessWidget {
  NotificationView({super.key});

  final NotificationRepo notificationRepo = NotificationRepo();
  NotificationModel? notificationModel;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NotificationCubit(notificationRepo),
      child: BlocListener<NotificationCubit, NotificationState>(
  listener: (context, state) {
    if (state is NotificationApi) {
      //all notification list api calling
      context.read<NotificationCubit>().notification();
    }
    if (state is NotificationError) {
      //throws error message
      showTopSnackBar(context, state.message, errorToast);
    }
    if (state is NotificationCatchError) {
      //throws catch error message
      showTopSnackBar(context, state.message, errorToast);
    }
  },
  child: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: PreferredSize(
              preferredSize: const Size.fromHeight(55),
              child: GradientAppBar(title: LocalizationService().getString('notificationTitle',StringConstant.notificationTitle))),
          body: Container(
            color: bodyBg,
            child: Container(
              decoration: BoxDecoration(
                  color: white, borderRadius: BorderRadius.circular(7)),
              margin: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Container(
                      alignment: Alignment.topCenter,
                      child: TabBar(
                          indicatorColor: mainColor,
                          indicator: const UnderlineTabIndicator(
                              borderSide: BorderSide(
                                  color: splashBgColor, width: 5),
                              borderRadius: BorderRadius.only(topLeft: Radius
                                  .circular(30), topRight: Radius.circular(30))
                          ),
                          padding: EdgeInsets.zero,
                          labelColor: mainColor,
                          indicatorSize: TabBarIndicatorSize.tab,
                          labelStyle: TextThemeFile.tabBarStyle(context),
                          tabs: [
                            Tab(
                              text:LocalizationService().getString('all',StringConstant.all),
                            ),
                            Tab(
                              text:LocalizationService().getString('offers',StringConstant.offers),
                            ),
                          ])),
                   Expanded(
                      child: BlocBuilder<NotificationCubit, NotificationState>(
                        builder: (context, state) {
                          if(state is NotificationLoaded){
                            //success state to set data from api
                           notificationModel = state.data;
                          }
                          if (state is NotificationInitial) {
                            //to get NotificationApi state
                            context.read<NotificationCubit>().api();
                          }

                          return TabBarView(children: [
                           (state is NotificationLoading)
                               ? CustomLoaderSkeleton(
                                widget: Container(
                                  height: 80,
                                  padding: const EdgeInsets.fromLTRB(0, 8, 0, 14),
                                  margin:const EdgeInsets.only(bottom: 8),
                                  decoration: BoxDecoration(
                                      color: devinderColor.withOpacity(.2),
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(color: arrowBackground, width: 1)),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Container(
                                        padding:const EdgeInsets.only(left: 15),
                                        color: devinderColor.withOpacity(.2),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          children: [
                                            Container(width: 40, height: 40,
                                              decoration: const BoxDecoration(
                                                shape: BoxShape.circle,
                                                  color: devinderColor,
                                              ),
                                            ),
                                            sbw(10),
                                            Expanded(
                                              child: Column(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Container(width: 120, color: devinderColor,height: 20,),
                                                  sb(5),
                                                  Container(width: 150, color: devinderColor,height: 20,),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),

                                    ],
                                  ),
                                ),
                                listLength: 5)
                               : NotificationTabView(tabType: 'All',notificationModel: notificationModel),
                            NotificationTabView(tabType: 'Offers',notificationModel: notificationModel,)
                          ]);
                        },
                      ))
                ],
              ),
            ),
          ),
        ),
      ),
),
    );
  }
}

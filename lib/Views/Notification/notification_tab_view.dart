import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_notification_card.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/notification_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/bloc_files/notification_cubit.dart';

class NotificationTabView extends StatefulWidget {
  final String tabType;
  final NotificationModel? notificationModel;

  const NotificationTabView(
      {super.key, required this.tabType, this.notificationModel});

  @override
  State<NotificationTabView> createState() => _NotificationTabViewState();
}

class _NotificationTabViewState extends State<NotificationTabView> {
  @override
  Widget build(BuildContext context) {
    List<Data> filteredNotifications = [];
    if (widget.tabType == 'Offers') {
      filteredNotifications = widget.notificationModel?.data
              ?.where((notification) => notification.data?.screen == '2')
              .toList() ??
          [];
    } else if (widget.tabType == 'All') {
      filteredNotifications = widget.notificationModel?.data?.toList() ?? [];
    }
    return filteredNotifications.isEmpty || filteredNotifications.isEmpty
        ? Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                ImagePathConstant.noResultFound,
                fit: BoxFit.contain,
              ),
              sb(25),
              Text(
                LocalizationService()
                    .getString('noNotification', StringConstant.noNotification),
                textAlign: TextAlign.center,
                style: TextThemeFile.black16BoldPoppins(context),
              ),
            ],
          )
        : Column(
            children: [
              Expanded(
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: const ScrollPhysics(),
                  itemCount: filteredNotifications.length,
                  itemBuilder: (context, index) {
                    final notification = filteredNotifications[index];
                    return CustomNotificationCard(
                        imageUrl: notification.imageUrl ?? "",
                        backgroundColor: notification.isRead ?? true
                            ? white
                            : scoreBoardPlayerCardBg.withOpacity(.1),
                        title: notification.title ?? "",
                        description: notification.body ?? "",
                        onTap: () {
                          print("notification.data?.screen ${notification.data?.screen}");
                          if (notification.isRead == false || true) {
                            context
                                .read<NotificationCubit>()
                                .notificationRead(notification.sId ?? "");
                          }
                          if (widget.tabType == 'Offers') {
                            callNextScreenWithEnd(
                                context, AppRoute.offDiscountDetailsPage,
                                argument: {
                                  'offerDetails': notification.data?.offer,
                                  'screenType': 1
                                });
                          } else if (notification.data?.screen == "1") {
                            callNextScreenThen(
                                context, AppRoute.contestTabViewPage, (then) {
                              pop(context);
                            }, argument: {
                              'upcomingMatchModel': notification.data?.match,
                              'isOpenJoinContest': false,
                              'index': 0,
                            });
                          } else if (notification.data?.screen == "4") {
                            callNextScreenThen(
                                context, AppRoute.contestTabViewPage, (then) {
                              pop(context);
                            }, argument: {
                              'upcomingMatchModel': notification.data?.match,
                              'isOpenJoinContest': false,
                              'index': 0,
                            });
                          } else if (notification.data?.screen == "3") {
                            if(notification.title=="Congratulations !"){
                              callNextScreenThen(context, AppRoute.myBalancePage,(then){
                                setState(() {
                                  notification.isRead=true;
                                });
                              });
                            }else{
                              callNextScreenThen(
                                  context, AppRoute.withDrawAmountDetails,
                                      (then) {
                                    pop(context);
                                  }, argument: {
                                "screenType": notification
                                    .data?.withdrawlData?.statusType ==
                                    2
                                    ? '1'
                                    : notification.data?.withdrawlData
                                    ?.statusType ==
                                    3
                                    ? '3'
                                    : '2',
                                "transactionData":
                                notification.data?.withdrawlData,
                                'accountDetails':
                                notification.data?.accountDetails
                              });
                            }

                          } else if (notification.data?.screen == "8") {
                            callNextScreenThen(
                                context, AppRoute.supportChatScreenPage,
                                (then) {
                                  setState(() {
                                    notification.isRead=true;
                                  });
                              // callNextScreen(context, AppRoute.pastTicketViewPage);
                            }, argument: {
                              "ticketId":
                                  notification.data?.ticketUserData?.sId,
                              "from": "listView",
                            });
                          } else if (notification.data?.screen == "5") {
                            callNextScreenThen(context, AppRoute.entryPaid,
                                (then) {
                              pop(context);
                            }, argument: {
                              'screenType': '2',
                              'data': notification.data?.winningData
                            });
                          } else if (notification.data?.screen == "6") {
                            callNextScreenThen(
                                context, AppRoute.contestDetailPage, (then) {
                              pop(context);
                            }, argument: {
                              'upcomingMatchModel': notification.data?.match,
                              'contestModel': notification.data?.contest,
                              'fromIndex': 1
                            });
                          } else if (notification.data?.screen == '7') {
                            callNextScreenThen(context, AppRoute.challengeChat,
                                (then) {
                              pop(context);
                            }, argument: {
                              'challengeJoinedUser': notification.data?.chat
                            });
                          } else if (notification.data?.screen == "2") {
                            callNextScreenThen(
                                context, AppRoute.offDiscountDetailsPage,
                                (then) {
                              pop(context);
                            }, argument: {
                              'offerDetails': notification.data?.offer,
                              'screenType': 1
                            });
                          } else if (notification.data?.screen == '11') {
                            callNextScreenThen(context, AppRoute.pendingProfile,(then){
                              setState(() {
                                notification.isRead=true;
                              });
                            });
                          }else if (notification.data?.screen == '9') {
                            callNextScreenThen(context, AppRoute.myBalancePage,(then){
                              setState(() {
                                notification.isRead=true;
                              });
                            });
                          }else{
                            pop(context);
                          }
                        });
                  },
                ),
              ),
            ],
          );
  }
}

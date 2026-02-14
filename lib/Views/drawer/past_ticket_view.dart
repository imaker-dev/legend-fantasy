import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/get_all_ticket_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/all_repo/drawer_repo.dart';
import 'package:fantasy_app/bloc_files/drawer_cubit/drawer_cubit.dart';
//ignore: must_be_immutable
class PastTicketView extends StatelessWidget {
  PastTicketView({super.key});
  final DrawerRepo drawerRepo = DrawerRepo();
  GetAllTicketsModel getAllTicketsModel = GetAllTicketsModel();
  List<AllListTicket>? listTickets;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DrawerCubit(drawerRepo),
      child: Scaffold(
        backgroundColor: inviteBackground,
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(55),
          child: GradientAppBar(title:LocalizationService().getString('myTicket', StringConstant.myTicket)),
        ),
        body: BlocListener<DrawerCubit, DrawerState>(
          listener: (context, state) {
            if (state is DrawerAPI) {
              //api calling to get all generated tickets
              context.read<DrawerCubit>().getAllTicketDetails();
            }

            if (state is DrawerError) {
              //throws error message
              showTopSnackBar(context,StringConstant.internalServerError, errorToast);
            }
          },
          child: BlocBuilder<DrawerCubit, DrawerState>(
            builder: (context, state) {
              if (state is DrawerInitial) {
                //function to call drawerApi State to call api
                context.read<DrawerCubit>().api();
                return showProgressBar();
              }
              if (state is DrawerLoading) {
                //loader
                return showProgressBar();
              }
              if (state is SupportChat) {
                //get data from api response
                getAllTicketsModel = state.data;
                listTickets = getAllTicketsModel.data;
              }
              return Stack(
                children: [
                  Column(
                    children: [
                      Expanded(
                        child: listTickets != null && listTickets!.isEmpty
                            ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Image.asset(
                                ImagePathConstant.noPastTicket,
                                fit: BoxFit.contain,
                                height: getHeight(150, context),
                              ),
                              Text( LocalizationService().getString('noPastTicketDesc', StringConstant.noPastTicketDesc),
                                style: TextThemeFile.activeText12Poppins(context),
                              ),
                              sb(100),
                            ],
                          ),
                        )
                            : SingleChildScrollView(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              listTickets != null
                                  ? ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: listTickets?.length,
                                itemBuilder: (context, index) {
                                  bool close = listTickets?[index].status == "Closed";
                                  bool open = listTickets?[index].status == "Open";
                                  Color containerColor;
                                  TextStyle style;
                                  if (close) {
                                    containerColor = focusBorderColor.withOpacity(.2);
                                    style = TextThemeFile.black10Bold(context);
                                  } else if (open) {
                                    containerColor = verifiedBackColor;
                                    style = TextThemeFile.green10Poppins(context);
                                  } else {
                                    containerColor = blueTextColor.withOpacity(.2);
                                    style = TextThemeFile.blue10Poppins(context);
                                  }
                                  DateTime dateTime = DateTime.parse(listTickets?[index].createdAt.toString() ?? "");
                                  // Format the DateTime object to 'dd-MM-yyyy' format
                                  String formattedDate = DateFormat('dd MMM yyyy').format(dateTime);
                                  return Container(
                                    decoration: BoxDecoration(
                                      color: white,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    padding: const EdgeInsets.all(12.0),
                                    margin: const EdgeInsets.all(6.0),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        GestureDetector(
                                          onTap: () {
                                            if(close){
                                              callNextScreenThen(context, AppRoute.ticketDetailPage, (then){
                                                context.read<DrawerCubit>().getAllTicketDetails();
                                              },argument: {
                                                'ticketId': listTickets?[index].sId
                                              });
                                            } else{
                                              callNextScreen(context, AppRoute.ticketDetailPage, argument: {
                                                'ticketId': listTickets?[index].sId
                                              });
                                            }

                                          },
                                          child: const Icon(Icons.info_outline, size: 30),
                                        ),
                                        sbw(10),
                                        Expanded(
                                          child: InkWell(
                                            onTap:(){
                                              AppPreference.setString(StringConstant.ticketId, listTickets?[index].sId);
                                              callNextScreenWithEnd(context, AppRoute.supportChatScreenPage, argument: {
                                                'ticketId': listTickets?[index].sId,'from':'listView'
                                              });
                                            },
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                Text(
                                                  listTickets?[index].queryType ?? "",
                                                  style: TextThemeFile.black14SemiBold(context),
                                                ),
                                                IntrinsicHeight(
                                                  child: Row(
                                                    children: [
                                                      Text(
                                                        listTickets?[index].ticketNumber ?? "",
                                                        softWrap: true, overflow: TextOverflow.visible,
                                                        style: TextThemeFile.black12(context),
                                                      ),
                                                      sbw(5),
                                                      verticalDivider(),
                                                      sbw(5),
                                                      Text(
                                                        formattedDate, softWrap: true,
                                                        overflow: TextOverflow.visible,
                                                        style: TextThemeFile.activeText14MediumPoppins(context),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        InkWell(
                                          onTap: (){
                                            AppPreference.setString(StringConstant.ticketId, listTickets?[index].sId);
                                            callNextScreenWithEnd(context, AppRoute.supportChatScreenPage, argument: {
                                              'ticketId': listTickets?[index].sId,'from':'listView'
                                            });
                                          },
                                          child: Container(
                                            alignment: Alignment.center,
                                            padding: const EdgeInsets.all(10),
                                            constraints: const BoxConstraints(
                                              minWidth: 100
                                            ),
                                            decoration: BoxDecoration(
                                              color: containerColor,
                                              borderRadius: BorderRadius.circular(10),
                                            ),
                                            child: Text(
                                              listTickets?[index].status ?? "",
                                              style: style,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ) : showProgressBar(),
                            ],
                          ),
                        ),
                      ),
                      sb(80)
                    ],
                  ),
                  Positioned(
                    bottom: 10, left: 80, right: 80,
                    child: GestureDetector(
                      onTap: () {
                        callNextScreenWithEnd(context, AppRoute.generateQuery);
                      },
                      child: Container(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                        width: deviceWidth(context) * 0.4,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: white,
                          borderRadius: BorderRadius.circular(68),
                          border: Border.all(color: blackBg, width: 1),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(ImagePathConstant.editIcon),
                            sbw(3),
                            Text( LocalizationService().getString('generateQuery', StringConstant.generateQuery.toUpperCase()),
                              style: TextThemeFile.black12Bold(context),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Custom/custom_no_connection.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_loader_skeleton.dart';
import 'package:fantasy_app/Custom/custom_winner_card.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/winner_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/all_repo/winner_repo.dart';
import 'package:fantasy_app/bloc_files/winner/winner_cubit.dart';
  //stateful widget is for not change state for changing tab
class WinnersTabView extends StatefulWidget {
  final int index;
  const WinnersTabView({super.key, required this.index});
  @override
  State<WinnersTabView> createState() => _WinnersTabViewState();
}
class _WinnersTabViewState extends State<WinnersTabView> {
  WinnerDetailsRepo winnerDetailsRepo = WinnerDetailsRepo();
  WinnerModel? winnerModel;
  var scrollController = ScrollController();
  int page=1;
  bool callApi=true;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => WinnerCubit(winnerDetailsRepo),
      child: BlocListener<WinnerCubit, WinnerState>(
        listener: (context, state) {
          if (state is WinnerApi) {
            if(page==1){
              //api call for page 1  - with loader
              context.read<WinnerCubit>().winnerDetailsList(page, StringConstant.pageSize,widget.index);
            } else{
              //api call for other pages - no loader
              context.read<WinnerCubit>().winnerDetailsListGetMore(page, StringConstant.pageSize,widget.index);
            }
          }
          if (state is WinnerData) {
            //initialize the model and get data from api in success state
            if(winnerModel==null){
              winnerModel = state.data;
            } else{
              winnerModel?.data?.addAll(state.data.data ?? []);
              callApi=true;
            }
            //on scroll call api after page limit
            scrollController.addListener(() {
              if (scrollController.position.pixels == scrollController.position.maxScrollExtent) {
                if(callApi){
                  callApi=false;
                  page++;
                  context.read<WinnerCubit>().api();
                }
              }
            });
          }
          if (state is WinnerError) {
            //throws error message
            showTopSnackBar(context, state.message, errorToast);
          }
        },
        child: BlocBuilder<WinnerCubit, WinnerState>(
          builder: (context, state) {
            if (state is WinnerInitial) {
              DeveloperModeChecker.checkAndShowDialog(context);
              DeveloperModeChecker.closeDialog(context);
              //first time initial state api to get WinnerApiState
              context.read<WinnerCubit>().api();
            }
           return (state is NoInternetConnection)
               ? CustomNoConnection(
             onTap: (){
               context.read<WinnerCubit>().api();
             },
           )
               : (state is WinnerLoading || state is WinnerInitial)
                ? CustomLoaderSkeleton(
             //custom loader like ui
                widget: Container(
                  padding: const EdgeInsets.fromLTRB(0, 8, 0, 14),
                  margin:const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                      color: devinderColor.withOpacity(.2),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: arrowBackground, width: 1)),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                          Container(width: 200, color: devinderColor,height: 20) ,
                          Container(width: 60, color: devinderColor,height: 20)
                          ],
                        ),
                      ),
                      divider(),
                      Container(
                        padding: const EdgeInsets.fromLTRB(6, 6, 16, 6),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(width: 150, color: devinderColor,height: 20) ,
                            Container(width: 150, color: devinderColor,height: 20) ,
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(color: devinderColor, height:40, width: 40,),
                            sbw(4),
                            Expanded(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(width: 40, color: devinderColor,height: 20) ,
                                    Expanded(
                                        child: Align(
                                          alignment: Alignment.center,
                                          child:Container(width: 40, color: devinderColor,height: 20)
                                        )),
                                    Container(width: 40, color: devinderColor,height: 20) ,
                                  ],
                                )),
                            sbw(4),
                            Container(color: devinderColor,
                              height: getHeight(40, context),
                              width: getWidth(40, context),
                            ),
                          ],
                        ),
                      ),
                      divider(),
                      Column(
                        children: [
                          Container(
                            height: 2, color: devinderColor,
                            margin: const EdgeInsets.only(top: 8),),
                          Container(
                            //margin: const EdgeInsets.only(top: 2),
                              padding: const EdgeInsets.fromLTRB(16, 2, 0, 2),
                              alignment: Alignment.centerLeft,
                              color: devinderColor,
                              child: Row(
                                children: [
                                Container(width: 20,height: 20, color: devinderColor,) ,
                                sbw(4),
                                Container(width: 100, height: 20,color: devinderColor,) ,
                                ],
                              )),
                        ],
                      ),
                      Container(
                        alignment: Alignment.centerLeft,
                        padding:const  EdgeInsets.fromLTRB(8, 0, 8, 0),
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: List.generate(5 , (index) {
                              return Container(
                                margin: const EdgeInsets.only(left: 8, right: 8, top: 10),
                                width: deviceWidth(context) * 0.25,
                                alignment: Alignment.center,
                                color: devinderColor,
                                child: Column(
                                  children: [
                                    Container(width: 40, color: devinderColor,),
                                    Container(
                                      height: 40, width: 40,
                                      decoration: BoxDecoration(
                                          color: devinderColor, shape: BoxShape.circle,
                                          border: Border.all(color: devinderColor, width: 1)),
                                      child: CircleAvatar(radius: 15,
                                       child: Container(height: 40, width: 40, color: devinderColor,),
                                      ),
                                    ),
                                    Container(width: 40,height: 20, color: devinderColor,) ,
                                    Container(width: 40,height: 20, color: devinderColor,) ,
                                    sb(5),
                                    Container(
                                      alignment: Alignment.center,
                                      width: deviceWidth(context) * 0.2,
                                      padding: const EdgeInsets.only(top: 2, bottom: 2,left: 10,right: 10),
                                      decoration: const BoxDecoration(
                                          color:  devinderColor,
                                          borderRadius: BorderRadius.only(
                                              bottomRight: Radius.circular(8),
                                              bottomLeft: Radius.circular(8))),
                                      child:   Container(width: 150,height: 20, color: devinderColor,) ,
                                    )
                                  ],
                                ),
                              );
                            }),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                listLength: 5)
               : winnerModel?.data?.isEmpty??false
               ? Column(
                 mainAxisAlignment: MainAxisAlignment.center,
                 children: [
                   Align(
                     alignment: Alignment.bottomCenter,
                     child: SvgPicture.asset(
                       ImagePathConstant.noWinnerFound,
                       fit: BoxFit.contain,
                     ),
                   ),
                   sb(35),
                   Text(
                     "No winners found !!",
                     textAlign: TextAlign.center,
                     style: TextThemeFile.black14BoldPoppins(context),
                   ),
                   sb(16)
                 ],
               )
               : SingleChildScrollView(
              controller: scrollController,
              child: Container(
                margin: const EdgeInsets.fromLTRB(16, 8, 16, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text( LocalizationService().getString('megaContestWinner',StringConstant.megaContestWinner),
                      style: TextThemeFile.black16SemiBold(context)),
                    sb(10),
                    ListView.builder(
                            shrinkWrap: true,
                            physics: const ScrollPhysics(),
                            itemCount:  winnerModel?.data?.length,
                            itemBuilder: (context, index) {
                              return CustomWinnerCard(
                                onTapMatchDetails: () {
                                  callNextScreen(
                                      context, AppRoute.megaContestDetailsWinnerPage,
                                      argument: {'matchId': winnerModel?.data?[index].matchId,'sportList':[widget.index]});
                                },
                                sportList: [widget.index],
                                leaderboardData: winnerModel?.data?[index].leaderboardData ?? [],
                                matchType: winnerModel?.data?[index].seriesName ?? "",
                                matchTime: formatDateToIST(
                                    int.parse(winnerModel?.data?[index].startDate ?? '0'),
                                    format: 'dd MMM, hh:mm a'),
                                team1Name: winnerModel?.data?[index].team1?.teamName ?? "",
                                team2Name: winnerModel?.data?[index].team2?.teamName ?? "",
                                team1ShortName: winnerModel?.data?[index].team1?.teamSName ?? "",
                                team2ShortName: winnerModel?.data?[index].team2?.teamSName ?? "",
                                winningAmount: winnerModel?.data?[index].contestDocs?.totalWinnigAmount.toString() ?? "",
                                team1ImageUrl: winnerModel?.data?[index].team1?.image==""?ImagePathConstant.teamDummyImage: winnerModel?.data?[index].team1?.image ??ImagePathConstant.teamDummyImage,
                                team2ImageUrl: winnerModel?.data?[index].team2?.image==""?ImagePathConstant.teamDummyImage: winnerModel?.data?[index].team2?.image ??ImagePathConstant.teamDummyImage ,
                              );
                            }),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
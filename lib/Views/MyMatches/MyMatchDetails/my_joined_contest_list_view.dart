import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_joined_contest_card.dart';
import 'package:fantasy_app/Custom/custom_loader_skeleton.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/contest_model.dart';
import 'package:fantasy_app/Model/joined_match_model.dart';
import 'package:fantasy_app/Model/subscribe_contest_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/all_repo/contest_repo/contest_list_repo.dart';
import 'package:fantasy_app/bloc_files/contest_bloc/mycontest_bloc/my_contest_cubit.dart';
//ignore: must_be_immutable
class MyJoinedContestListView extends StatelessWidget {
  final Function(String contestId) onTap;
  final MatchData matchData;
  final String matchStatus;
    MyJoinedContestListView({super.key, required this.onTap, required this.matchData, required this.matchStatus});
  ContestListRepo contestlistRepo = ContestListRepo();
  MySubscribeContestModel? mySubscribeContestModel;
  int disableContestCount=0;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
  create: (context) => MyContestCubit(contestlistRepo),
  child: BlocListener<MyContestCubit, MyContestState>(
  listener: (context, state) {
    if (state is MyContestFailure) {
      showTopSnackBar(context, state.error, errorToast);
      // showToast(state.error, errorToast);
    }
    if (state is MyContestSucess) {
      mySubscribeContestModel = state.mySucbScribContestModel;
      int enable =mySubscribeContestModel!.data!.where((c) => (c.contest?.status !="Cancelled")).length;

      disableContestCount=(mySubscribeContestModel?.data?.length??0)-enable;
      // if (kDebugMode) {
      //   print('disableContestCount');
      //   print(disableContestCount);
      // }

    }
  },
  child: BlocBuilder<MyContestCubit, MyContestState>(
  builder: (context, state) {
    // if (state is MyContestApiCalling) {
    //   context
    //       .read<MyContestCubit>()
    //       .getJoinedContest(matchData.matchDetails?.matchId ?? '');
    // }
    if (state is MyContestSucess) {
      mySubscribeContestModel = state.mySucbScribContestModel;
      int enable =mySubscribeContestModel!.data!.where((c) => (c.contest?.status !="Cancelled")).length;

      disableContestCount=(mySubscribeContestModel?.data?.length??0)-enable;
      // if (kDebugMode) {
      //   print('disableContestCount');
      //   print(disableContestCount);
      // }

    }
    if(state is MyContestInitial){
      DeveloperModeChecker.checkAndShowDialog(context);
      DeveloperModeChecker.closeDialog(context);
      context
          .read<MyContestCubit>()
          .getJoinedContest(matchData.matchDetails?.matchId ?? '');
      // context.read<MyContestCubit>().callAPI();
      context.read<MyContestCubit>().initializeSocketSubscribeContest(matchData.matchDetails?.matchId ?? '');
    }
    return Container(
      decoration: const BoxDecoration(color: white),
      padding: const EdgeInsets.all(16),
      child:(state is! MyContestLoading && state is! MyContestInitial)
          ?(mySubscribeContestModel?.data?.isNotEmpty ?? false)
          ? Column(
            children: [
              if(disableContestCount >0)...[
                Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  child: InkWell(
                    onTap: (){
                      callNextScreen(context, AppRoute.cancelContest,argument: {'mySubscribeContestModel':mySubscribeContestModel,'count':disableContestCount});
                    },
                    child: Row(
                      children: [
                        SvgPicture.asset(ImagePathConstant.paymentRequestDeclined,colorFilter: const ColorFilter.mode(activeText, BlendMode.srcIn), height: 30,width: 30,),
                        sbw(10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('$disableContestCount ${LocalizationService().getString('contestCancelled',StringConstant.contestCancelled)}',style: TextThemeFile.black14SemiBold(context),),
                              sb(3),
                              Text(LocalizationService().getString('refundProcessed',StringConstant.refundProcessed),style: TextThemeFile.activeText14MediumPoppins(context),)
                            ],
                          ),
                        ),
                        Icon(Icons.arrow_forward_ios,color: black.withOpacity(0.7),)
                      ],
                    ),
                  ),
                )
              ],
              Expanded(
                child: SingleChildScrollView(
                  child: ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: mySubscribeContestModel?.data?.length ?? 0,
                          itemBuilder: (context, index) {
                            return (mySubscribeContestModel?.data?[index].contest?.status !="Cancelled")
                                ? CustomJoinedContestCard(
                              teamData:
                                  mySubscribeContestModel?.data?[index].userTeams ??
                                      [],
                              contestData:
                                  mySubscribeContestModel?.data?[index].contest ??
                                      ContestData(perUserTeams: 0),
                              winningPercentage: mySubscribeContestModel?.data?[index].contest?.winnersPercentage??'0',
                              upToCount: mySubscribeContestModel?.data?[index].contest?.perUserTeams.toString()??'0',
                              wonAmount: (mySubscribeContestModel?.data?[index].contest?.isFlexible??false)
                                  ? (mySubscribeContestModel?.data?[index].contest?.flexTotalWinningAmount.toString()??'0')
                                  : mySubscribeContestModel?.data?[index].contest?.firstWinningAmount??'0',
                              isMatchLive: (matchStatus==StringConstant.live)?true:false,
                              onTap: () {
                                callNextScreen(
                                    context, AppRoute.myMatchDetailsView2Page,
                                    argument: {
                                      'matchData': matchData,
                                      'contestData': mySubscribeContestModel
                                          ?.data?[index].contest,
                                      'matchStatus': matchStatus
                                    });
                              },
                              upcomingMatchData: mySubscribeContestModel?.upcomingMatchData??UpcomingMatchData(),
                              isFlexible: mySubscribeContestModel?.data?[index].contest?.isFlexible??false,
                            )
                                : Container();
                          }),
                ),
              ),
            ],
          )
          :Container(
        margin: const EdgeInsets.fromLTRB(30, 0, 30, 0),
        child: Column(
          children: [
            Expanded(
                flex: 1,
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: SvgPicture.asset(
                    ImagePathConstant.noContestJoin,
                    fit: BoxFit.contain,
                  ),
                )),
            sb(35),
            Expanded(
              child: Column(
                children: [
                  Text(
                    textAlign: TextAlign.center,
                    LocalizationService().getString('noContestJoined',StringConstant.noContestJoined),
                    style: TextThemeFile.activeText12Poppins(context),
                  ),
                  // CustomButton(
                  //     margin: const EdgeInsets.only(top: 20),
                  //     padding: const EdgeInsets.fromLTRB(
                  //         19, 10, 19, 10),
                  //     width: deviceWidth(context) * 0.4,
                  //     title: 'JOIN A CONTEST',
                  //     onPress: () async{
                  //       //tabController?.animateTo(0);
                  //       String? balance =
                  //           await AppPreference.getString(
                  //           StringConstant.balance);
                  //       callNextScreen(context,
                  //           AppRoute.contestTabViewPage,
                  //           argument: {
                  //             'balance': balance,
                  //             'upcomingMatchModel': matchData.matchDetails,
                  //             'index': 0,
                  //           });
                  //     },
                  //     bgColor: green,
                  //     borderRadius: 4,
                  //     textStyle:
                  //     TextThemeFile.white14Bold(context)),
                ],
              ),
            )
          ],
        ),
      ):  CustomLoaderSkeleton(
        padding: EdgeInsets.zero,
        widget: Container(
          // padding: EdgeInsets.all(4),
          height: 150,
          decoration: BoxDecoration(
              border: Border.all(color: arrowBackground,width: 1),
              borderRadius: BorderRadius.circular(8),
              color: white.withOpacity(0.2)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Row(
                  children: [
                    sbw(10),
                    Container(
                      height: 20,
                      width: 100,
                      color: devinderColor,
                    ),
                    Expanded(child: Container()),
                    Container(
                      height: 20,
                      width: 70,
                      decoration: const BoxDecoration(
                        color: devinderColor,
                      ),
                    ),
                    sbw(10),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(
                    left: 12.0, right: 12),
                child: Container(
                  padding: const EdgeInsets.only(
                      top: 1, bottom: 0),
                  decoration: const BoxDecoration(
                      color: devinderColor),
                ),
              ),
              Container(
                margin:const EdgeInsets.only(left: 12,right: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      children: [
                        sb(8),
                        Container(
                          height: 10,
                          width: 70,
                          color: devinderColor,
                        ),
                        sb(2),
                        Container(
                          height: 10,
                          width: 70,
                          color: devinderColor,
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        sb(8),
                        Container(
                          height: 10,
                          width: 70,
                          color: devinderColor,
                        ),
                        sb(2),
                        Container(
                          height: 10,
                          width: 70,
                          color: devinderColor,
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        sb(8),
                        Container(
                          height: 10,
                          width: 70,
                          color: devinderColor,
                        ),
                        sb(2),
                        Container(
                          height: 10,
                          width: 70,
                          color: devinderColor,
                        ),
                      ],
                    )
                  ],
                ),
              ),
              sb(8),
              Container(
                  height: 25,
                  decoration: const BoxDecoration(
                    color: devinderColor,
                  )),
              Container(
                padding:const EdgeInsets.only(top: 16,bottom: 15,right: 12,left: 12),
                color:devinderColor.withOpacity(0.5),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                    Container(
                      height: 20,
                      width: 70,
                      color: devinderColor,
                    ),
                    Container(
                      height: 15,
                      width: 20,
                      color: devinderColor,
                    ),
                    Container(
                      height: 15,
                      width: 20,
                      color: devinderColor,
                    ),Container(
                      height: 15,
                      width: 20,
                      color: devinderColor,
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
        listLength: 10),
    );
  },
),
),
);
  }
}

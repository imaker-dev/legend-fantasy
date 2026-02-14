import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/custom_join_contest_bottom_sheet.dart';
import 'package:fantasy_app/Custom/custom_timer.dart';
import 'package:fantasy_app/Custom/edit_field_with_suffix_icon.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/contest_model.dart';
import 'package:fantasy_app/Model/team_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Views/Contest/contest_tab_view.dart';
import 'package:fantasy_app/Views/CreateTeam/create_team.dart';
import 'package:fantasy_app/Views/CreateTeam/select_team_view.dart';
import 'package:fantasy_app/all_repo/contest_repo/contest_list_repo.dart';
import 'package:fantasy_app/bloc_files/contest_bloc/contestlist_bloc/contestlist_cubit.dart';
//ignore: must_be_immutable
class ContestInviteCodeView extends StatelessWidget {
  final UpcomingMatchData upcomingMatchData;
    ContestInviteCodeView({super.key, required this.upcomingMatchData});

  final inviteCodeController = TextEditingController();
  ContestListRepo contestlistRepo = ContestListRepo();
  TeamModel? teamModel;
  int userCreatedTeamCount=0;

  joinContestBottomSheet(BuildContext parentContext,ContestlistState state, String amount,
      String contestId, List<String> teamId, String matchId) {
    showModalBottomSheet(
      context: parentContext,
      backgroundColor: transparent,
      constraints: const BoxConstraints(maxWidth: double.infinity),
      builder: (context) {
        return CustomJoinContestBottomSheet(
            amount: int.parse(amount) * teamId.length,
            payableAmount: int.parse(amount) * teamId.length,
            discount: '0',
            joinTap: () async {
             String? balance = await AppPreference.getString(StringConstant.balance);
               if(double.parse(balance??'0') > double.parse(amount) * teamId.length){
                 parentContext
                     .read<ContestlistCubit>()
                     .joinContest(teamId, contestId, amount, matchId,'0');
               }
               else{
                 callNextScreenThen(context,AppRoute.addCashViewPage , (then){
                   if(then != null){
                     balance=then.toString();
                     // setState(() {});
                   }
                 },argument: {'from':'', });
               }

            },


        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ContestlistCubit(contestlistRepo),
      child: BlocListener<ContestlistCubit, ContestlistState>(
        listener: (context, state) {
          if(state is ContestlistApiCalling){
            context.read<ContestlistCubit>().checkTeamList(ContestModel(),upcomingMatchData.matchId??'');
          }
          if(state is ContestlistSucess) {
            if (state.contestModel.data?.isEmpty ?? true) {
              teamModel = state.teamModel;
              userCreatedTeamCount = teamModel?.data?.length ?? 0;
            }else{
              ContestData contestData=state.contestModel.data?.first.data?.first??ContestData(perUserTeams: 0);
              
              if(userCreatedTeamCount > 0){
                if(userCreatedTeamCount > 1){
                  if(checkJoinVisible(contestData.sId??'',contestData.perUserTeams,teamModel?.data??[])){
                    Navigator.of(context).push(MaterialPageRoute(
                        builder: (context) =>
                            SelectTeamView(upcomingMatchData: upcomingMatchData,
                                contestData: contestData,
                                isMultipleTeam: contestData.perUserTeams > 1
                                    ? true
                                    : false,
                                isFromPrivate: true))).then((onValue){
                      //print(onValue);
                      if(onValue['teamIds'] != null){
                        joinContestBottomSheet(
                            context,state,
                            contestData.entryFee ?? '',
                            contestData.sId ?? '',
                            onValue['teamIds'],
                            upcomingMatchData.matchId ?? '');
                      }

                    });
                  }else{
                    showTopSnackBar(context, state.contestModel.message??'', errorToast);
                  }

                }else{
                  if(userCreatedTeamCount==1){
                    if(teamModel?.data?.first.contestId?.any((con)=> con==contestData.sId)??false){
                      if(contestData.perUserTeams>1){
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => CreateTeam(
                                    contestId: contestData.sId ?? "",
                                    teamId: '',
                                    amount: int.parse(contestData.entryFee ?? "0"),
                                    upcomingMatchData: upcomingMatchData,
                                    mode: 'add',
                                    isFromPrivateContest: true))).then((onValue) {
                          //print(onValue);
                          if (onValue['teamIds'] != null) {
                            joinContestBottomSheet(
                                context,state,
                                contestData.entryFee ?? '',
                                contestData.sId ?? '',
                                onValue['teamIds'],
                                upcomingMatchData.matchId ?? '');
                          }else{
                            //print(onValue);
                          }
                        });
                      }else{
                        //print('1132321');
                        showTopSnackBar(context, state.contestModel.message??'', errorToast);
                      }
                    }else{
                      joinContestBottomSheet(
                          context,state,
                          contestData.entryFee ?? '',
                          contestData.sId ?? '',
                          [teamModel?.data?.first.sId??''],
                          upcomingMatchData.matchId ?? '');
                    }
                  }

                  /* Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(
                          builder: (context) => ContestTabView(
                            index: 0,
                            upcomingMatchModel: widget.upcomingMatchData,
                            isOpenJoinContest: true,
                            contestId: contestData.sId,
                            contestEntryAmount: contestData.entryFee.toString(),
                            teamIds: [teamModel?.data?.first.sId??''],
                          )),
                          (Route<dynamic> route) => route.isFirst);*/
                }
              }
              else{
                /*callNextScreen(context,
                    AppRoute.createTeamTabPage,
                    argument: {
                      'contestId': contestData.sId,
                      'amount': int.parse(contestData
                          .entryFee ??
                          "0"),
                      'teamId': '',
                      'upcomingmatchModel': upcomingMatchData,
                      'mode': 'add'
                    });*/
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => CreateTeam(
                            contestId: contestData.sId ?? "",
                            teamId: '',
                            amount: int.parse(contestData.entryFee ?? "0"),
                            upcomingMatchData: upcomingMatchData,
                            mode: 'add',
                            isFromPrivateContest: true))).then((onValue) {
                  //print(onValue);
                  if (onValue != null && onValue['teamIds'] != null) {
                    joinContestBottomSheet(
                        context,state,
                        contestData.entryFee ?? '',
                        contestData.sId ?? '',
                        onValue['teamIds'],
                        upcomingMatchData.matchId ?? '');
                  }else{
                    //print(onValue);
                  }
                });
              }
            }
          }
          if(state is ContestListJoinContestSucess){
            showTopSnackBar(context, state.commonModel.message ?? '', sucessToast);
            // showToast(state.commonModel.message ?? '', sucessToast);
            AppPreference.setString(
                StringConstant.balance, state.commonModel.balance.toString());
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(
                builder: (context) => ContestTabView(
                  index: 0,
                  upcomingMatchModel: upcomingMatchData,
                  isOpenJoinContest: false,
                  //  balance: state.commonModel.balance.toString(),
                ),
              ),
                  (Route<dynamic> route) => route.isFirst,
            );
          }
          if(state is ContestlistFailure){
            showTopSnackBar(context, state.error, errorToast);
          }
        },
        child: BlocBuilder<ContestlistCubit, ContestlistState>(
          builder: (context, state) {
            if(state is ContestlistInitial){
              DeveloperModeChecker.checkAndShowDialog(context);
              DeveloperModeChecker.closeDialog(context);
              context.read<ContestlistCubit>().initialApiCall();
            }
            return Scaffold(
              backgroundColor: inviteBackground,
              appBar: PreferredSize(
                  preferredSize: const Size.fromHeight(55),
                  child: GradientAppBar(title: '',titleWidget: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(LocalizationService().getString('inviteCode',StringConstant.inviteCode),style: TextThemeFile.white18BoldKunnari(context),),
                      CustomTimer(startDate: upcomingMatchData.startDate??'0', textStyle:  TextThemeFile.white14BoldKunnari(context))
                    ],
                  ),)),
              body: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text( LocalizationService().getString('inviteCodeDescription',StringConstant.inviteCodeDescription),
                      style: TextThemeFile.activeText12Poppins(context),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                        border: Border.all(color: myMatchCardBg, width: 2),
                        borderRadius: BorderRadius.circular(8)),
                    margin: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                    child: EditFieldWithSuffixIcon(
                        initialText:LocalizationService().getString('inviteCode',StringConstant.inviteCode),
                        labelText:'000000',
                        controller: inviteCodeController,
                    onOutSideTap: (v){
                      FocusScope.of(context).unfocus();
                    },),
                  ),
                  CustomButton(
                    title:LocalizationService().getString('joinContest',StringConstant.joinContest).toUpperCase(),
                    onPress: () {
                      if(inviteCodeController.text.isNotEmpty){
                          context.read<ContestlistCubit>().getPrivateContest(inviteCodeController.text,upcomingMatchData.matchId??'');
                      }
                    },
                    padding: EdgeInsets.zero,
                    margin: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                    bgColor: textColor,
                    height: 41,
                    width: deviceWidth(context),
                    borderRadius: 68,
                    textStyle: TextThemeFile.white12BoldPoppins(context),
                  )
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

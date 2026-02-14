import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/custom_join_contest_bottom_sheet.dart';
import 'package:fantasy_app/Custom/custom_loader_skeleton.dart';
import 'package:fantasy_app/Custom/custom_timer.dart';
import 'package:fantasy_app/Custom/edit_field_with_suffix_icon.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/contest_model.dart';
import 'package:fantasy_app/Model/private_contest_prizepool_model.dart';
import 'package:fantasy_app/Model/team_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Views/CreateTeam/create_team.dart';
import 'package:fantasy_app/Views/CreateTeam/select_team_view.dart';
import 'package:fantasy_app/Views/Wallet/add_cash_view.dart';
import 'package:fantasy_app/all_repo/contest_repo/contest_list_repo.dart';
import 'package:fantasy_app/bloc_files/contest_bloc/contestlist_bloc/contestlist_cubit.dart';
import 'package:fantasy_app/main.dart';

class CreateContestView extends StatefulWidget {
  final int from;
  final String? challengeUserId;
  final String? groupChatId;
  final UpcomingMatchData upcomingMatchData;

  const CreateContestView({super.key, required this.upcomingMatchData, required this.from,   this.challengeUserId, this.groupChatId});

  @override
  State<CreateContestView> createState() => _CreateContestViewState();
}

class _CreateContestViewState extends State<CreateContestView> with SingleTickerProviderStateMixin{
  bool isContestEditing = false;
  bool isEntryFeeEditing = false;
  bool isSpotsEditing = false;
  bool isWinnersEditing = false;
  final TextEditingController contestNameController = TextEditingController();
  final TextEditingController entryFeeController = TextEditingController();
  final TextEditingController spotsController = TextEditingController();
  final TextEditingController winnersController = TextEditingController();
  final FocusNode contestNameFocusNode = FocusNode();
  final FocusNode entryFeeFocusNode = FocusNode();
  final FocusNode spotsFocusNode = FocusNode();
  final FocusNode winnersFocusNode = FocusNode();

  String? balance;
  ContestListRepo contestlistRepo = ContestListRepo();
  bool isExpand=false;
  String selectWinnerCount='';
  int selectWinnerIndex=0;
  String contestType="1";
  bool contestTypeVisible=false;
  PrivateContestPrizePoolModel? prPrizePoolModel;
  String entryError="";
  String spotError="";
  int prizePoollength=0;
  TeamModel? teamModel;
  int userCreatedTeamCount=0;
  ContestData contestData=ContestData(perUserTeams: 0);
  @override
  void dispose() {
    super.dispose();
    contestNameFocusNode.dispose();
    entryFeeFocusNode.dispose();
    spotsFocusNode.dispose();
    //winnersFocusNode.dispose();
  }

  @override
  void initState() {
    DeveloperModeChecker.checkAndShowDialog(context);
    DeveloperModeChecker.closeDialog(context);
    getData();
    contestNameController.text = "Contest by $userTeamName";
    spotsController.text="2";
    entryFeeController.text="10";
    super.initState();
  }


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
              String? balance = await AppPreference.getString(
                  StringConstant.balance);
              if (double.parse(balance ?? '0') >= double.parse(amount) * teamId.length) {
                parentContext
                    .read<ContestlistCubit>()
                    .joinContest(teamId, contestId, amount, matchId,'0');
              }else{
                Navigator.of(context).push(
                  MaterialPageRoute(
                      builder: (context) => AddCashView(from:"contestDetail",amountContest: amount,)),
                ).then((onValue){
                   getData();
                });
              }
            },  );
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
            context.read<ContestlistCubit>().checkTeamList(ContestModel(),widget.upcomingMatchData.matchId??'');
          }
          if(state is ContestPrizePoolSucess){
            selectWinnerIndex=0;
            prPrizePoolModel=state.privateContestPrizePoolModel;
            prizePoollength=prPrizePoolModel?.data?.first.prizepoolDistribution?.distribution?.length??0;
            selectWinnerCount=prPrizePoolModel?.data?[selectWinnerIndex].numberOfWinners.toString()??'0';

          }
          if(state is ContestlistSucess){
            if(state.contestModel.data?.isEmpty??true){
              teamModel=state.teamModel;
              userCreatedTeamCount=teamModel?.data?.length??0;
              context.read<ContestlistCubit>().getPrivateContestPricePool(widget.upcomingMatchData.matchId??'',entryFeeController.text, spotsController.text);
            }else{
                contestData=state.contestModel.data?.first.data?.first??ContestData(perUserTeams: 0);
              if(userCreatedTeamCount>0){
                if(userCreatedTeamCount>=2){
                  Navigator.of(context).push(MaterialPageRoute(
                      builder: (context) =>
                          SelectTeamView(upcomingMatchData: widget
                              .upcomingMatchData,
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
                                      widget.upcomingMatchData.matchId ?? '');
                                }

                  });
                  /*callNextScreenWithEnd(
                      context, AppRoute.selectTeam,
                      argument: {
                        'upcomingMatchData': widget
                            .upcomingMatchData,
                        'contestData': contestData,
                        'isMultipleTeam': contestData.perUserTeams > 1
                            ? true
                            : false,'isFromPrivate':true
                      });*/
                }else{
                  joinContestBottomSheet(
                      context,state,
                      contestData.entryFee ?? '',
                      contestData.sId ?? '',
                      [teamModel?.data?.first.sId??''],
                      widget.upcomingMatchData.matchId ?? '');

                }
              }else{
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => CreateTeam(
                            contestId: contestData.sId ?? "",
                            teamId: '',
                            amount: int.parse(contestData.entryFee ?? "0"),
                            upcomingMatchData: widget.upcomingMatchData,
                            mode: 'add',
                            isFromPrivateContest: true))).then((onValue) {
                  //print(onValue);
                              if (onValue != null && onValue['teamIds'] != null) {
                    joinContestBottomSheet(
                        context,state,
                        contestData.entryFee ?? '',
                        contestData.sId ?? '',
                        onValue['teamIds'],
                        widget.upcomingMatchData.matchId ?? '');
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
            if(widget.from==1){
              callNextScreenWithEnd(context, AppRoute.privateContestShare,argument: {'contestData':contestData,'upcomingMatchData':widget.upcomingMatchData,'from':''});
            }else{
              //print(contestData.contestCode);
              if(widget.from ==2 && widget.groupChatId == null){
                context.read<ContestlistCubit>().notifyContestChallenge(contestData.contestCode??'',widget.challengeUserId??'');
              }else if(widget.from ==2 && widget.groupChatId != null){
                context.read<ContestlistCubit>().notifyGroupContestChallenge(contestData.contestCode??'',widget.groupChatId??'');
              }
            }
          }
          if(state is ContestChallengeNotifySucess){
            //showTopSnackBar(context, 'challenge sucess', sucessToast);
            pop(context);pop(context);pop(context);
          }
          if(state is ContestlistFailure){
            //print(state.error);
          }
        },
        child: BlocBuilder<ContestlistCubit, ContestlistState>(
          builder: (context, state) {
            if(state is ContestlistInitial){
              context.read<ContestlistCubit>().initialApiCall();
            }
            return WillPopScope(
              onWillPop: () async{
                if(widget.from==1){
                  pop(context);
                 /* Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(
                          builder: (context) => ContestTabView(
                            index: 0,
                            upcomingMatchModel: widget.upcomingMatchData,
                            isOpenJoinContest: false,
                          )),
                          (Route<dynamic> route) => route.isFirst);*/
                }else{
                  pop(context);
                }
                // callNextScreenWithEnd(context, AppRoute.contestTabViewPage, argument: {'index': 0,'upcomingMatchModel':widget.upcomingMatchData,'isOpenJoinContest':false});
                return false;
              },
              child: Scaffold(
                backgroundColor: bodyBg,
                appBar: PreferredSize(
                    preferredSize: const Size.fromHeight(65),
                    child: GradientAppBar(
                      title: '',
                      onTap: (){
                        if(widget.from==1){
                          pop(context);
                          /*Navigator.of(context).pushAndRemoveUntil(
                              MaterialPageRoute(
                                  builder: (context) => ContestTabView(
                                    index: 0,
                                    upcomingMatchModel: widget.upcomingMatchData,
                                    isOpenJoinContest: false,
                                  )),
                                  (Route<dynamic> route) => route.isFirst);*/
                        }else{
                          pop(context);
                        }

                        // callNextScreenWithEnd(context, AppRoute.contestTabViewPage, argument: {'index': 0,'upcomingMatchModel':widget.upcomingMatchData,'isOpenJoinContest':false});
                      },
                      titleSpacing: 5,
                      titleWidget: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          RichText(
                            maxLines: 1,
                              text: TextSpan(children: [
                            TextSpan(
                              text:
                                  widget.upcomingMatchData.team1?.teamSName ?? '',
                              style: TextThemeFile.white18BoldKunnari(context),
                            ),
                            TextSpan(
                              text: ' vs ',
                              style: TextThemeFile.white14BoldKunnari(context),
                            ),
                            TextSpan(
                              text:
                                  widget.upcomingMatchData.team2?.teamSName ?? '',
                              style: TextThemeFile.white18BoldKunnari(context),
                            ),
                          ])),
                          CustomTimer(
                              isShowDeadlineBottomSheet: true,
                              startDate:
                                  widget.upcomingMatchData.startDate ?? '0',
                              textStyle:
                                  TextThemeFile.white14BoldKunnari(context)),
                        ],
                      ),
                      actions: [
                        GestureDetector(
                          onTap: () async {
                              callNextScreenThen(context, AppRoute.addCashViewPage,(then){
                                getData();
                              });
                          },
                          child: Container(
                            margin: const EdgeInsets.only(right: 16),
                            padding: const EdgeInsets.fromLTRB(8, 5, 8, 5),
                            decoration: BoxDecoration(
                              color: white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Row(
                              children: <Widget>[
                                SvgPicture.asset(ImagePathConstant.walletIcon),
                                sbw(4),
                                RichText(
                                    text: TextSpan(
                                        children: [
                                          TextSpan(
                                              text:StringConstant.rupeesTitle.trim(),
                                              style: TextThemeFile.white14Bold(context)
                                          ),
                                          TextSpan(text: formatToIndianCurrencyShort(balance??'0'),
                                              style: TextThemeFile.white14BoldKunnari(context))
                                        ]
                                    )),
                                Container(
                                  margin: const EdgeInsets.only(left: 5),
                                  decoration: BoxDecoration(
                                      color: activeText,
                                      borderRadius: BorderRadius.circular(20)),
                                  child: const Icon(
                                    Icons.add,
                                    color: white,
                                    size: 20,
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                        //sbw(10)
                      ],
                    )),
                body: SafeArea(
                  child: LayoutBuilder(builder:
                      (BuildContext context, BoxConstraints constraints) {
                    return ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: IntrinsicHeight(
                        child: Container(
                          margin: const EdgeInsets.only(top: 10),
                          child: Column(
                            children: [
                              Expanded(child: SingleChildScrollView(
                                child: Column(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.fromLTRB(6, 5, 6, 0),
                                      decoration: BoxDecoration(
                                          border: Border(
                                              bottom: BorderSide(
                                                  color: arrowBackground, width: 2))),
                                      child: EditFieldWithSuffixIcon(
                                        initialText: LocalizationService().getString('contestName',StringConstant.contestName),
                                        labelText:LocalizationService().getString('contestName',StringConstant.contestName),
                                        controller: contestNameController,
                                        cardBgColor: transparent,
                                        focusNode: contestNameFocusNode,
                                      ),
                                    ),
                                    Container(
                                      margin:const EdgeInsets.fromLTRB(16, 16, 16, 8),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: Focus(
                                              child: TextFormField(
                                                style: TextThemeFile.black16SemiBold(context),
                                                controller: entryFeeController,
                                                keyboardType: TextInputType.number,
                                                maxLength: 6,
                                                inputFormatters: [
                                                  FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
                                                ],
                                                decoration: InputDecoration(
                                                  prefixText: 'Entry ',
                                                  counterText: " ",
                                                  errorText: entryError == ''?null:entryError
                                                ),
                                                onChanged: (String? val){
                                                  //print('onChan EntryFee');
                                                  if(val != null && val.isNotEmpty){
                                                    if(int.parse(val)<=4 && int.parse(entryFeeController.text) != 0){
                                                      entryError='Min${StringConstant.rupeesTitle}5';
                                                      setState(() {
                                                        prPrizePoolModel=PrivateContestPrizePoolModel();
                                                      });
                                                    }else if(int.parse(val)>10000){
                                                      entryError='Max${StringConstant.rupeesTitle}10000';
                                                      setState(() {
                                                        prPrizePoolModel=PrivateContestPrizePoolModel();
                                                      });
                                                    }else{
                                                      entryError='';
                                                      if(entryFeeController.text.isNotEmpty && spotsController.text.isNotEmpty){
                                                        context.read<ContestlistCubit>().initialApiCall();
                                                      }else{
                                                      }
                                                    }
                                                  }else{
                                                    setState(() {
                                                      entryFeeController.text='0';
                                                      entryError='';
                                                      context.read<ContestlistCubit>().initialApiCall();
                                                    });
                                                  }
                                                },

                                              ),
                                            ),
                                          ),
                                          sbw(15),
                                          Expanded(
                                            child: (widget.from==1 || (widget.from==2 && widget.groupChatId != null))?Focus(
                                              /*onKeyEvent: (node,event){
                                               if(event.logicalKey==LogicalKeyboardKey.backspace){
                                                 return
                                               }
                                                return KeyEventResult.handled;
                                              },*/
                                              child: TextFormField(
                                                style: TextThemeFile.black16SemiBold(context),
                                                controller: spotsController,
                                                keyboardType: TextInputType.number,
                                                maxLength: 6,
                                                inputFormatters: [
                                                  FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
                                                ],
                                                decoration: InputDecoration(
                                                  prefixText: 'Spots ',
                                                  counterText: " ",
                                                  errorText: spotError == ''?null:spotError
                                                ),
                                                onChanged: (String? val){
                                                  //print('000000000');
                                                  if(val != null && val.isNotEmpty){
                                                     if(int.parse(val)>20000){
                                                      spotError='Max 20000';
                                                      setState(() {
                                                        prPrizePoolModel=PrivateContestPrizePoolModel();
                                                      });
                                                    }else{
                                                      spotError='';
                                                      try{
                                                        int spot=int.parse(val);
                                                        if(spot>10){
                                                          contestTypeVisible=true;
                                                          if(entryFeeController.text.isNotEmpty && spotsController.text.isNotEmpty){
                                                            context.read<ContestlistCubit>().initialApiCall();
                                                          }
                                                        }else{
                                                          contestTypeVisible=false;
                                                          if(entryFeeController.text.isNotEmpty && spotsController.text.isNotEmpty){
                                                            context.read<ContestlistCubit>().initialApiCall();
                                                          }
                                                        }
                                                      }catch(e){
                                                        contestTypeVisible=false;
                                                        setState(() {});
                                                      }
                                                    }
                                                  }else{
                                                    setState(() {
                                                      contestTypeVisible=false;
                                                      prPrizePoolModel=PrivateContestPrizePoolModel();
                                                    });
                                                  }
                                                },
                                              
                                              ),
                                            ):Container(),
                                          ),
                                        ],
                                      ),
                                    ),
                                    /*Container(
                                      //width: deviceWidth(context) *.5,
                                      margin:
                                      const EdgeInsets.fromLTRB(16, 16, 16, 10),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          EditFieldWithSuffixIcon(
                                            initialText: StringConstant.spots,
                                            labelText: StringConstant.spots,
                                            controller: spotsController,
                                            keyboardType: TextInputType.number,
                                            cardWidth: deviceWidth(context) * .43,
                                            focusNode: spotsFocusNode,
                                            inputFormatters: [
                                              FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
                                            ],
                                            onChange: (String? val){
                                              try{
                                                int spot=int.parse(val??'0');
                                                if(spot>10){
                                                  contestTypeVisible=true;
                                                  if(entryFeeController.text.isNotEmpty && spotsController.text.isNotEmpty){
                                                    context.read<ContestlistCubit>().initialApiCall();
                                                  }
                                                }
                                              }catch(e){
                                                contestTypeVisible=false;
                                                setState(() {

                                                });
                                              }

                                            },
                                          ),

                                        ],
                                      ),
                                    ),*/
                                    if(contestTypeVisible)Container(
                                      margin:const EdgeInsets.only(bottom: 10),
                                      child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        InkWell(
                                          overlayColor: WidgetStateColor.transparent,
                                          onTap: (){
                                            contestType="1";
                                            setState(() {

                                            });
                                          },
                                          child: Container(
                                            padding:const EdgeInsets.only(top: 5,bottom: 5,right: 10,left: 10),
                                            decoration: BoxDecoration(
                                              color:contestType=="1"? lightGreen.withOpacity(0.1):transparent,
                                              border: Border.all(color:contestType=="1"? darkGreen.withOpacity(0.8): activeText.withOpacity(0.5),width: 1),borderRadius: BorderRadius.circular(12)
                                            ),
                                            child: Text(LocalizationService().getString('contestTypeFilter1',StringConstant.contestTypeFilter1),style:contestType=="1"? TextThemeFile.darkGreen12SemiBoldPoppins(context) : TextThemeFile.black12(context),),
                                          ),
                                        ),
                                        sbw(15),
                                        InkWell(
                                          overlayColor: WidgetStateColor.transparent,
                                          onTap: (){
                                            contestType="2";
                                            setState(() {

                                            });
                                          },
                                          child: Container(
                                            padding:const EdgeInsets.only(top: 5,bottom: 5,right: 10,left: 10),
                                            decoration: BoxDecoration(
                                                color:contestType=="2"? lightGreen.withOpacity(0.1):transparent,
                                                border: Border.all(color:contestType=="2"? darkGreen.withOpacity(0.8): activeText.withOpacity(0.5),width: 1),borderRadius: BorderRadius.circular(12)
                                            ),
                                            child: Text(LocalizationService().getString('contestTypeFilter2',StringConstant.contestTypeFilter2),style:contestType=="2"? TextThemeFile.darkGreen12SemiBoldPoppins(context) : TextThemeFile.black12(context),),
                                          ),
                                        ),
                                      ],
                                    ),),
                                    (state is ContestlistLoading)
                                        ? CustomLoaderSkeleton(
                                            padding: EdgeInsets.zero,
                                            widget: Container(
                                              width: deviceWidth(context),
                                              decoration: BoxDecoration(
                                                  color: dividerColor
                                                      .withOpacity(0.5),
                                                  border:const Border(
                                                    bottom: BorderSide(
                                                        color: dividerColor,
                                                        width: 1),
                                                  )),
                                              height: 80,
                                              child: Row(
                                                children: [
                                                  Expanded(child: Container(
                                                    padding:const EdgeInsets.only(left: 16,top: 10),
                                                    child: Column(
                                                      crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                      children: [
                                                        Container(
                                                          height: 20,width: 100,
                                                          color: devinderColor.withOpacity(0.8),
                                                        ),sb(10),
                                                        Container(
                                                          height: 20,width: 70,
                                                          color: devinderColor.withOpacity(0.8),
                                                        ),
                                                      ],
                                                    ),
                                                  )),
                                                  Expanded(child: Container(
                                                    padding:const EdgeInsets.only(left: 16,top: 10),
                                                    child: Column(
                                                      crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                      children: [
                                                        Container(
                                                          height: 20,width: 100,
                                                          color: devinderColor.withOpacity(0.8),
                                                        ),sb(10),
                                                        Container(
                                                          height: 20,width: 70,
                                                          color: devinderColor.withOpacity(0.8),
                                                        ),
                                                      ],
                                                    ),
                                                  ))
                                                ],
                                              ),
                                            ),
                                            listLength: 1)
                                        : Container(
                                      decoration:const BoxDecoration(
                                          color: inviteBackClick,
                                        border: Border(bottom: BorderSide(color: dividerColor,width: 1))
                                      ),
                                      child: Row(
                                        children: [
                                          Expanded(
                                              child: Container(
                                                padding:const EdgeInsets.only(left: 16,top: 10,bottom: 10),
                                                child: Column(
                                                  crossAxisAlignment:
                                                  CrossAxisAlignment.start, children: [
                                                  Text( LocalizationService().getString('maxPricePool',StringConstant.maxPricePool),
                                                    style: TextThemeFile
                                                        .black10PoppinsRegular(context),
                                                  ),
                                                  sb(8),
                                                  Row(
                                                    mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                    children: [
                                                      Image.asset(
                                                          ImagePathConstant.goldCoin),
                                                      sbw(3),
                                                      FittedBox(
                                                        child: Text(
                                                        (prPrizePoolModel?.data?.isNotEmpty??false) ? '${StringConstant.rupeesTitle}${prPrizePoolModel?.prizePool.toString()}' :(entryFeeController.text.isNotEmpty && int.parse(entryFeeController.text) == 0) ? '0' : '-',
                                                          style:
                                                          TextThemeFile.black16SemiBold(
                                                              context),
                                                        ),
                                                      ),
                                                      sbw(3),
                                                    ],
                                                  )
                                                ],
                                                ),
                                              )),
                                          if((prPrizePoolModel?.data?.isNotEmpty??false) && entryFeeController.text.isNotEmpty && int.parse(entryFeeController.text) != 0  && (widget.from ==1 || (widget.from==2 && widget.groupChatId != null)))...[
                                            Container(
                                              width: 3,
                                              height: 65,
                                              color: dividerColor,
                                            ),
                                            Expanded(
                                                child: Container(
                                                  padding: const EdgeInsets.only(left: 16),
                                                  child: Row(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      Expanded(
                                                        child: Column(
                                                          crossAxisAlignment:
                                                          CrossAxisAlignment.start,
                                                          children: [
                                                            Row(
                                                              children: [
                                                                Expanded(
                                                                  child: Text( LocalizationService().getString('noOfWinners',StringConstant.noOfWinners),
                                                                    style: TextThemeFile
                                                                        .black10PoppinsRegular(context),
                                                                  ),
                                                                ),

                                                              ],
                                                            ),
                                                            sb(8),
                                                            FittedBox(
                                                              child: RichText(text: TextSpan(
                                                                  children: [
                                                                    TextSpan(
                                                                        text: prPrizePoolModel?.data?.first.numberOfWinners.toString()??'0',
                                                                        style: TextThemeFile.black16SemiBold(
                                                                            context)
                                                                    ),
                                                                    prizePoollength>0?TextSpan(
                                                                        text: ' (1st Price - ${StringConstant.rupeesTitle}${prPrizePoolModel?.data?.first.prizepoolDistribution?.distribution?.first.amountPerParticipant.toString()})',
                                                                        style: TextThemeFile.black12Bold(context) ):const TextSpan(text: '')
                                                                  ]
                                                              )),
                                                            ),

                                                          ],
                                                        ),
                                                      ),
                                                      InkWell(onTap: (){
                                                        if(isExpand){
                                                          isExpand=false;
                                                        }else{
                                                          isExpand=true;
                                                        }
                                                        setState(() {

                                                        });
                                                      },child: Container(
                                                        padding:const EdgeInsets.only(left: 5,right: 5),
                                                        decoration:const BoxDecoration(
                                                            color: white,
                                                            borderRadius: BorderRadius.only(topLeft: Radius.circular(8),bottomLeft: Radius.circular(8))
                                                        ),
                                                        child: Icon(isExpand?Icons.expand_less:Icons.expand_more),
                                                      ))
                                                    ],
                                                  ),
                                                )),
                                          ]

                                        ],
                                      ),
                                    ),
                                    Material(
                                      color: Colors.transparent,
                                      child: AnimatedSize(
                                        duration: const Duration(milliseconds: 300),
                                        reverseDuration:const Duration(milliseconds: 500),
                                        child:Column(
                                          children:
                                        isExpand ? [
                                            Container(
                                              width: deviceWidth(context),
                                              padding:const EdgeInsets.only(top: 16,bottom: 16,left: 16),
                                              decoration: BoxDecoration(
                                                  gradient: LinearGradient(colors: [inviteBackClick,Colors.white.withOpacity(0.1)],begin: Alignment.topCenter,end: Alignment.bottomCenter)
                                              ),
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(LocalizationService().getString('selectNumberOfWinners',StringConstant.selectNumberOfWinners),style: TextThemeFile.black16SemiBoldPoppins(context),),
                                                  Padding(
                                                    padding: const EdgeInsets.only(left: 0.0,top: 16),
                                                    child: SingleChildScrollView(
                                                      scrollDirection: Axis.horizontal,
                                                      child: Row(children: List.generate(prPrizePoolModel?.data?.length??0, (index){
                                                        bool isSelected=false;
                                                        if(selectWinnerIndex==index){
                                                          selectWinnerCount=prPrizePoolModel?.data?[index].numberOfWinners.toString()??'0';
                                                          isSelected=true;

                                                        }
                                                        return InkWell(
                                                          overlayColor: WidgetStateColor.transparent,
                                                          onTap: (){
                                                            selectWinnerIndex=index;
                                                            selectWinnerCount=prPrizePoolModel?.data?[index].numberOfWinners.toString()??'0';
                                                            setState(() {

                                                            });
                                                          },
                                                          child: Container(
                                                            padding:const EdgeInsets.only(left: 16,right: 16,top: 8,bottom: 8),
                                                            margin:const EdgeInsets.only(right: 10),
                                                            decoration: BoxDecoration(
                                                                color: isSelected ? black : white ,
                                                                borderRadius: BorderRadius.circular(30),
                                                                border: Border.all(color: activeText.withOpacity(0.5),width: 1)
                                                            ),
                                                            child: Text('${prPrizePoolModel?.data?[index].numberOfWinners.toString()}',style:isSelected ? TextThemeFile.white12Medium(context) : TextThemeFile.black12(context),),
                                                          ),
                                                        );
                                                      }),),
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ),
                                            Container(
                                              margin:const EdgeInsets.only(left: 16,right: 16,bottom: 10),
                                              padding:const EdgeInsets.fromLTRB(0, 10, 0, 0),
                                              decoration: BoxDecoration(
                                                border: Border.all(color: arrowBackground,width: 1),
                                                borderRadius: BorderRadius.circular(8),
                                              ),
                                              child: Column(
                                                children: [
                                                  Container(
                                                    padding: const EdgeInsets.only(left: 8,right: 8,bottom: 10),
                                                    child: Row(
                                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                      children: [
                                                        Text(LocalizationService().getString('rank',StringConstant.rank),style: TextThemeFile.activeText10Poppins(context),),
                                                        Text(LocalizationService().getString('maxWinnings',StringConstant.maxWinnings),style: TextThemeFile.activeText10Poppins(context),)
                                                      ],
                                                    ),
                                                  ),
                                                  ListView.builder(
                                                      shrinkWrap: true,
                                                      physics:const NeverScrollableScrollPhysics(),
                                                      itemCount: prPrizePoolModel?.data?[selectWinnerIndex].prizepoolDistribution?.distribution?.length??0,
                                                      itemBuilder: (context,index){
                                                        return Container(
                                                          padding:const EdgeInsets.fromLTRB(0, 10, 0, 10),
                                                          decoration: BoxDecoration(
                                                              border:Border(top: BorderSide(color: arrowBackground,width: 1))
                                                          ),
                                                          child: Container(
                                                            padding: const EdgeInsets.only(left: 8,right: 8),
                                                            child: Row(
                                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                              children: [
                                                                RichText(text: TextSpan(children: [
                                                                  TextSpan(text: '# ',style: TextThemeFile.activeText12MediumPoppins(context)),
                                                                  TextSpan(text: '${prPrizePoolModel?.data?[selectWinnerIndex].prizepoolDistribution?.distribution?[index].range}',style: TextThemeFile.black12Medium(context)),
                                                                ])),
                                                                RichText(text: TextSpan(children: [
                                                                  TextSpan(text: StringConstant.rupeesTitle,style: TextThemeFile.black12SemiBold(context)),
                                                                  TextSpan(text: '${prPrizePoolModel?.data?[selectWinnerIndex].prizepoolDistribution?.distribution?[index].amountPerParticipant}',style: TextThemeFile.black12SemiBoldPoppins(context)),
                                                                ])),
                                                                //Text('${StringConstant.rupeesTitle}${index*10}',style: TextThemeFile.black12SemiBoldPoppins(context),)
                                                              ],
                                                            ),
                                                          ),
                                                        );
                                                      })
                                                ],
                                              ),
                                            ),
                                            Container(
                                              margin: const EdgeInsets.only(bottom: 10),
                                              padding: const EdgeInsets.only(left: 8,right: 7,top: 4,bottom: 4),
                                              decoration: BoxDecoration(
                                                  border: Border.all(color: blue.withOpacity(0.5),width: 1),
                                                  borderRadius: BorderRadius.circular(4),
                                                  color: blue.withOpacity(0.15)
                                              ),
                                              child: Text(LocalizationService().getString('fewerWinner',StringConstant.fewerWinner),style: TextThemeFile.blue10Poppins(context),),
                                            ),
                                            Container(
                                              margin: const EdgeInsets.only(bottom: 16,),
                                              padding: const EdgeInsets.only(left: 8,right: 7,top: 4,bottom: 4),
                                              decoration: BoxDecoration(
                                                  border: Border.all(color: blue.withOpacity(0.5),width: 1),
                                                  borderRadius: BorderRadius.circular(4),
                                                  color: blue.withOpacity(0.15)
                                              ),
                                              child: Text(LocalizationService().getString('thisFlexibleContest',StringConstant.thisFlexibleContest),style: TextThemeFile.blue10Poppins(context),),
                                            )
                                          ] :[const SizedBox.shrink() ] ,),
                                    ))

                                  ],
                                ),
                              )),
                              Container(
                                padding:
                                    const EdgeInsets.fromLTRB(16, 0, 16, 0),

                                width: deviceWidth(context),
                                decoration: BoxDecoration(
                                  color: white,
                                  boxShadow: <BoxShadow>[
                                    BoxShadow(
                                        color: arrowBackground,
                                        blurRadius: 8,
                                        spreadRadius: 2,
                                        offset: const Offset(0, -8)),
                                  ],
                                ),
                                child: CustomButton(
                                  title: LocalizationService().getString('continueButton',StringConstant.continueButton).toUpperCase(),
                                  onPress: () async{
                                    double bal=double.parse(balance??'0');
                                    double entry=double.parse(entryFeeController.text);
                                        if(entryFeeController.text.isNotEmpty && spotsController.text.isNotEmpty && selectWinnerCount.isNotEmpty && contestType.isNotEmpty){
                                          if(((double.parse(entryFeeController.text) <= 10000  && double.parse(entryFeeController.text) >= 5) ||  double.parse(entryFeeController.text) == 0)  && (double.parse(spotsController.text) >= 2 && double.parse(spotsController.text) <= 20000)) {
                                            context.read<ContestlistCubit>()
                                                .createPrivateContest(
                                                widget.upcomingMatchData
                                                    .matchId ?? '',
                                                entryFeeController.text,
                                                spotsController.text,
                                                selectWinnerCount, contestType);
                                          }
                                        }

                                  },
                                  padding: EdgeInsets.zero,
                                  margin:
                                      const EdgeInsets.fromLTRB(0, 8, 0, 10),
                                  bgColor: green,
                                  height: 40,
                                  width: deviceWidth(context),
                                  borderRadius: 4,
                                  textStyle:
                                      TextThemeFile.white12BoldPoppins(context),
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Future<void> getData() async {
    balance = await AppPreference.getString(StringConstant.balance);
    setState(() {});
  }
}

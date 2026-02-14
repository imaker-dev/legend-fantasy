import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_timer.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/custom_select_captain_card.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/player_model.dart';
import 'package:fantasy_app/Model/team_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Views/Contest/TabViews/ContestTab/create_team_bottom_sheet.dart';
import 'package:fantasy_app/Views/Contest/contest_tab_view.dart';
import 'package:fantasy_app/all_repo/create_team_repo.dart';
import 'package:fantasy_app/bloc_files/create_team_bloc/create_team_cubit.dart';
import 'package:fantasy_app/main.dart';

class SelectCaptainView extends StatefulWidget {
  final String matchId;
  final String? guruTeamId;
  final String contestId;
  final int amount;
  final List<Players> teamList;
  final UpcomingMatchData upcomingMatchModel;
  final Players? captain;
  final Players? viceCaptain;
  final String mode;
  final TeamData teamData;
  final bool isLineUpDeclare;
  final bool? isFromPrivateContest;
  final String? guruCaptainId;
  final String? guruViceCaptainId;

  const SelectCaptainView(
      {super.key,
      required this.matchId,
      this.guruTeamId,
      required this.teamList,
      required this.amount,
      required this.contestId,
      required this.upcomingMatchModel,
      this.captain,
      this.viceCaptain,
      required this.mode,
      required this.isLineUpDeclare,
      required this.teamData,
      this.isFromPrivateContest,
      this.guruCaptainId,
      this.guruViceCaptainId});
  @override
  State<SelectCaptainView> createState() => _SelectCaptainViewState();
}

class _SelectCaptainViewState extends State<SelectCaptainView> {
  //_SelectCaptainViewState(this.);
  String captainPlayerId = "";
  String viceCaptainPlayerId = "";
  Players? captain;
  Players? viceCaptain;
  CreateTeamRepo createTeamRepo = CreateTeamRepo();
  double creditCount = 100;
  List<Players> wkList = [];
  List<Players> batList = [];
  List<Players> bowlList = [];
  List<Players> arList = [];
  int team1SelectPlayerCount = 0;
  int team2SelectPlayerCount = 0;

  /*joinContestBottomSheet(BuildContext parentContext) {
    showModalBottomSheet(
      context: parentContext,
      backgroundColor: transparent,
      constraints: const BoxConstraints(maxWidth: double.infinity),
      builder: (context) {
        return Container(
          width: deviceWidth(context),
          decoration: const BoxDecoration(color: white),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 12, 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          StringConstant.confirmation,
                          style: TextThemeFile.black12SemiBoldPoppins(context),
                          textAlign: TextAlign.start,
                        ),
                        Text(
                          StringConstant.amountWinning,
                          style: TextThemeFile.activeText10Poppins(context),
                          textAlign: TextAlign.start,
                        ),
                      ],
                    ),
                    InkWell(
                      onTap: () {
                        pop(context);
                      },
                      child: Container(
                          alignment: Alignment.center,
                          height: 35,
                          width: 35,
                          decoration: BoxDecoration(
                              color: fieldBoxBg,
                              borderRadius: BorderRadius.circular(30)),
                          child: const Icon(
                            Icons.clear,
                            color: blackBg,
                          )),
                    )
                  ],
                ),
              ),
              sb(5),
              divider(),
              Container(
                  margin: const EdgeInsets.fromLTRB(16, 20, 16, 0),
                  child: Row(
                    children: [
                      Expanded(
                          child: Text(StringConstant.entry.toUpperCase(),
                              style: TextThemeFile.black12Poppins(context))),
                      Text('${StringConstant.rupeesTitle} ${widget.amount}',
                          style: TextThemeFile.black12(context))
                    ],
                  )),
              Container(
                  margin: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                  child: Row(
                    children: [
                      Expanded(
                          child: Text(
                        StringConstant.usableDiscount.toUpperCase(),
                        style: TextThemeFile.black12Poppins(context),
                      )),
                      Text('-${StringConstant.rupeesTitle}0',
                          style: TextThemeFile.black12(context))
                    ],
                  )),
              Container(
                margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                child: CustomPaint(
                  size: const Size.fromHeight(5),
                  painter: CustomDashedBorder(
                      dashWidth: 5,
                      dashSpace: 2,
                      strokeWidth: 1,
                      color: arrowBackground),
                ),
              ),
              Container(
                  margin: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                  child: Row(
                    children: [
                      Expanded(
                          child: Text(
                        StringConstant.toPay.toUpperCase(),
                        style: TextThemeFile.black12Bold(context),
                      )),
                      Text('${StringConstant.rupeesTitle} ${widget.amount}',
                          style: TextThemeFile.black12Bold(context))
                    ],
                  )),
              CustomButton(
                title: StringConstant.joinContest.toUpperCase(),
                onPress: () async {
                  // Navigator.of(context).pushAndRemoveUntil(
                  //     MaterialPageRoute(
                  //         builder: (context) => const ContestTabView(
                  //               matchTimeLeft: '9h 21m',
                  //               index: 1, upcomingMatchModel: UpcomingMatchModel(),

                  //             )),
                  //     (Route<dynamic> route) => route.isFirst);
                  Map<String, dynamic> formData = {
                    "matchId": widget.matchId,
                    "contestId": widget.contestId,
                    "players": widget.teamList,
                    "captain": captain,
                    "viceCaptain": viceCaptain
                  };

                 String? balance=await AppPreference.getString(StringConstant.balance);
                 print("balance $balance");
                  if(widget.amount.toDouble() > double.parse(balance ?? "0")){
                    callNextScreen(context, AppRoute.addCashViewPage);
                  }else{
                    parentContext
                        .read<CreateTeamCubit>()
                        .createTeam(formData, widget.contestId,widget.matchId,widget.amount.toString());
                  }
                },
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                margin: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                bgColor: green,
                height: 45,
                //width: 180,
                borderRadius: 20,
                textStyle: TextThemeFile.white14Poppins(context),
              ),
            ],
          ),
        );
      },
    );
  }*/

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bodyBg,
      appBar: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: GradientAppBar(
            title: '',
            titleWidget: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                RichText(
                    text: TextSpan(children: [
                  TextSpan(
                    text: widget.upcomingMatchModel.team1?.teamSName ?? '',
                    style: TextThemeFile.white18BoldKunnari(context),
                  ),
                  TextSpan(
                    text: ' vs ',
                    style: TextThemeFile.white14BoldKunnari(context),
                  ),
                  TextSpan(
                    text: widget.upcomingMatchModel.team2?.teamSName ?? '',
                    style: TextThemeFile.white18BoldKunnari(context),
                  ),
                ])),
                CustomTimer(
                    isShowDeadlineBottomSheet: true,
                    startDate: widget.upcomingMatchModel.startDate ?? '0',
                    textStyle: TextThemeFile.white14BoldKunnari(context)),
              ],
            ),
            actions: [
              if (webViewData['selectcaptainHelp'] != '') ...[
                GestureDetector(
                  onTap: () {
                    callNextScreen(context, AppRoute.webView,
                        argument: {'screenName': '9'});
                  },
                  child: SvgPicture.asset(
                      height: 30,
                      width: 30,
                      ImagePathConstant.question,
                      colorFilter:
                          const ColorFilter.mode(white, BlendMode.srcIn)),
                ),
                sbw(16)
              ]
            ],
          )),
      body: BlocProvider(
        create: (context) => CreateTeamCubit(createTeamRepo),
        child: BlocListener<CreateTeamCubit, CreateTeamState>(
          listener: (context, state) {
            if (state is CreateTeamSelectViceCaptain) {
              if (state.viceCaptainId != "") {
                viceCaptain = widget.teamList
                    .firstWhere((data) => state.viceCaptainId == data.playerId);
                viceCaptainPlayerId = viceCaptain?.playerId ?? '';
              } else {
                viceCaptainPlayerId = "";
                viceCaptain = Players();
              }
            }
            if (state is CreateTeamSelectCaptain) {
              if (state.captainId != "") {
                captain = widget.teamList
                    .firstWhere((data) => state.captainId == data.playerId);
                captainPlayerId = captain?.playerId ?? '';
              } else {
                captainPlayerId = "";
                captain = Players();
              }
            }
            if (state is CreateTeamNavigate) {
              showTopSnackBar(
                  context, state.commonModel.message ?? '', sucessToast);
              if (state.teamIds.isNotEmpty) {
                joinedTeamCount++;
                if (widget.isFromPrivateContest ?? false) {
                  Navigator.pop(context, state.teamIds);
                } else {
                  Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(
                          builder: (context) => ContestTabView(
                                index: 0,
                                upcomingMatchModel: widget.upcomingMatchModel,
                                isOpenJoinContest: true,
                                contestId: widget.contestId,
                                contestEntryAmount: widget.amount.toString(),
                                teamIds: state.teamIds,
                              )),
                      (Route<dynamic> route) => route.isFirst);
                }
              } else {
                Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(
                        builder: (context) => ContestTabView(
                              index: 2,
                              upcomingMatchModel: widget.upcomingMatchModel,
                              isOpenJoinContest: false,
                            )),
                    (Route<dynamic> route) => route.isFirst);
              }
            }
            if (state is CreateTeamApiFailure) {
              showTopSnackBar(context, state.error, errorToast);
              // showToast(state.error, errorToast);
            }
          },
          child: BlocBuilder<CreateTeamCubit, CreateTeamState>(
            builder: (context, state) {
              if (state is CreateTeamInitial) {
                DeveloperModeChecker.checkAndShowDialog(context);
                DeveloperModeChecker.closeDialog(context);
                if (widget.captain != null) {
                  if (widget.teamList.any((player) =>
                      player.playerId == widget.captain?.playerId)) {
                    captain = widget.captain;
                    captainPlayerId = widget.captain?.playerId ?? '';
                  }
                }
                if (widget.viceCaptain != null) {
                  if (widget.teamList.any((player) =>
                      player.playerId == widget.viceCaptain?.playerId)) {
                    viceCaptain = widget.viceCaptain;
                    viceCaptainPlayerId = widget.viceCaptain?.playerId ?? '';
                  }
                }
                for (var player in widget.teamList) {
                  //print(player.credits);
                  double playerCredit = double.parse(player.credits.toString());
                  if (initialTab == 0) {
                    switch (player.role) {
                      case StringConstant.wkRole:
                        wkList.add(player);
                        creditCount = creditCount - playerCredit;
                        if (widget.upcomingMatchModel.team1?.teamId
                                .toString() ==
                            player.teamId) {
                          team1SelectPlayerCount++;
                        } else if (widget.upcomingMatchModel.team2?.teamId
                                .toString() ==
                            player.teamId) {
                          team2SelectPlayerCount++;
                        }
                        break;
                      case StringConstant.allRole:
                        creditCount = creditCount - playerCredit;
                        arList.add(player);
                        if (widget.upcomingMatchModel.team1?.teamId
                                .toString() ==
                            player.teamId) {
                          team1SelectPlayerCount++;
                        } else if (widget.upcomingMatchModel.team2?.teamId
                                .toString() ==
                            player.teamId) {
                          team2SelectPlayerCount++;
                        }
                        break;
                      case StringConstant.batRole:
                        creditCount = creditCount - playerCredit;
                        batList.add(player);
                        if (widget.upcomingMatchModel.team1?.teamId
                                .toString() ==
                            player.teamId) {
                          team1SelectPlayerCount++;
                        } else if (widget.upcomingMatchModel.team2?.teamId
                                .toString() ==
                            player.teamId) {
                          team2SelectPlayerCount++;
                        }
                        break;
                      case StringConstant.bowlRole:
                        creditCount = creditCount - playerCredit;
                        bowlList.add(player);
                        if (widget.upcomingMatchModel.team1?.teamId
                                .toString() ==
                            player.teamId) {
                          team1SelectPlayerCount++;
                        } else if (widget.upcomingMatchModel.team2?.teamId
                                .toString() ==
                            player.teamId) {
                          team2SelectPlayerCount++;
                        }
                        break;
                      default:
                        creditCount = creditCount - playerCredit;
                        arList.add(player);
                        if (widget.upcomingMatchModel.team1?.teamId
                                .toString() ==
                            player.teamId) {
                          team1SelectPlayerCount++;
                        } else if (widget.upcomingMatchModel.team2?.teamId
                                .toString() ==
                            player.teamId) {
                          team2SelectPlayerCount++;
                        }
                      //print('Unknown role: ${player.role}');
                    }
                  } else if (initialTab == 1) {
                    switch (player.role) {
                      case StringConstant.gkRole:
                        wkList.add(player);
                        creditCount = creditCount - playerCredit;
                        if (widget.upcomingMatchModel.team1?.teamId
                                .toString() ==
                            player.teamId) {
                          team1SelectPlayerCount++;
                        } else if (widget.upcomingMatchModel.team2?.teamId
                                .toString() ==
                            player.teamId) {
                          team2SelectPlayerCount++;
                        }
                        break;
                      case StringConstant.midRole:
                        creditCount = creditCount - playerCredit;
                        arList.add(player);
                        if (widget.upcomingMatchModel.team1?.teamId
                                .toString() ==
                            player.teamId) {
                          team1SelectPlayerCount++;
                        } else if (widget.upcomingMatchModel.team2?.teamId
                                .toString() ==
                            player.teamId) {
                          team2SelectPlayerCount++;
                        }
                        break;
                      case StringConstant.forRole:
                        creditCount = creditCount - playerCredit;
                        batList.add(player);
                        if (widget.upcomingMatchModel.team1?.teamId
                                .toString() ==
                            player.teamId) {
                          team1SelectPlayerCount++;
                        } else if (widget.upcomingMatchModel.team2?.teamId
                                .toString() ==
                            player.teamId) {
                          team2SelectPlayerCount++;
                        }
                        break;
                      case StringConstant.defRole:
                        creditCount = creditCount - playerCredit;
                        bowlList.add(player);
                        if (widget.upcomingMatchModel.team1?.teamId
                                .toString() ==
                            player.teamId) {
                          team1SelectPlayerCount++;
                        } else if (widget.upcomingMatchModel.team2?.teamId
                                .toString() ==
                            player.teamId) {
                          team2SelectPlayerCount++;
                        }
                        break;
                      default:
                        creditCount = creditCount - playerCredit;
                        arList.add(player);
                        if (widget.upcomingMatchModel.team1?.teamId
                                .toString() ==
                            player.teamId) {
                          team1SelectPlayerCount++;
                        } else if (widget.upcomingMatchModel.team2?.teamId
                                .toString() ==
                            player.teamId) {
                          team2SelectPlayerCount++;
                        }
                      //print('Unknown role: ${player.role}');
                    }
                  } else if (initialTab == 2) {
                    switch (player.role) {
                      case StringConstant.guardRole:
                        wkList.add(player);
                        creditCount = creditCount - playerCredit;
                        if (widget.upcomingMatchModel.team1?.teamId
                                .toString() ==
                            player.teamId) {
                          team1SelectPlayerCount++;
                        } else if (widget.upcomingMatchModel.team2?.teamId
                                .toString() ==
                            player.teamId) {
                          team2SelectPlayerCount++;
                        }
                        break;
                      case StringConstant.forRole:
                        creditCount = creditCount - playerCredit;
                        arList.add(player);
                        if (widget.upcomingMatchModel.team1?.teamId
                                .toString() ==
                            player.teamId) {
                          team1SelectPlayerCount++;
                        } else if (widget.upcomingMatchModel.team2?.teamId
                                .toString() ==
                            player.teamId) {
                          team2SelectPlayerCount++;
                        }
                        break;
                      case StringConstant.centerRole:
                        creditCount = creditCount - playerCredit;
                        batList.add(player);
                        if (widget.upcomingMatchModel.team1?.teamId
                                .toString() ==
                            player.teamId) {
                          team1SelectPlayerCount++;
                        } else if (widget.upcomingMatchModel.team2?.teamId
                                .toString() ==
                            player.teamId) {
                          team2SelectPlayerCount++;
                        }
                        break;

                      default:
                        creditCount = creditCount - playerCredit;
                        arList.add(player);
                        if (widget.upcomingMatchModel.team1?.teamId
                                .toString() ==
                            player.teamId) {
                          team1SelectPlayerCount++;
                        } else if (widget.upcomingMatchModel.team2?.teamId
                                .toString() ==
                            player.teamId) {
                          team2SelectPlayerCount++;
                        }
                      //print('Unknown role: ${player.role}');
                    }
                  } else if (initialTab == 3) {
                    switch (player.role) {
                      case StringConstant.oFRole1:
                      case StringConstant.oFRole2:
                      case StringConstant.oFRole3:
                      case StringConstant.oFRole4:
                        wkList.add(player);
                        creditCount = creditCount - playerCredit;
                        if (widget.upcomingMatchModel.team1?.teamId
                                .toString() ==
                            player.teamId) {
                          team1SelectPlayerCount++;
                        } else if (widget.upcomingMatchModel.team2?.teamId
                                .toString() ==
                            player.teamId) {
                          team2SelectPlayerCount++;
                        }
                        break;
                      case StringConstant.pRole:
                        creditCount = creditCount - playerCredit;
                        arList.add(player);
                        if (widget.upcomingMatchModel.team1?.teamId
                                .toString() ==
                            player.teamId) {
                          team1SelectPlayerCount++;
                        } else if (widget.upcomingMatchModel.team2?.teamId
                                .toString() ==
                            player.teamId) {
                          team2SelectPlayerCount++;
                        }
                        break;
                      case StringConstant.iFRole1:
                      case StringConstant.iFRole2:
                      case StringConstant.iFRole3:
                      case StringConstant.iFRole4:
                        creditCount = creditCount - playerCredit;
                        batList.add(player);
                        if (widget.upcomingMatchModel.team1?.teamId
                                .toString() ==
                            player.teamId) {
                          team1SelectPlayerCount++;
                        } else if (widget.upcomingMatchModel.team2?.teamId
                                .toString() ==
                            player.teamId) {
                          team2SelectPlayerCount++;
                        }
                        break;
                      case StringConstant.cRole:
                        creditCount = creditCount - playerCredit;
                        bowlList.add(player);
                        if (widget.upcomingMatchModel.team1?.teamId
                                .toString() ==
                            player.teamId) {
                          team1SelectPlayerCount++;
                        } else if (widget.upcomingMatchModel.team2?.teamId
                                .toString() ==
                            player.teamId) {
                          team2SelectPlayerCount++;
                        }
                        break;
                      default:
                        creditCount = creditCount - playerCredit;
                        batList.add(player);
                        if (widget.upcomingMatchModel.team1?.teamId
                                .toString() ==
                            player.teamId) {
                          team1SelectPlayerCount++;
                        } else if (widget.upcomingMatchModel.team2?.teamId
                                .toString() ==
                            player.teamId) {
                          team2SelectPlayerCount++;
                        }
                      //print('Unknown role: ${player.role}');
                    }
                  } else if (initialTab == 4) {
                    switch (player.role) {
                      case StringConstant.defenderRole1:
                      case StringConstant.defenderRole2:
                      case StringConstant.defenderRole3:
                      case StringConstant.defenderRole4:
                      case StringConstant.defenderRole5:
                        wkList.add(player);
                        creditCount = creditCount - playerCredit;
                        if (widget.upcomingMatchModel.team1?.teamId
                                .toString() ==
                            player.teamId) {
                          team1SelectPlayerCount++;
                        } else if (widget.upcomingMatchModel.team2?.teamId
                                .toString() ==
                            player.teamId) {
                          team2SelectPlayerCount++;
                        }
                        break;
                      case StringConstant.allRounderRole:
                        creditCount = creditCount - playerCredit;
                        arList.add(player);
                        if (widget.upcomingMatchModel.team1?.teamId
                                .toString() ==
                            player.teamId) {
                          team1SelectPlayerCount++;
                        } else if (widget.upcomingMatchModel.team2?.teamId
                                .toString() ==
                            player.teamId) {
                          team2SelectPlayerCount++;
                        }
                        break;
                      case StringConstant.riderRole:
                        creditCount = creditCount - playerCredit;
                        batList.add(player);
                        if (widget.upcomingMatchModel.team1?.teamId
                                .toString() ==
                            player.teamId) {
                          team1SelectPlayerCount++;
                        } else if (widget.upcomingMatchModel.team2?.teamId
                                .toString() ==
                            player.teamId) {
                          team2SelectPlayerCount++;
                        }
                        break;
                      default:
                        wkList.add(player);
                        creditCount = creditCount - playerCredit;
                        if (widget.upcomingMatchModel.team1?.teamId
                                .toString() ==
                            player.teamId) {
                          team1SelectPlayerCount++;
                        } else if (widget.upcomingMatchModel.team2?.teamId
                                .toString() ==
                            player.teamId) {
                          team2SelectPlayerCount++;
                        }
                      //print('Unknown role: ${player.role}');
                    }
                  }
                }
              }
              return Column(
                children: [
                  Container(
                    decoration: const BoxDecoration(gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        //end: Alignment.bottomLeft,
                        colors: [selectPlayerShadow1, selectPlayerShadow2])),
                    child: Column(
                      children: [
                        Container(
                          alignment: Alignment.center,
                          margin: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                          child: Text(
                              (initialTab == 2)
                                  ? LocalizationService().getString(
                                      'chooseProPlayer',
                                      StringConstant.chooseProPlayer)
                                  : LocalizationService().getString(
                                      'chooseCaptain',
                                      StringConstant.chooseCaptain),
                              style: TextThemeFile.black16BoldPoppins(context)),
                        ),
                        Container(
                          alignment: Alignment.center,
                          margin: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                          child: Text(
                              (initialTab == 2)
                                  ? LocalizationService().getString(
                                      'pp2xSp', StringConstant.pp2xSp)
                                  : LocalizationService()
                                      .getString('c2xVc', StringConstant.c2xVc),
                              style:
                                  TextThemeFile.activeText12Poppins(context)),
                        ),
                      ],
                    ),
                  ),
                  divider(),
                  Container(
                    padding: const EdgeInsets.fromLTRB(10, 5, 10, 6),
                    decoration: const BoxDecoration(color: white),
                    child: Row(
                      children: [
                        Expanded(
                            flex: 2,
                            child: Text(
                              LocalizationService()
                                  .getString('type', StringConstant.type)
                                  .toUpperCase(),
                              // StringConstant.type.toUpperCase(),
                              style: TextThemeFile.activeText12MediumPoppins(
                                  context),
                            )),
                        Expanded(
                            flex: 2,
                            child: Text(
                              LocalizationService()
                                  .getString('points', StringConstant.points)
                                  .toUpperCase(),
                              style: TextThemeFile.activeText12MediumPoppins(
                                  context),
                            )),
                        Expanded(flex: 2, child: Container()),
                        Expanded(
                            flex: 2,
                            child: Text(
                              (initialTab == 2)
                                  ? LocalizationService()
                                      .getString(
                                          'prByPP', StringConstant.prByPP)
                                      .toUpperCase()
                                  : LocalizationService()
                                      .getString('prByC', StringConstant.prByC)
                                      .toUpperCase(),
                              style: TextThemeFile.activeText12MediumPoppins(
                                  context),
                            )),
                        Expanded(
                            flex: 2,
                            child: Text(
                              (initialTab == 2)
                                  ? LocalizationService()
                                      .getString(
                                          'prBySP', StringConstant.prBySP)
                                      .toUpperCase()
                                  : LocalizationService()
                                      .getString(
                                          'prByVC', StringConstant.prByVC)
                                      .toUpperCase(),
                              style: TextThemeFile.activeText12MediumPoppins(
                                  context),
                            )),
                      ],
                    ),
                  ),
                  Expanded(
                      child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Stack(
                      children: [
                        Column(
                          children: [
                            //wicket-Keeper
                            ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: wkList.length,
                              itemBuilder: (context, index) {
                                String role = "";
                                String teamname = "";
                                if (initialTab == 0) {
                                  switch (wkList[index].role) {
                                    case StringConstant.wkRole:
                                      role = 'WK';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.allRole:
                                      role = 'AR';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.batRole:
                                      role = 'BAT';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.bowlRole:
                                      role = 'BOW';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    default:
                                      role = "AR";
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                    //print('Unknown role: ${player.role}');
                                  }
                                } else if (initialTab == 1) {
                                  switch (wkList[index].role) {
                                    case StringConstant.gkRole:
                                      role = 'GK';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.midRole:
                                      role = 'MID';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.forRole:
                                      role = 'ST';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.defRole:
                                      role = 'DEF';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    default:
                                      role = "MID";
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                    //print('Unknown role: ${player.role}');
                                  }
                                } else if (initialTab == 2) {
                                  switch (wkList[index].role) {
                                    case StringConstant.guardRole:
                                      role = 'G';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.forRole:
                                      role = 'F';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.centerRole:
                                      role = 'C';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    default:
                                      role = "F";
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                    //print('Unknown role: ${player.role}');
                                  }
                                } else if (initialTab == 3) {
                                  switch (wkList[index].role) {
                                    case StringConstant.oFRole1:
                                    case StringConstant.oFRole2:
                                    case StringConstant.oFRole3:
                                    case StringConstant.oFRole4:
                                      role = 'OF';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.pRole:
                                      role = 'P';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.iFRole1:
                                    case StringConstant.iFRole2:
                                    case StringConstant.iFRole3:
                                    case StringConstant.iFRole4:
                                      role = 'IF';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.cRole:
                                      role = 'C';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    default:
                                      role = "IF";
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                    //print('Unknown role: ${player.role}');
                                  }
                                } else if (initialTab == 4) {
                                  switch (wkList[index].role) {
                                    case StringConstant.defenderRole1:
                                    case StringConstant.defenderRole2:
                                    case StringConstant.defenderRole3:
                                    case StringConstant.defenderRole4:
                                    case StringConstant.defenderRole5:
                                      role = 'DEF';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.allRounderRole:
                                      role = 'ALL';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.riderRole:
                                      role = 'RAI';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    default:
                                      role = "DEF";
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          wkList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                  }
                                }

                                return CustomSelectCaptainCard(
                                  isGuruCaptain: wkList[index].playerId ==
                                          widget.guruCaptainId
                                      ? true
                                      : false,
                                  isGuruViceCaptain: wkList[index].playerId ==
                                          widget.guruViceCaptainId
                                      ? true
                                      : false,
                                  playerId: '${wkList[index].playerId}',
                                  imageUrl: wkList[index].image ??
                                      ImagePathConstant.networkImage2,
                                  playerName: wkList[index].name ?? '',
                                  points: wkList[index].points ?? '',
                                  selectCaptainPr:
                                      wkList[index].asCaptain ?? '',
                                  selectVicePr:
                                      wkList[index].asViceCaptain ?? '',
                                  captainBtnEnable:
                                      captainPlayerId != "" ? false : true,
                                  viceCaptainBtnEnable:
                                      viceCaptainPlayerId != "" ? false : true,
                                  teamName: teamname,
                                  role: role,
                                  cBtnClick: (String captainId) {
                                    context
                                        .read<CreateTeamCubit>()
                                        .selectCaptain(captainId);
                                  },
                                  vcBtnClick: (String vcCaptainId) {
                                    context
                                        .read<CreateTeamCubit>()
                                        .selectViceCaptain(vcCaptainId);
                                  },
                                  selectedCaptainId: captainPlayerId,
                                  selectedViceCaptainId: viceCaptainPlayerId,
                                  matchId:
                                      widget.upcomingMatchModel.matchId ?? '',
                                  infoTap: () {
                                    callNextScreen(context, AppRoute.playerInfo,
                                        argument: {
                                          'player': wkList[index],
                                          'matchId':
                                              widget.upcomingMatchModel.matchId,
                                          'playerFullInfo': true,
                                          'teamId': '',
                                          'sportId': initialTab
                                        });
                                  },
                                );
                              },
                            ),
                            //Batsmen
                            ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: batList.length,
                              itemBuilder: (context, index) {
                                String role = "";
                                String teamname = "";
                                if (initialTab == 0) {
                                  switch (batList[index].role) {
                                    case StringConstant.wkRole:
                                      role = 'WK';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.allRole:
                                      role = 'AR';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.batRole:
                                      role = 'BAT';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.bowlRole:
                                      role = 'BOW';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    default:
                                      role = "AR";
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                    //print('Unknown role: ${player.role}');
                                  }
                                } else if (initialTab == 1) {
                                  switch (batList[index].role) {
                                    case StringConstant.gkRole:
                                      role = 'GK';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.midRole:
                                      role = 'MID';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.forRole:
                                      role = 'ST';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.defRole:
                                      role = 'DEF';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    default:
                                      role = "MID";
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                    //print('Unknown role: ${player.role}');
                                  }
                                } else if (initialTab == 2) {
                                  switch (batList[index].role) {
                                    case StringConstant.guardRole:
                                      role = 'G';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.forRole:
                                      role = 'F';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.centerRole:
                                      role = 'C';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    default:
                                      role = "F";
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                    //print('Unknown role: ${player.role}');
                                  }
                                } else if (initialTab == 3) {
                                  switch (batList[index].role) {
                                    case StringConstant.oFRole1:
                                    case StringConstant.oFRole2:
                                    case StringConstant.oFRole3:
                                    case StringConstant.oFRole4:
                                      role = 'OF';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.pRole:
                                      role = 'P';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.iFRole1:
                                    case StringConstant.iFRole2:
                                    case StringConstant.iFRole3:
                                    case StringConstant.iFRole4:
                                      role = 'IF';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.cRole:
                                      role = 'C';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    default:
                                      role = "IF";
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                    //print('Unknown role: ${player.role}');
                                  }
                                } else if (initialTab == 4) {
                                  switch (batList[index].role) {
                                    case StringConstant.defenderRole1:
                                    case StringConstant.defenderRole2:
                                    case StringConstant.defenderRole3:
                                    case StringConstant.defenderRole4:
                                    case StringConstant.defenderRole5:
                                      role = 'DEF';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.allRounderRole:
                                      role = 'ALL';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.riderRole:
                                      role = 'RAI';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;

                                    default:
                                      role = "DEF";
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          batList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                    //print('Unknown role: ${player.role}');
                                  }
                                }

                                return CustomSelectCaptainCard(
                                  isGuruCaptain: batList[index].playerId ==
                                          widget.guruCaptainId
                                      ? true
                                      : false,
                                  isGuruViceCaptain: batList[index].playerId ==
                                          widget.guruViceCaptainId
                                      ? true
                                      : false,
                                  playerId: '${batList[index].playerId}',
                                  imageUrl: batList[index].image ??
                                      ImagePathConstant.networkImage2,
                                  playerName: batList[index].name ?? '',
                                  points: batList[index].points ?? '',
                                  selectCaptainPr:
                                      batList[index].asCaptain ?? '',
                                  selectVicePr:
                                      batList[index].asViceCaptain ?? '',
                                  captainBtnEnable:
                                      captainPlayerId != "" ? false : true,
                                  viceCaptainBtnEnable:
                                      viceCaptainPlayerId != "" ? false : true,
                                  teamName: teamname,
                                  role: role,
                                  cBtnClick: (String captainId) {
                                    context
                                        .read<CreateTeamCubit>()
                                        .selectCaptain(captainId);
                                  },
                                  vcBtnClick: (String vcCaptainId) {
                                    context
                                        .read<CreateTeamCubit>()
                                        .selectViceCaptain(vcCaptainId);
                                  },
                                  selectedCaptainId: captainPlayerId,
                                  selectedViceCaptainId: viceCaptainPlayerId,
                                  matchId:
                                      widget.upcomingMatchModel.matchId ?? '',
                                  infoTap: () {
                                    callNextScreen(context, AppRoute.playerInfo,
                                        argument: {
                                          'player': batList[index],
                                          'matchId':
                                              widget.upcomingMatchModel.matchId,
                                          'playerFullInfo': true,
                                          'teamId': '',
                                          'sportId': initialTab
                                        });
                                  },
                                );
                              },
                            ),
                            //Bowler
                            ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: bowlList.length,
                              itemBuilder: (context, index) {
                                String role = "";
                                String teamname = "";
                                if (initialTab == 0) {
                                  switch (bowlList[index].role) {
                                    case StringConstant.wkRole:
                                      role = 'WK';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.allRole:
                                      role = 'AR';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.batRole:
                                      role = 'BAT';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.bowlRole:
                                      role = 'BOW';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    default:
                                      role = "AR";
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                    //print('Unknown role: ${player.role}');
                                  }
                                } else if (initialTab == 1) {
                                  switch (bowlList[index].role) {
                                    case StringConstant.gkRole:
                                      role = 'GK';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.midRole:
                                      role = 'MID';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.forRole:
                                      role = 'ST';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.defRole:
                                      role = 'DEF';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    default:
                                      role = "MID";
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                    //print('Unknown role: ${player.role}');
                                  }
                                } else if (initialTab == 2) {
                                  switch (bowlList[index].role) {
                                    case StringConstant.guardRole:
                                      role = 'G';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.forRole:
                                      role = 'F';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.centerRole:
                                      role = 'C';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    default:
                                      role = "F";
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                    //print('Unknown role: ${player.role}');
                                  }
                                } else if (initialTab == 3) {
                                  switch (bowlList[index].role) {
                                    case StringConstant.oFRole1:
                                    case StringConstant.oFRole2:
                                    case StringConstant.oFRole3:
                                    case StringConstant.oFRole4:
                                      role = 'OF';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.pRole:
                                      role = 'P';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.iFRole1:
                                    case StringConstant.iFRole2:
                                    case StringConstant.iFRole3:
                                    case StringConstant.iFRole4:
                                      role = 'IF';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.cRole:
                                      role = 'C';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    default:
                                      role = "IF";
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                    //print('Unknown role: ${player.role}');
                                  }
                                } else if (initialTab == 4) {
                                  switch (bowlList[index].role) {
                                    case StringConstant.defenderRole1:
                                    case StringConstant.defenderRole2:
                                    case StringConstant.defenderRole3:
                                    case StringConstant.defenderRole4:
                                    case StringConstant.defenderRole5:
                                      role = 'DEF';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.allRounderRole:
                                      role = 'ALL';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.riderRole:
                                      role = 'RAI';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    default:
                                      role = "DEF";
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          bowlList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                    //print('Unknown role: ${player.role}');
                                  }
                                }

                                return CustomSelectCaptainCard(
                                  isGuruCaptain: bowlList[index].playerId ==
                                          widget.guruCaptainId
                                      ? true
                                      : false,
                                  isGuruViceCaptain: bowlList[index].playerId ==
                                          widget.guruViceCaptainId
                                      ? true
                                      : false,
                                  playerId: '${bowlList[index].playerId}',
                                  imageUrl: bowlList[index].image ??
                                      ImagePathConstant.networkImage2,
                                  playerName: bowlList[index].name ?? '',
                                  points: bowlList[index].points ?? '',
                                  selectCaptainPr:
                                      bowlList[index].asCaptain ?? '0',
                                  selectVicePr:
                                      bowlList[index].asViceCaptain ?? '0',
                                  captainBtnEnable:
                                      captainPlayerId != "" ? false : true,
                                  viceCaptainBtnEnable:
                                      viceCaptainPlayerId != "" ? false : true,
                                  teamName: teamname,
                                  role: role,
                                  cBtnClick: (String captainId) {
                                    context
                                        .read<CreateTeamCubit>()
                                        .selectCaptain(captainId);
                                  },
                                  vcBtnClick: (String vcCaptainId) {
                                    context
                                        .read<CreateTeamCubit>()
                                        .selectViceCaptain(vcCaptainId);
                                  },
                                  selectedCaptainId: captainPlayerId,
                                  selectedViceCaptainId: viceCaptainPlayerId,
                                  matchId:
                                      widget.upcomingMatchModel.matchId ?? '',
                                  infoTap: () {
                                    callNextScreen(context, AppRoute.playerInfo,
                                        argument: {
                                          'player': bowlList[index],
                                          'matchId':
                                              widget.upcomingMatchModel.matchId,
                                          'playerFullInfo': true,
                                          'teamId': '',
                                          'sportId': initialTab
                                        });
                                  },
                                );
                              },
                            ),
                            //AllRounder
                            ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: arList.length,
                              itemBuilder: (context, index) {
                                String role = "";
                                String teamname = "";
                                if (initialTab == 0) {
                                  switch (arList[index].role) {
                                    case StringConstant.wkRole:
                                      role = 'WK';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.allRole:
                                      role = 'AR';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.batRole:
                                      role = 'BAT';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.bowlRole:
                                      role = 'BOW';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    default:
                                      role = "AR";
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                    //print('Unknown role: ${player.role}');
                                  }
                                } else if (initialTab == 1) {
                                  switch (arList[index].role) {
                                    case StringConstant.gkRole:
                                      role = 'GK';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.midRole:
                                      role = 'MID';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.forRole:
                                      role = 'ST';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.defRole:
                                      role = 'DEF';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    default:
                                      role = "MID";
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                    //print('Unknown role: ${player.role}');
                                  }
                                } else if (initialTab == 2) {
                                  switch (arList[index].role) {
                                    case StringConstant.guardRole:
                                      role = 'G';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.forRole:
                                      role = 'F';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.centerRole:
                                      role = 'C';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    default:
                                      role = "F";
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                    //print('Unknown role: ${player.role}');
                                  }
                                } else if (initialTab == 3) {
                                  switch (arList[index].role) {
                                    case StringConstant.oFRole1:
                                    case StringConstant.oFRole2:
                                    case StringConstant.oFRole3:
                                    case StringConstant.oFRole4:
                                      role = 'OF';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.pRole:
                                      role = 'P';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.iFRole1:
                                    case StringConstant.iFRole2:
                                    case StringConstant.iFRole3:
                                    case StringConstant.iFRole4:
                                      role = 'IF';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.cRole:
                                      role = 'C';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    default:
                                      role = "IF";
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                    //print('Unknown role: ${player.role}');
                                  }
                                } else if (initialTab == 4) {
                                  switch (arList[index].role) {
                                    case StringConstant.defenderRole1:
                                    case StringConstant.defenderRole2:
                                    case StringConstant.defenderRole3:
                                    case StringConstant.defenderRole4:
                                    case StringConstant.defenderRole5:
                                      role = 'DEF';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.allRounderRole:
                                      role = 'ALL';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    case StringConstant.riderRole:
                                      role = 'RAI';
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                      break;
                                    default:
                                      role = "DEF";
                                      if (widget
                                              .upcomingMatchModel.team1?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team1?.teamSName ??
                                            '';
                                      } else if (widget
                                              .upcomingMatchModel.team2?.teamId
                                              .toString() ==
                                          arList[index].teamId) {
                                        teamname = widget.upcomingMatchModel
                                                .team2?.teamSName ??
                                            '';
                                      }
                                    //print('Unknown role: ${player.role}');
                                  }
                                }

                                return CustomSelectCaptainCard(
                                  isGuruCaptain: arList[index].playerId ==
                                          widget.guruCaptainId
                                      ? true
                                      : false,
                                  isGuruViceCaptain: arList[index].playerId ==
                                          widget.guruViceCaptainId
                                      ? true
                                      : false,
                                  playerId: '${arList[index].playerId}',
                                  imageUrl: arList[index].image ??
                                      ImagePathConstant.networkImage2,
                                  playerName: arList[index].name ?? '',
                                  points: arList[index].points ?? '',
                                  selectCaptainPr:
                                      arList[index].asCaptain ?? '',
                                  selectVicePr:
                                      arList[index].asViceCaptain ?? '',
                                  captainBtnEnable:
                                      captainPlayerId != "" ? false : true,
                                  viceCaptainBtnEnable:
                                      viceCaptainPlayerId != "" ? false : true,
                                  teamName: teamname,
                                  role: role,
                                  cBtnClick: (String captainId) {
                                    context
                                        .read<CreateTeamCubit>()
                                        .selectCaptain(captainId);
                                  },
                                  vcBtnClick: (String vcCaptainId) {
                                    context
                                        .read<CreateTeamCubit>()
                                        .selectViceCaptain(vcCaptainId);
                                  },
                                  selectedCaptainId: captainPlayerId,
                                  selectedViceCaptainId: viceCaptainPlayerId,
                                  matchId:
                                      widget.upcomingMatchModel.matchId ?? '',
                                  infoTap: () {
                                    callNextScreen(context, AppRoute.playerInfo,
                                        argument: {
                                          'player': arList[index],
                                          'matchId':
                                              widget.upcomingMatchModel.matchId,
                                          'playerFullInfo': true,
                                          'teamId': '',
                                          'sportId': initialTab
                                        });
                                  },
                                );
                              },
                            ),
                          ],
                        ),
                        if (state is CreateTeamApiLoading)
                          Positioned(
                              left: 0,
                              right: 0,
                              top: 0,
                              bottom: 0,
                              child: Container(
                                child: showProgressBar(),
                              ))
                      ],
                    ),
                  )),
                  Container(
                    padding: const EdgeInsets.only(
                        right: 16, left: 16, top: 8, bottom: 8),
                    decoration: const BoxDecoration(color: white),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                              color: blackBg,
                              borderRadius: BorderRadius.circular(40)),
                          child: Row(
                            children: [
                              GestureDetector(
                                onTap: () async {
                                  showModalBottomSheet(
                                    backgroundColor: transparent,
                                    context: context,
                                    isScrollControlled: true,
                                    useSafeArea: true,
                                    constraints: const BoxConstraints(
                                        maxWidth: double.infinity),
                                    builder: (BuildContext context) {
                                      return CreateTeamBottomSheet(
                                        team1SelectPlayerCount:
                                            team1SelectPlayerCount.toString(),
                                        team2SelectPlayerCount:
                                            team2SelectPlayerCount.toString(),
                                        creditCount: creditCount.toString(),
                                        contestId: widget.contestId,
                                        playerList: widget.teamList,
                                        upcomingMatchModel:
                                            widget.upcomingMatchModel,
                                        userName: userName ?? '',
                                        wkList: wkList,
                                        batterList: batList,
                                        bowlerList: bowlList,
                                        allRoundList: arList,
                                        captainId: captain?.playerId ?? '',
                                        viceCaptainId:
                                            viceCaptain?.playerId ?? '',
                                        showPoints: false,
                                        teamId: '',
                                        backupPlayer: const [],
                                        teamName:
                                            widget.teamData.userTeamName ?? '',
                                        sportTab: initialTab,
                                      );
                                    },
                                  );
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                      border:
                                          Border.all(color: white40, width: 1),
                                      color: blackBg,
                                      borderRadius: BorderRadius.circular(40)),
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.remove_red_eye_outlined,
                                        color: white,
                                        size: getIconSize(20, context),
                                      ),
                                      sbw(8),
                                      Text(
                                        LocalizationService()
                                            .getString('preview',
                                                StringConstant.preview)
                                            .toUpperCase(),
                                        style: TextThemeFile
                                            .whiteSemiBold12Poppins(context),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                              widget.isLineUpDeclare &&
                                      (initialTab == 0 || initialTab == 3)
                                  ? GestureDetector(
                                      onTap: () {
                                        callNextScreen(context, AppRoute.lineUp,
                                            argument: {
                                              'contestId': widget.contestId,
                                              'upcomingMatchModel':
                                                  widget.upcomingMatchModel,
                                              'mode': widget.mode,
                                              'teamData': widget.teamData,
                                              'selectedPlayer': widget.teamList,
                                              'creditCount':
                                                  creditCount.toDouble(),
                                              'viceCaptain': viceCaptain,
                                              'captain': captain,
                                            });
                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Row(
                                          children: [
                                            SvgPicture.asset(
                                                ImagePathConstant.lineUp,
                                                colorFilter:
                                                    const ColorFilter.mode(
                                                        white,
                                                        BlendMode.srcIn)),
                                            sbw(8),
                                            Text(
                                              LocalizationService()
                                                  .getString('lineUp',
                                                      StringConstant.lineUp)
                                                  .toUpperCase(),
                                              style: TextThemeFile
                                                  .whiteSemiBold12Poppins(
                                                      context),
                                            ),
                                            sbw(8),
                                          ],
                                        ),
                                      ),
                                    )
                                  : Container(),
                            ],
                          ),
                        ),
                        CustomButton(
                          title: '',
                          titleWidget: Text(
                            LocalizationService()
                                .getString('save', StringConstant.save)
                                .toUpperCase(),
                            style:
                                TextThemeFile.whiteSemiBold12Poppins(context),
                          ),
                          onPress: () {
                            if (captainPlayerId != "" &&
                                viceCaptainPlayerId != "" &&
                                (state is! CreateTeamApiLoading)) {
                              if (widget.mode == 'add') {
                                if (widget.contestId.isEmpty) {
                                  Map<String, dynamic> formData = {
                                    "matchId": widget.matchId,
                                    "players": widget.teamList,
                                    "captain": captain,
                                    "viceCaptain": viceCaptain,
                                    "guruTeamId": widget.guruTeamId
                                  };
                                  context.read<CreateTeamCubit>().createTeam(
                                      formData, '', widget.matchId, '0');
                                } else {
                                  Map<String, dynamic> formData = {
                                    "matchId": widget.matchId,
                                    "players": widget.teamList,
                                    "captain": captain,
                                    "viceCaptain": viceCaptain,
                                    "guruTeamId": widget.guruTeamId
                                  };
                                  context.read<CreateTeamCubit>().createTeam(
                                      formData,
                                      widget.contestId,
                                      widget.matchId,
                                      '0');
                                  //joinContestBottomSheet(context);
                                }
                              } else {
                                Map<String, dynamic> formData = {
                                  "matchId": widget.matchId,
                                  "players": widget.teamList,
                                  "captain": captain,
                                  "viceCaptain": viceCaptain,
                                };
                                context.read<CreateTeamCubit>().updateTeam(
                                    formData, widget.teamData.sId ?? '');
                              }
                            }
                          },
                          padding: const EdgeInsets.fromLTRB(24, 12, 24, 12),
                          margin: EdgeInsets.zero,
                          bgColor: (captainPlayerId != "" &&
                                  viceCaptainPlayerId != "")
                              ? green
                              : blackBg.withOpacity(0.5),
                          // height: getHeight(45, context),
                          //   width: deviceWidth(context) * 0.2,
                          borderRadius: 45,
                          textStyle: TextThemeFile.white14Poppins(context),
                        )
                      ],
                    ),
                  )
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

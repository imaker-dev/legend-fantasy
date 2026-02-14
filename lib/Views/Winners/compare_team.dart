import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Custom/player_comparision_widget.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_list_tile.dart';
import 'package:fantasy_app/Custom/custom_loader_skeleton.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/compare_teams_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/all_repo/winner_repo.dart';
import 'package:fantasy_app/bloc_files/winner/winner_cubit.dart';
import 'package:fantasy_app/main.dart';

//ignore: must_be_immutable
class CompareTeam extends StatefulWidget {
  String? from;
  String? matchId;
  String? compareId;
  String? userName;
  String? compareUserName;
  String? userTeamId;
  String? compareTeamId;
  String? compareSelectedTeam;
  String? userSelectedTeam;
  dynamic sportId;
  CompareTeam(
      {super.key,
      this.from,
      this.matchId,
      this.compareId,
      this.userName,
      this.compareUserName,
      this.userTeamId,
      this.compareTeamId,
      this.compareSelectedTeam,
      this.userSelectedTeam,
      this.sportId});

  @override
  State<CompareTeam> createState() => _CompareTeamState();
}

class _CompareTeamState extends State<CompareTeam> {
  final WinnerDetailsRepo winnerDetailsRepo = WinnerDetailsRepo();
  CompareTeamsModel? compareTeamData;

  @override
  void initState() {
    DeveloperModeChecker.checkAndShowDialog(context);
    DeveloperModeChecker.closeDialog(context); // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => WinnerCubit(winnerDetailsRepo),
      child: Scaffold(
        backgroundColor: inviteBackground,
        appBar: PreferredSize(
            preferredSize: const Size.fromHeight(55),
            child: GradientAppBar(
              title: '',
              titleWidget: Text(
                LocalizationService()
                    .getString('compareTeams', StringConstant.compareTeams),
                style: TextThemeFile.white18BoldKunnari(context),
              ),
              actions: [
                if (webViewData['compareTeamPoints'] != '')
                  GestureDetector(
                    onTap: () {
                      callNextScreen(context, AppRoute.webView,
                          argument: {'screenName': '16'});
                    },
                    child: SvgPicture.asset(
                      height: 30,
                      width: 30,
                      ImagePathConstant.pts,
                      colorFilter:
                          const ColorFilter.mode(white, BlendMode.srcIn),
                    ),
                  ),
                sbw(10)
              ],
            )),
        body: BlocListener<WinnerCubit, WinnerState>(
          listener: (context, state) {
            if (state is WinnerApi) {
              if (widget.from == "leaderboard") {
                Map<String, dynamic> formData = {
                  "matchId": widget.matchId,
                  "compareUserId": widget.compareId,
                  "compareUserTeamId": widget.compareTeamId,
                  "userTeamId": widget.userTeamId
                };
                //team selection api calling
                context.read<WinnerCubit>().teamsCompareParticularApi(formData);
              } else {
                context
                    .read<WinnerCubit>()
                    .teamsCompareApi(widget.matchId, widget.compareId);
              }
            }
            if (state is WinnerData) {
              compareTeamData = state.data;
            }
            if (state is WinnerError) {
              showTopSnackBar(
                  context, StringConstant.internalServerError, errorToast);
            }
          },
          child: BlocBuilder<WinnerCubit, WinnerState>(
            builder: (context, state) {
              if (state is WinnerInitial) {
                context.read<WinnerCubit>().api();
              }
              return (state is WinnerLoading)
                  ? CustomLoaderSkeleton(
                      listLength: 1,
                      widget: Container(
                        color: devinderColor.withOpacity(.2),
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(20),
                                color: devinderColor.withOpacity(.3),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            Container(
                                              height: 30,
                                              width: 30,
                                              decoration: BoxDecoration(
                                                  color: devinderColor,
                                                  shape: BoxShape.circle,
                                                  border: Border.all(
                                                      color: devinderColor
                                                          .withOpacity(.5),
                                                      width: 1)),
                                            ),
                                            sbw(15),
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Container(
                                                  width: 60,
                                                  height: 20,
                                                  color: devinderColor,
                                                ),
                                                sb(5),
                                                Container(
                                                  width: 40,
                                                  height: 20,
                                                  color: devinderColor,
                                                ),
                                              ],
                                            )
                                          ],
                                        ),
                                        Row(
                                          children: [
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.end,
                                              children: [
                                                Container(
                                                  width: 60,
                                                  height: 20,
                                                  color: devinderColor,
                                                ),
                                                sb(5),
                                                Container(
                                                  width: 40,
                                                  height: 20,
                                                  color: devinderColor,
                                                ),
                                              ],
                                            ),
                                            sbw(15),
                                            Container(
                                              height: 30,
                                              width: 30,
                                              decoration: BoxDecoration(
                                                  color: devinderColor,
                                                  shape: BoxShape.circle,
                                                  border: Border.all(
                                                      color: devinderColor
                                                          .withOpacity(.5),
                                                      width: 1)),
                                            ),
                                          ],
                                        )
                                      ],
                                    ),
                                    sb(10),
                                    Container(
                                      width: 60,
                                      height: 20,
                                      color: devinderColor,
                                    ),
                                    sb(5),
                                    Container(
                                      width: 160,
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                          color:
                                              dividerGradient2.withOpacity(.1),
                                          borderRadius:
                                              BorderRadius.circular(8)),
                                      child: Container(
                                        width: 120,
                                        height: 30,
                                        color: devinderColor,
                                      ),
                                    ),
                                    sb(5),
                                    Container(
                                      width: 160,
                                      height: 20,
                                      color: devinderColor,
                                    ),
                                    sb(5),
                                  ],
                                ),
                              ),
                              sb(15),
                              Container(
                                width: deviceWidth(context),
                                color: devinderColor.withOpacity(.3),
                                child: Column(
                                  children: [
                                    sb(10),
                                    Container(
                                      width: 120,
                                      height: 20,
                                      color: devinderColor,
                                    ),
                                    sb(5),
                                    Container(
                                      width: 160,
                                      height: 20,
                                      color: devinderColor,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(12.0),
                                      child: IntrinsicHeight(
                                        child: Row(
                                          children: [
                                            Expanded(
                                                child: Column(
                                              children:
                                                  List.generate(3, (index) {
                                                return Column(
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              bottom: 5.0,
                                                              right: 8,
                                                              top: 5),
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .start,
                                                        children: [
                                                          Container(
                                                            height: 28,
                                                            width: 28,
                                                            decoration: BoxDecoration(
                                                                color:
                                                                    devinderColor,
                                                                shape: BoxShape
                                                                    .circle,
                                                                border: Border.all(
                                                                    color: devinderColor
                                                                        .withOpacity(
                                                                            .5),
                                                                    width: 1)),
                                                          ),
                                                          sbw(5),
                                                          Expanded(
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Container(
                                                                  width: 100,
                                                                  height: 15,
                                                                  color:
                                                                      devinderColor,
                                                                ),
                                                                sb(2),
                                                                Container(
                                                                  width: 80,
                                                                  height: 15,
                                                                  color:
                                                                      devinderColor,
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          Container(
                                                            width: 20,
                                                            height: 20,
                                                            color:
                                                                devinderColor,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    divider()
                                                  ],
                                                );
                                              }),
                                            )),
                                            verticalDividerWithColor(
                                                devinderColor),
                                            Expanded(
                                                child: Column(
                                              children:
                                                  List.generate(3, (index) {
                                                return Column(
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              bottom: 5.0,
                                                              left: 8,
                                                              top: 5),
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .end,
                                                        children: [
                                                          Container(
                                                            width: 20,
                                                            height: 20,
                                                            color:
                                                                devinderColor,
                                                          ),
                                                          Expanded(
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .end,
                                                              children: [
                                                                Container(
                                                                  width: 100,
                                                                  height: 15,
                                                                  color:
                                                                      devinderColor,
                                                                ),
                                                                sb(2),
                                                                Container(
                                                                  width: 80,
                                                                  height: 15,
                                                                  color:
                                                                      devinderColor,
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          sbw(5),
                                                          Container(
                                                            height: 28,
                                                            width: 28,
                                                            decoration: BoxDecoration(
                                                                color:
                                                                    devinderColor,
                                                                shape: BoxShape
                                                                    .circle,
                                                                border: Border.all(
                                                                    color: devinderColor
                                                                        .withOpacity(
                                                                            .5),
                                                                    width: 1)),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    divider()
                                                  ],
                                                );
                                              }),
                                            )),
                                          ],
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              sb(15),
                              Container(
                                width: deviceWidth(context),
                                color: devinderColor.withOpacity(.3),
                                child: Column(
                                  children: [
                                    sb(10),
                                    Container(
                                      width: 120,
                                      height: 20,
                                      color: devinderColor,
                                    ),
                                    sb(5),
                                    Container(
                                      width: 160,
                                      height: 20,
                                      color: devinderColor,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(12.0),
                                      child: IntrinsicHeight(
                                        child: Row(
                                          children: [
                                            Expanded(
                                                child: Column(
                                              children:
                                                  List.generate(3, (index) {
                                                return Column(
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              bottom: 5.0,
                                                              right: 8,
                                                              top: 5),
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .start,
                                                        children: [
                                                          Container(
                                                            height: 28,
                                                            width: 28,
                                                            decoration: BoxDecoration(
                                                                color:
                                                                    devinderColor,
                                                                shape: BoxShape
                                                                    .circle,
                                                                border: Border.all(
                                                                    color: devinderColor
                                                                        .withOpacity(
                                                                            .5),
                                                                    width: 1)),
                                                          ),
                                                          sbw(5),
                                                          Expanded(
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Container(
                                                                  width: 100,
                                                                  height: 15,
                                                                  color:
                                                                      devinderColor,
                                                                ),
                                                                sb(2),
                                                                Container(
                                                                  width: 80,
                                                                  height: 15,
                                                                  color:
                                                                      devinderColor,
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          Container(
                                                            width: 20,
                                                            height: 20,
                                                            color:
                                                                devinderColor,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    divider()
                                                  ],
                                                );
                                              }),
                                            )),
                                            verticalDividerWithColor(
                                                devinderColor),
                                            Expanded(
                                                child: Column(
                                              children:
                                                  List.generate(3, (index) {
                                                return Column(
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              bottom: 5.0,
                                                              left: 8,
                                                              top: 5),
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .end,
                                                        children: [
                                                          Container(
                                                            width: 20,
                                                            height: 20,
                                                            color:
                                                                devinderColor,
                                                          ),
                                                          Expanded(
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .end,
                                                              children: [
                                                                Container(
                                                                  width: 100,
                                                                  height: 15,
                                                                  color:
                                                                      devinderColor,
                                                                ),
                                                                sb(2),
                                                                Container(
                                                                  width: 80,
                                                                  height: 15,
                                                                  color:
                                                                      devinderColor,
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          sbw(5),
                                                          Container(
                                                            height: 28,
                                                            width: 28,
                                                            decoration: BoxDecoration(
                                                                color:
                                                                    devinderColor,
                                                                shape: BoxShape
                                                                    .circle,
                                                                border: Border.all(
                                                                    color: devinderColor
                                                                        .withOpacity(
                                                                            .5),
                                                                    width: 1)),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    divider()
                                                  ],
                                                );
                                              }),
                                            )),
                                          ],
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              sb(15),
                              Container(
                                width: deviceWidth(context),
                                color: devinderColor.withOpacity(.3),
                                child: Column(
                                  children: [
                                    sb(10),
                                    Container(
                                      width: 120,
                                      height: 20,
                                      color: devinderColor,
                                    ),
                                    sb(5),
                                    Container(
                                      width: 160,
                                      height: 20,
                                      color: devinderColor,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(12.0),
                                      child: IntrinsicHeight(
                                        child: Row(
                                          children: [
                                            Expanded(
                                                child: Column(
                                              children:
                                                  List.generate(3, (index) {
                                                return Column(
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              bottom: 5.0,
                                                              right: 8,
                                                              top: 5),
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .start,
                                                        children: [
                                                          Container(
                                                            height: 28,
                                                            width: 28,
                                                            decoration: BoxDecoration(
                                                                color:
                                                                    devinderColor,
                                                                shape: BoxShape
                                                                    .circle,
                                                                border: Border.all(
                                                                    color: devinderColor
                                                                        .withOpacity(
                                                                            .5),
                                                                    width: 1)),
                                                          ),
                                                          sbw(5),
                                                          Expanded(
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Container(
                                                                  width: 100,
                                                                  height: 15,
                                                                  color:
                                                                      devinderColor,
                                                                ),
                                                                sb(2),
                                                                Container(
                                                                  width: 80,
                                                                  height: 15,
                                                                  color:
                                                                      devinderColor,
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          Container(
                                                            width: 20,
                                                            height: 20,
                                                            color:
                                                                devinderColor,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    divider()
                                                  ],
                                                );
                                              }),
                                            )),
                                            verticalDividerWithColor(
                                                devinderColor),
                                            Expanded(
                                                child: Column(
                                              children:
                                                  List.generate(3, (index) {
                                                return Column(
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              bottom: 5.0,
                                                              left: 8,
                                                              top: 5),
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .end,
                                                        children: [
                                                          Container(
                                                            width: 20,
                                                            height: 20,
                                                            color:
                                                                devinderColor,
                                                          ),
                                                          Expanded(
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .end,
                                                              children: [
                                                                Container(
                                                                  width: 100,
                                                                  height: 15,
                                                                  color:
                                                                      devinderColor,
                                                                ),
                                                                sb(2),
                                                                Container(
                                                                  width: 80,
                                                                  height: 15,
                                                                  color:
                                                                      devinderColor,
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          sbw(5),
                                                          Container(
                                                            height: 28,
                                                            width: 28,
                                                            decoration: BoxDecoration(
                                                                color:
                                                                    devinderColor,
                                                                shape: BoxShape
                                                                    .circle,
                                                                border: Border.all(
                                                                    color: devinderColor
                                                                        .withOpacity(
                                                                            .5),
                                                                    width: 1)),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    divider()
                                                  ],
                                                );
                                              }),
                                            )),
                                          ],
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  : SingleChildScrollView(
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(20),
                            color: white,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Row(
                                        children: [
                                          Container(
                                            height: 42,
                                            width: 42,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              border: Border.all(
                                                  color: myMatchCardBg,
                                                  width: 1),
                                            ),
                                            child: ClipOval(
                                              child: CachedNetworkImage(
                                                imageUrl: compareTeamData
                                                        ?.data
                                                        ?.currentUserDetails
                                                        ?.profilePhoto ??
                                                    ImagePathConstant
                                                        .networkImage2,
                                                fit: BoxFit.cover,
                                                errorWidget:
                                                    (context, url, err) =>
                                                        Image.network(
                                                            ImagePathConstant
                                                                .networkImage2),
                                              ),
                                            ),
                                          ),
                                          // CircleAvatar(radius: 22, backgroundColor: activeText.withOpacity(.3),
                                          //     backgroundImage:  NetworkImage(compareTeamData?.data?.currentUserDetails?.profilePhoto??ImagePathConstant.networkImage2,
                                          //     )
                                          // ),
                                          sbw(15),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                    compareTeamData
                                                            ?.data
                                                            ?.currentUserDetails
                                                            ?.fullName ??
                                                        "",
                                                    softWrap: true,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: TextThemeFile
                                                        .black12BoldPoppins(
                                                            context),
                                                    textAlign: TextAlign.left),
                                                sb(5),
                                                /* if(widget.from !="leaderboard")  */ IntrinsicWidth(
                                                  child: Container(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 8,
                                                        vertical: 4),
                                                    decoration: BoxDecoration(
                                                      color: lineUpDivider,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              3),
                                                    ),
                                                    child: Row(
                                                      children: [
                                                        Text(
                                                            widget.userName ??
                                                                widget
                                                                    .userSelectedTeam
                                                                    .toString(),
                                                            style: TextThemeFile
                                                                .black12NormalPoppins(
                                                                    context),
                                                            textAlign: TextAlign
                                                                .right),
                                                        sbw(2),
                                                        GestureDetector(
                                                            onTap: () {
                                                              showModalBottomSheet(
                                                                  constraints: const BoxConstraints(
                                                                      maxWidth:
                                                                          double
                                                                              .infinity),
                                                                  context:
                                                                      context,
                                                                  builder:
                                                                      (builder) {
                                                                    return Container(
                                                                        decoration: const BoxDecoration(
                                                                            color:
                                                                                white,
                                                                            borderRadius:
                                                                                BorderRadius.only(topLeft: Radius.circular(12.0), topRight: Radius.circular(12.0))),
                                                                        child: Column(
                                                                          mainAxisSize:
                                                                              MainAxisSize.min,
                                                                          children: [
                                                                            Container(
                                                                              padding: const EdgeInsets.all(12),
                                                                              decoration: BoxDecoration(color: activeText.withOpacity(.1), borderRadius: const BorderRadius.only(topLeft: Radius.circular(12.0), topRight: Radius.circular(12.0))),
                                                                              child: Row(
                                                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                                children: [
                                                                                  InkWell(
                                                                                    onTap: () {
                                                                                      pop(context);
                                                                                    },
                                                                                    child: const Icon(
                                                                                      Icons.clear,
                                                                                      size: 30,
                                                                                    ),
                                                                                  ),
                                                                                  Expanded(
                                                                                    child: Text(
                                                                                      LocalizationService().getString('selectOppositionTeam', StringConstant.selectOppositionTeam),
                                                                                      style: TextThemeFile.black12SemiBoldPoppins(context),
                                                                                      textAlign: TextAlign.center,
                                                                                    ),
                                                                                  ),
                                                                                  Container(),
                                                                                ],
                                                                              ),
                                                                            ),
                                                                            sb(5),
                                                                            ListView.builder(
                                                                              shrinkWrap: true,
                                                                              physics: const NeverScrollableScrollPhysics(),
                                                                              itemCount: compareTeamData?.data?.currentUserTeams?.length ?? 0,
                                                                              itemBuilder: (context, index) {
                                                                                return Column(
                                                                                  children: [
                                                                                    CustomListTile(
                                                                                      onTap: () {
                                                                                        setState(() {
                                                                                          widget.userName = compareTeamData?.data?.currentUserTeams?[index].userTeamName ?? "Team 1";
                                                                                        });
                                                                                        Map<String, dynamic> formData = {
                                                                                          "matchId": widget.matchId,
                                                                                          "compareUserId": widget.compareId,
                                                                                          "compareUserTeamId": compareTeamData?.data?.compareTeamId,
                                                                                          "userTeamId": compareTeamData?.data?.currentUserTeams?[index].id
                                                                                        };
                                                                                        pop(context);
                                                                                        //team selection api calling
                                                                                        context.read<WinnerCubit>().teamsCompareParticularApi(formData);
                                                                                      },
                                                                                      title: compareTeamData?.data?.currentUserTeams?[index].userTeamName ?? "",
                                                                                      titleTextStyle: compareTeamData?.data?.currentUserTeams?[index].isSelected == true ? TextThemeFile.green12BoldPoppins(context) : TextThemeFile.black12NormalPoppins(context),
                                                                                      widget: Text(
                                                                                        compareTeamData?.data?.currentUserTeams?[index].points.toString() ?? "",
                                                                                        style: compareTeamData?.data?.currentUserTeams?[index].isSelected == true ? TextThemeFile.green12BoldPoppins(context) : TextThemeFile.black12NormalPoppins(context),
                                                                                      ),
                                                                                    ),
                                                                                    divider(),
                                                                                    sb(5),
                                                                                  ],
                                                                                );
                                                                              },
                                                                            )
                                                                          ],
                                                                        ));
                                                                  });
                                                            },
                                                            child: compareTeamData
                                                                        ?.data
                                                                        ?.currentUserTeams
                                                                        ?.length ==
                                                                    1
                                                                ? Container()
                                                                : const Icon(
                                                                    Icons
                                                                        .keyboard_arrow_down_sharp,
                                                                  ))
                                                      ],
                                                    ),
                                                  ),
                                                )
                                              ],
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.end,
                                              children: [
                                                Text(
                                                  compareTeamData
                                                          ?.data
                                                          ?.compareUserDetails
                                                          ?.fullName ??
                                                      "",
                                                  softWrap: true,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: TextThemeFile
                                                      .black12BoldPoppins(
                                                          context),
                                                  textAlign: TextAlign.right,
                                                ),
                                                sb(5),
                                                /*if(widget.from !="leaderboard")  */ IntrinsicWidth(
                                                  child: Container(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 8,
                                                        vertical: 4),
                                                    decoration: BoxDecoration(
                                                      color: lineUpDivider,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              3),
                                                    ),
                                                    child: Row(
                                                      children: [
                                                        Text(
                                                            widget.compareUserName ??
                                                                widget
                                                                    .compareSelectedTeam
                                                                    .toString(),
                                                            style: TextThemeFile
                                                                .black12NormalPoppins(
                                                                    context),
                                                            textAlign: TextAlign
                                                                .right),
                                                        sbw(2),
                                                        GestureDetector(
                                                            onTap: () {
                                                              showModalBottomSheet(
                                                                  constraints: const BoxConstraints(
                                                                      maxWidth:
                                                                          double
                                                                              .infinity),
                                                                  context:
                                                                      context,
                                                                  builder:
                                                                      (builder) {
                                                                    return Container(
                                                                        decoration: const BoxDecoration(
                                                                            color:
                                                                                white,
                                                                            borderRadius:
                                                                                BorderRadius.only(topLeft: Radius.circular(12.0), topRight: Radius.circular(12.0))),
                                                                        child: Column(
                                                                          mainAxisSize:
                                                                              MainAxisSize.min,
                                                                          children: [
                                                                            Container(
                                                                              padding: const EdgeInsets.all(12),
                                                                              decoration: BoxDecoration(color: activeText.withOpacity(.1), borderRadius: const BorderRadius.only(topLeft: Radius.circular(12.0), topRight: Radius.circular(12.0))),
                                                                              child: Row(
                                                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                                children: [
                                                                                  InkWell(
                                                                                    onTap: () {
                                                                                      pop(context);
                                                                                    },
                                                                                    child: const Icon(
                                                                                      Icons.clear,
                                                                                      size: 30,
                                                                                    ),
                                                                                  ),
                                                                                  Expanded(
                                                                                    child: Text(
                                                                                      LocalizationService().getString('selectOppositionTeam', StringConstant.selectOppositionTeam),
                                                                                      style: TextThemeFile.black12SemiBoldPoppins(context),
                                                                                      textAlign: TextAlign.center,
                                                                                    ),
                                                                                  ),
                                                                                  Container(),
                                                                                ],
                                                                              ),
                                                                            ),
                                                                            sb(5),
                                                                            ListView.builder(
                                                                              shrinkWrap: true,
                                                                              physics: const NeverScrollableScrollPhysics(),
                                                                              itemCount: compareTeamData?.data?.compareUserTeams?.length ?? 0,
                                                                              itemBuilder: (context, index) {
                                                                                return Column(
                                                                                  children: [
                                                                                    CustomListTile(
                                                                                      onTap: () {
                                                                                        setState(() {
                                                                                          widget.compareUserName = compareTeamData?.data?.compareUserTeams?[index].userTeamName ?? "Team 1";
                                                                                        });
                                                                                        Map<String, dynamic> formData = {
                                                                                          "matchId": widget.matchId,
                                                                                          "compareUserId": widget.compareId,
                                                                                          "compareUserTeamId": compareTeamData?.data?.compareUserTeams?[index].id,
                                                                                          "userTeamId": compareTeamData?.data?.userTeamId
                                                                                        };
                                                                                        pop(context);
                                                                                        //api calling team selection winner
                                                                                        context.read<WinnerCubit>().teamsCompareParticularApi(formData);
                                                                                      },
                                                                                      title: compareTeamData?.data?.compareUserTeams?[index].userTeamName ?? "",
                                                                                      titleTextStyle: compareTeamData?.data?.compareUserTeams?[index].isSelected == true ? TextThemeFile.green12BoldPoppins(context) : TextThemeFile.black12NormalPoppins(context),
                                                                                      widget: Text(
                                                                                        compareTeamData?.data?.compareUserTeams?[index].points.toString() ?? "",
                                                                                        style: compareTeamData?.data?.compareUserTeams?[index].isSelected == true ? TextThemeFile.green12BoldPoppins(context) : TextThemeFile.black12NormalPoppins(context),
                                                                                      ),
                                                                                    ),
                                                                                    divider(),
                                                                                    sb(5),
                                                                                  ],
                                                                                );
                                                                              },
                                                                            )
                                                                          ],
                                                                        ));
                                                                  });
                                                            },
                                                            child: compareTeamData
                                                                        ?.data
                                                                        ?.compareUserTeams
                                                                        ?.length ==
                                                                    1
                                                                ? Container()
                                                                : const Icon(
                                                                    Icons
                                                                        .keyboard_arrow_down_sharp,
                                                                  ))
                                                      ],
                                                    ),
                                                  ),
                                                )
                                              ],
                                            ),
                                          ),
                                          sbw(15),
                                          Container(
                                            height: 42,
                                            width: 42,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              border: Border.all(
                                                  color: myMatchCardBg,
                                                  width: 1),
                                            ),
                                            child: ClipOval(
                                              child: CachedNetworkImage(
                                                imageUrl: compareTeamData
                                                        ?.data
                                                        ?.compareUserDetails
                                                        ?.profilePhoto ??
                                                    ImagePathConstant
                                                        .networkImage2,
                                                fit: BoxFit.cover,
                                                errorWidget:
                                                    (context, url, err) =>
                                                        Image.network(
                                                            ImagePathConstant
                                                                .networkImage2),
                                              ),
                                            ),
                                          ),
                                          // CircleAvatar(radius: 22,
                                          //     backgroundColor: activeText.withOpacity(.1),
                                          //     backgroundImage: NetworkImage(compareTeamData?.data?.compareUserDetails?.profilePhoto??ImagePathConstant.networkImage2,
                                          //     )
                                          // ),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                                sb(10),
                                Text(
                                    LocalizationService().getString(
                                        'totalPoints',
                                        StringConstant.totalPoints),
                                    style:
                                        TextThemeFile.activeText12MediumPoppins(
                                            context)),
                                sb(5),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                        width: 80,
                                        padding: const EdgeInsets.all(12),
                                        decoration: BoxDecoration(
                                            color: dividerGradient2
                                                .withOpacity(.1),
                                            borderRadius:
                                                const BorderRadius.only(
                                                    topLeft: Radius.circular(8),
                                                    bottomLeft:
                                                        Radius.circular(8))),
                                        child: Text(
                                          compareTeamData
                                                  ?.data?.totalPoints?.userTeam
                                                  .toString() ??
                                              "",
                                          textAlign: TextAlign.center,
                                          style: TextThemeFile
                                              .black10SemiBoldPoppins(context),
                                        )),
                                    Container(
                                        width: 80,
                                        padding: const EdgeInsets.all(12),
                                        decoration: BoxDecoration(
                                            color: dividerGradient2
                                                .withOpacity(.05),
                                            borderRadius:
                                                const BorderRadius.only(
                                                    topRight:
                                                        Radius.circular(8),
                                                    bottomRight:
                                                        Radius.circular(8))),
                                        child: Text(
                                          compareTeamData?.data?.totalPoints
                                                  ?.compareTeam
                                                  .toString() ??
                                              "",
                                          textAlign: TextAlign.center,
                                          style: TextThemeFile
                                              .black10SemiBoldPoppins(context),
                                        )),
                                  ],
                                ),
                                sb(5),
                                RichText(
                                    text: TextSpan(children: [
                                  TextSpan(
                                    text:
                                        "${compareTeamData?.data?.totalPoints?.totalPointsMessage1 ?? ""} ",
                                    style: TextThemeFile
                                        .black14SemiBoldPoppinsFixed(context),
                                  ),
                                  TextSpan(
                                    text: compareTeamData?.data?.totalPoints
                                        ?.totalPointsMessage2,
                                    style: compareTeamData
                                                ?.data?.totalPoints?.flagCode ==
                                            "red"
                                        ? TextThemeFile.textRed14Bold(context)
                                        : TextThemeFile.green14BoldPoppins(
                                            context),
                                  ),
                                ])),
                                sb(15),
                              ],
                            ),
                          ),
                          sb(15),
                          PlayerComparisonWidget(
                            compareData: compareTeamData?.data?.diffPlayers,
                            titleKey: 'diffPlayers',
                            titleStringConstant: StringConstant.diffPlayers,
                            message1Key: compareTeamData
                                    ?.data?.diffPlayers?.diffPlayersMessage1 ??
                                "",
                            message2Key: compareTeamData
                                    ?.data?.diffPlayers?.diffPlayersMessage2 ??
                                "",
                            message3Key: compareTeamData
                                    ?.data?.diffPlayers?.diffPlayersMessage3 ??
                                "",
                            matchId: widget.matchId ?? "",
                            sportId: widget.sportId,
                            teamId: compareTeamData?.data?.userTeamId ?? "",
                            compareTeamId:
                                compareTeamData?.data?.compareTeamId ?? "",
                          ),
                          PlayerComparisonWidget(
                            compareData: compareTeamData?.data?.diffCaps,
                            titleKey: 'commonPlayerDiffCaps',
                            titleStringConstant:
                                StringConstant.commonPlayerDiffCaps,
                            message1Key: compareTeamData
                                    ?.data?.diffCaps?.diffCapMessage1 ??
                                "",
                            message2Key: compareTeamData
                                    ?.data?.diffCaps?.diffCapMessage2 ??
                                "",
                            message3Key: compareTeamData
                                    ?.data?.diffCaps?.diffCapMessage3 ??
                                "",
                            matchId: widget.matchId ?? "",
                            sportId: widget.sportId,
                            teamId: compareTeamData?.data?.userTeamId ?? "",
                            compareTeamId:
                                compareTeamData?.data?.compareTeamId ?? "",
                          ),
                          sb(15),
                          compareTeamData?.data?.commonPlayers?.isEmpty ?? true
                              ? Container()
                              : Container(
                                  width: deviceWidth(context),
                                  color: white,
                                  child: Column(
                                    children: [
                                      sb(5),
                                      Text(
                                          LocalizationService().getString(
                                              'commonPlayer',
                                              StringConstant.commonPlayer),
                                          style: TextThemeFile
                                              .black14SemiBoldPoppinsFixed(
                                                  context)),
                                      sb(5),
                                      Text(
                                          compareTeamData
                                                  ?.data?.totalCommonPoints
                                                  .toString() ??
                                              "",
                                          style: TextThemeFile
                                              .activeText12MediumPoppins(
                                                  context)),
                                      sb(15),
                                      Padding(
                                        padding: const EdgeInsets.all(12.0),
                                        child: Row(
                                          children: [
                                            Expanded(
                                              child: Column(
                                                children: List.generate(
                                                    compareTeamData
                                                            ?.data
                                                            ?.commonPlayers
                                                            ?.length ??
                                                        0, (index) {
                                                  return Column(
                                                    children: [
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                                bottom: 5.0,
                                                                top: 5),
                                                        child: Row(
                                                          children: [
                                                            GestureDetector(
                                                              onTap: () {
                                                                callNextScreen(
                                                                    context,
                                                                    AppRoute
                                                                        .playerInfo,
                                                                    argument: {
                                                                      'player': compareTeamData
                                                                          ?.data
                                                                          ?.commonPlayers?[index],
                                                                      'matchId':
                                                                          widget
                                                                              .matchId,
                                                                      'playerFullInfo':
                                                                          false,
                                                                      'teamId': compareTeamData
                                                                          ?.data
                                                                          ?.userTeamId,
                                                                      'sportId':
                                                                          (widget.sportId -
                                                                              1)
                                                                    });
                                                              },
                                                              child: compareTeamData
                                                                              ?.data
                                                                              ?.commonPlayers?[
                                                                                  index]
                                                                              .isUserCaptain ==
                                                                          true ||
                                                                      compareTeamData
                                                                              ?.data
                                                                              ?.commonPlayers?[index]
                                                                              .isUserViceCaptain ==
                                                                          true
                                                                  ? Stack(
                                                                      clipBehavior:
                                                                          Clip.none,
                                                                      children: [
                                                                        CircleAvatar(
                                                                          radius:
                                                                              22,
                                                                          backgroundColor:
                                                                              activeText.withOpacity(.1),
                                                                          backgroundImage:
                                                                              NetworkImage(compareTeamData?.data?.commonPlayers?[index].image ?? ImagePathConstant.networkImage2),
                                                                        ),
                                                                        Positioned(
                                                                          left:
                                                                              -3,
                                                                          top:
                                                                              -3,
                                                                          child:
                                                                              Container(
                                                                            height:
                                                                                20,
                                                                            width:
                                                                                20,
                                                                            padding:
                                                                                const EdgeInsets.all(3),
                                                                            decoration:
                                                                                BoxDecoration(
                                                                              borderRadius: BorderRadius.circular(16),
                                                                              color: mainColor,
                                                                            ),
                                                                            child:
                                                                                Center(
                                                                              child: Text(
                                                                                compareTeamData?.data?.commonPlayers?[index].isUserCaptain == true ? "C" : "VC",
                                                                                style: TextThemeFile.white8MediumPoppins(context),
                                                                                textAlign: TextAlign.center,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    )
                                                                  : CircleAvatar(
                                                                      radius:
                                                                          22,
                                                                      backgroundColor:
                                                                          activeText
                                                                              .withOpacity(.1),
                                                                      backgroundImage: NetworkImage(compareTeamData
                                                                              ?.data
                                                                              ?.commonPlayers?[index]
                                                                              .image ??
                                                                          ImagePathConstant.networkImage2),
                                                                    ),
                                                            ),
                                                            sbw(5),
                                                            Expanded(
                                                              child: Column(
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  Text(
                                                                    compareTeamData
                                                                            ?.data
                                                                            ?.commonPlayers?[index]
                                                                            .nickName ??
                                                                        "",
                                                                    style: TextThemeFile
                                                                        .black12BoldPoppins(
                                                                            context),
                                                                    maxLines: 1,
                                                                    overflow:
                                                                        TextOverflow
                                                                            .ellipsis,
                                                                  ),
                                                                  Text(
                                                                    "${compareTeamData?.data?.commonPlayers?[index].teamSName ?? ""} ${compareTeamData?.data?.commonPlayers?[index].role == "" ? "" : "-"} ${compareTeamData?.data?.commonPlayers?[index].role}",
                                                                    style: TextThemeFile
                                                                        .activeText10NormalPoppins(
                                                                            context),
                                                                    maxLines: 1,
                                                                    overflow:
                                                                        TextOverflow
                                                                            .ellipsis,
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      Container(
                                                        height: 1,
                                                        width: deviceWidth(
                                                            context),
                                                        color: arrowBackground,
                                                      )
                                                    ],
                                                  );
                                                }),
                                              ),
                                            ),
                                            Expanded(
                                              child: Column(
                                                children: List.generate(
                                                    compareTeamData
                                                            ?.data
                                                            ?.commonPlayers
                                                            ?.length ??
                                                        0, (index) {
                                                  return Column(
                                                    children: [
                                                      Container(
                                                        height: 54,
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                                horizontal: 8),
                                                        child: compareTeamData
                                                                        ?.data
                                                                        ?.commonPlayers?[
                                                                            index]
                                                                        .isUserCaptain ==
                                                                    true ||
                                                                compareTeamData
                                                                        ?.data
                                                                        ?.commonPlayers?[
                                                                            index]
                                                                        .isUserViceCaptain ==
                                                                    true
                                                            ? Column(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .center,
                                                                children: [
                                                                  Text(
                                                                    compareTeamData
                                                                            ?.data
                                                                            ?.commonPlayers?[index]
                                                                            .points
                                                                            .toString() ??
                                                                        "",
                                                                    style: TextThemeFile
                                                                        .black12BoldPoppins(
                                                                            context),
                                                                    textAlign:
                                                                        TextAlign
                                                                            .center,
                                                                    maxLines: 1,
                                                                    overflow:
                                                                        TextOverflow
                                                                            .ellipsis,
                                                                  ),
                                                                  Text(
                                                                    compareTeamData?.data?.commonPlayers?[index].isUserCaptain ==
                                                                            true
                                                                        ? compareTeamData
                                                                            ?.data
                                                                            ?.commonPlayers![
                                                                                index]
                                                                            .captainPointsString
                                                                        : compareTeamData
                                                                            ?.data
                                                                            ?.commonPlayers![index]
                                                                            .viceCaptainPointsString,
                                                                    style: TextThemeFile
                                                                        .activeText9Poppins(
                                                                            context),
                                                                    textAlign:
                                                                        TextAlign
                                                                            .center,
                                                                    maxLines: 1,
                                                                    overflow:
                                                                        TextOverflow
                                                                            .ellipsis,
                                                                  ),
                                                                ],
                                                              )
                                                            : Center(
                                                                child: Text(
                                                                compareTeamData
                                                                        ?.data
                                                                        ?.commonPlayers?[
                                                                            index]
                                                                        .points
                                                                        .toString() ??
                                                                    "",
                                                                style: TextThemeFile
                                                                    .black12BoldPoppins(
                                                                        context),
                                                                textAlign:
                                                                    TextAlign
                                                                        .center,
                                                                maxLines: 1,
                                                                overflow:
                                                                    TextOverflow
                                                                        .ellipsis,
                                                              )),
                                                      ),
                                                      Container(
                                                        height: 1,
                                                        width: deviceWidth(
                                                            context),
                                                        color: arrowBackground,
                                                      )
                                                    ],
                                                  );
                                                }),
                                              ),
                                            ),
                                            Expanded(
                                              child: Column(
                                                children: List.generate(
                                                    compareTeamData
                                                            ?.data
                                                            ?.commonPlayers
                                                            ?.length ??
                                                        0, (index) {
                                                  return Column(
                                                    children: [
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                                bottom: 5.0,
                                                                top: 5),
                                                        child: Row(
                                                          children: [
                                                            Expanded(
                                                              child: Column(
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .end,
                                                                children: [
                                                                  Text(
                                                                    compareTeamData
                                                                            ?.data
                                                                            ?.commonPlayers?[index]
                                                                            .nickName ??
                                                                        "",
                                                                    style: TextThemeFile
                                                                        .black12BoldPoppins(
                                                                            context),
                                                                    textAlign:
                                                                        TextAlign
                                                                            .right,
                                                                    maxLines: 1,
                                                                    overflow:
                                                                        TextOverflow
                                                                            .ellipsis,
                                                                  ),
                                                                  Text(
                                                                    "${compareTeamData?.data?.commonPlayers?[index].teamSName ?? ""} ${compareTeamData?.data?.commonPlayers?[index].role == "" ? "" : "-"} ${compareTeamData?.data?.commonPlayers?[index].role}",
                                                                    style: TextThemeFile
                                                                        .activeText10NormalPoppins(
                                                                            context),
                                                                    textAlign:
                                                                        TextAlign
                                                                            .right,
                                                                    maxLines: 1,
                                                                    overflow:
                                                                        TextOverflow
                                                                            .ellipsis,
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                            sbw(5),
                                                            GestureDetector(
                                                              onTap: () {
                                                                callNextScreen(
                                                                    context,
                                                                    AppRoute
                                                                        .playerInfo,
                                                                    argument: {
                                                                      'player': compareTeamData
                                                                          ?.data
                                                                          ?.commonPlayers?[index],
                                                                      'matchId':
                                                                          widget
                                                                              .matchId,
                                                                      'playerFullInfo':
                                                                          false,
                                                                      'teamId': compareTeamData
                                                                          ?.data
                                                                          ?.compareTeamId,
                                                                      'sportId':
                                                                          (widget.sportId -
                                                                              1)
                                                                    });
                                                              },
                                                              child: compareTeamData
                                                                              ?.data
                                                                              ?.commonPlayers?[
                                                                                  index]
                                                                              .isUserCaptain ==
                                                                          true ||
                                                                      compareTeamData
                                                                              ?.data
                                                                              ?.commonPlayers?[index]
                                                                              .isUserViceCaptain ==
                                                                          true
                                                                  ? Stack(
                                                                      clipBehavior:
                                                                          Clip.none,
                                                                      children: [
                                                                        CircleAvatar(
                                                                          radius:
                                                                              22,
                                                                          backgroundColor:
                                                                              activeText.withOpacity(.1),
                                                                          backgroundImage:
                                                                              NetworkImage(compareTeamData?.data?.commonPlayers?[index].image ?? ImagePathConstant.networkImage2),
                                                                        ),
                                                                        Positioned(
                                                                          left:
                                                                              -3,
                                                                          top:
                                                                              -3,
                                                                          child:
                                                                              Container(
                                                                            height:
                                                                                20,
                                                                            width:
                                                                                20,
                                                                            padding:
                                                                                const EdgeInsets.all(3),
                                                                            decoration:
                                                                                BoxDecoration(
                                                                              borderRadius: BorderRadius.circular(16),
                                                                              color: mainColor,
                                                                            ),
                                                                            child:
                                                                                Center(
                                                                              child: Text(
                                                                                compareTeamData?.data?.commonPlayers?[index].isUserCaptain == true ? "C" : "VC",
                                                                                style: TextThemeFile.white8MediumPoppins(context),
                                                                                textAlign: TextAlign.center,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    )
                                                                  : CircleAvatar(
                                                                      radius:
                                                                          22,
                                                                      backgroundColor:
                                                                          activeText
                                                                              .withOpacity(.1),
                                                                      backgroundImage: NetworkImage(compareTeamData
                                                                              ?.data
                                                                              ?.commonPlayers?[index]
                                                                              .image ??
                                                                          ImagePathConstant.networkImage2),
                                                                    ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      Container(
                                                        height: 1,
                                                        width: deviceWidth(
                                                            context),
                                                        color: arrowBackground,
                                                      )
                                                    ],
                                                  );
                                                }),
                                              ),
                                            ),
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                )
                        ],
                      ),
                    );
            },
          ),
        ),
      ),
    );
  }
}

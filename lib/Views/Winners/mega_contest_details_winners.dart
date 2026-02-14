import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_loader_skeleton.dart';
import 'package:fantasy_app/Custom/custom_single_winner_card.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/winner_details_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/all_repo/winner_repo.dart';
import 'package:fantasy_app/bloc_files/winner/winner_cubit.dart';
import 'package:fantasy_app/main.dart';

class MegaContestDetailsWinners extends StatefulWidget {
  final String? matchId;
  final dynamic sportList;
  const MegaContestDetailsWinners({super.key, this.matchId,this.sportList});
  @override
  State<MegaContestDetailsWinners> createState() => _MegaContestDetailsWinnersState();
}

class _MegaContestDetailsWinnersState extends State<MegaContestDetailsWinners> {
  int selectedIndex = 0; // Default selected index
  List<String> filterList = [];
  WinnerDetailsRepo winnerDetailsRepo = WinnerDetailsRepo();
  WinnerDetailsModel winnerDetailsModel = WinnerDetailsModel();
  List<LeaderboardData>? leaderboardData;
  String getYearFromDate(String? createdAt) {
    if (createdAt != null && createdAt.isNotEmpty) {
      DateTime dateTime = DateTime.parse(createdAt); // Parse the string to DateTime
      return dateTime.year.toString();
    }
    return 'Unknown Year';
  }
  final ScrollController _scrollController = ScrollController();
  // for manage scroll on tap of contest
  void _scrollToIndex(int index) {
    double itemWidth = 100; // Set this to the actual width of each item (can calculate dynamically)
    double screenWidth = deviceWidth(context);
    double offset = (index * itemWidth) - (screenWidth /4) + (itemWidth /4);
    _scrollController.animateTo(
      offset,  curve: Curves.easeInOut,
      duration: const Duration(milliseconds: 100),
    );
  }

  @override
  void initState() {
    DeveloperModeChecker.checkAndShowDialog(context);
    DeveloperModeChecker.closeDialog(context);// TODO: implement initState
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => WinnerCubit(winnerDetailsRepo),
      child: Scaffold(
        backgroundColor: bodyBg,
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(55),
          child: GradientAppBar(
            title: LocalizationService().getString('megaContestWinner',StringConstant.megaContestWinner).toUpperCase(),
            actions: [
             if(webViewData['megaContestShare'] != '') Container(
                  height: 20, width: 20,
                  margin: const EdgeInsets.only(right: 16),
                  child: SvgPicture.asset(
                    ImagePathConstant.shareIcon,
                  ))
            ],
          ),
        ),
        body: BlocListener<WinnerCubit, WinnerState>(
          listener: (context, state) {
            if (state is WinnerApi) {
              //api calling winnerDetailsApi with match id
              context.read<WinnerCubit>().winnerDetailsApi(widget.matchId);
            }
            if (state is WinnerData) {
              //winner data get from api and set state for manage scroll on tap
              setState(() {
                winnerDetailsModel = state.data;
                leaderboardData = winnerDetailsModel.data?.contestDocs?[selectedIndex].leaderboardData ??[];
              });
            }
            if (state is WinnerError) {
              //report error message
              showTopSnackBar(context, StringConstant.internalServerError, errorToast);
            }
          },
          child: BlocBuilder<WinnerCubit, WinnerState>(
            builder: (context, state) {
              if (state is WinnerInitial) {
                context.read<WinnerCubit>().api();
              }
              return (state is WinnerLoading )
                  ? CustomLoaderSkeleton(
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
                          padding: const EdgeInsets.fromLTRB(16, 6, 16, 10),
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
                                          child: Align(alignment: Alignment.center,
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
                            Container(height: 2, margin: const EdgeInsets.only(top: 8), color: devinderColor,),
                            Container(padding: const EdgeInsets.fromLTRB(16, 2, 0, 2),
                                alignment: Alignment.centerLeft, color: devinderColor,
                                child: Row(
                                  children: [
                                    Container(width: 20,height: 20, color: devinderColor,) ,
                                    sbw(4),
                                    Container(width: 100, height: 20,color: devinderColor,) ,
                                  ],
                                )),
                          ],
                        ),
                        Container(alignment: Alignment.centerLeft,
                          padding:const  EdgeInsets.fromLTRB(8, 0, 8, 0),
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: List.generate(5 , (index) {
                                return Container(
                                  margin: const EdgeInsets.only(left: 8, right: 8, top: 10),
                                  width: deviceWidth(context) * 0.25,
                                  alignment: Alignment.center, color: devinderColor,
                                  child: Column(
                                    children: [
                                      Container(width: 40, color: devinderColor,),
                                      Container(height: 40, width: 40,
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
                                        alignment: Alignment.center, width: deviceWidth(context) * 0.2,
                                        padding: const EdgeInsets.only(top: 2, bottom: 2,left: 10,right: 10),
                                        decoration: const BoxDecoration(
                                            color:  devinderColor,
                                            borderRadius: BorderRadius.only(
                                                bottomRight: Radius.circular(8),
                                                bottomLeft: Radius.circular(8))),
                                        child:Container(width: 150,height: 20, color: devinderColor,) ,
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
                  listLength: 5) :SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.fromLTRB(0, 8, 0, 14),
                      margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                      decoration: BoxDecoration(color: white,
                          borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(8),
                              topRight: Radius.circular(8)),
                          border: Border.all(color: arrowBackground, width: 1)),
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Flexible(
                                  child: Text(winnerDetailsModel.data?.seriesName ?? "",
                                    style: TextThemeFile.activeText10Poppins(context),
                                  ),
                                ),
                                Text(
                                  winnerDetailsModel.data?.startDate != null && winnerDetailsModel.data!.startDate!.isNotEmpty
                                      ? formatDateToIST(int.parse(winnerDetailsModel.data!.startDate!), format: 'dd MMM, hh:mm a')
                                      : 'Invalid date',
                                  style: TextThemeFile.activeText10Poppins(context),
                                )
                              ],
                            ),
                          ),
                          divider(),
                          Container(padding: const EdgeInsets.fromLTRB(16, 6, 16, 0),
                            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Flexible(
                                  child: Text(winnerDetailsModel.data?.team1?.teamName ?? "",
                                      style:TextThemeFile.black10PoppinsRegular(context),
                                    overflow: TextOverflow.ellipsis
                                  ),
                                ),
                                Flexible(
                                  child: Text(overflow: TextOverflow.ellipsis,
                                    winnerDetailsModel.data?.team2?.teamName ?? "",
                                    style: TextThemeFile.black10PoppinsRegular(context),
                                  ),
                                )
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                    height: getHeight(40, context), width: getWidth(40, context),
                                    child: CachedNetworkImage(
                                        imageUrl: winnerDetailsModel.data?.team1?.image ==""
                                            ? ImagePathConstant.teamDummyImage
                                            : winnerDetailsModel.data?.team1?.image??ImagePathConstant.teamDummyImage,
                                      fit: BoxFit.contain,
                                        errorWidget: (context, url, error) => Image.network(ImagePathConstant.teamDummyImage)
                                    )
                                  ),
                                sbw(4),
                                Expanded(
                                    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          winnerDetailsModel.data?.team1?.teamSName ?? "",
                                          style: TextThemeFile.black14SemiBoldPoppins(context),
                                        ),
                                        Expanded(child: Align(
                                          alignment: Alignment.center,
                                          child: Text(StringConstant.vs, style:TextThemeFile.black14MediumPoppins(context),
                                          ),
                                        )),
                                        Text(
                                          winnerDetailsModel.data?.team2?.teamSName ?? "",
                                          style:TextThemeFile.black14SemiBoldPoppins(context),
                                        )
                                      ],
                                    )),
                                sbw(4),
                                SizedBox(
                                    height: getHeight(40, context), width: getWidth(40, context),
                                    child: CachedNetworkImage(imageUrl: winnerDetailsModel.data?.team2?.image ==""
                                        ? ImagePathConstant.teamDummyImage
                                        : winnerDetailsModel.data?.team2?.image??ImagePathConstant.teamDummyImage,
                                      fit: BoxFit.contain,
                                        errorWidget: (context, url, error) => Image.network(ImagePathConstant.teamDummyImage)
                                    )
                                 ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(alignment: Alignment.centerRight,
                      margin: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                      padding: const EdgeInsets.fromLTRB(0, 4, 16, 4),
                      decoration: BoxDecoration(color: fieldBoxBg,
                        border: Border(
                            bottom: BorderSide(color: arrowBackground, width: 1),
                            left: BorderSide(color: arrowBackground, width: 1),
                            right: BorderSide(color: arrowBackground, width: 1)),
                        borderRadius: const BorderRadius.only(
                            bottomLeft: Radius.circular(8),
                            bottomRight: Radius.circular(8)),
                      ),
                      child: Text( LocalizationService().getString('legendTeam',StringConstant.legendTeam),
                        style: TextThemeFile.activeText10Poppins(context),
                      ),
                    ),
                    // Contest Selection Row
                    Container(margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                            child: SingleChildScrollView(
                              controller: _scrollController, scrollDirection: Axis.horizontal,
                              child: Row(
                                children: List.generate(
                                    winnerDetailsModel.data?.contestDocs?.length ??
                                        0, (index) {
                                  bool isSelected = index == selectedIndex;
                                  return InkWell(
                                    overlayColor: WidgetStateColor.transparent,
                                    onTap: () {
                                      setState(() {
                                        selectedIndex = index;
                                        leaderboardData = winnerDetailsModel
                                            .data?.contestDocs?[index].leaderboardData;
                                      });
                                      _scrollToIndex(index); // Scroll to the tapped index
                                    },
                                    child: Container(
                                      margin: const EdgeInsets.only(left: 5, right: 5),
                                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                                      decoration: BoxDecoration(
                                        color: isSelected ? blackBg : white,
                                        borderRadius: BorderRadius.circular(73),
                                        border: Border.all(
                                            color: arrowBackground, width: 1),
                                      ),
                                      child: Column(
                                        children: [
                                          RichText(
                                            text: TextSpan(
                                              children: [
                                                TextSpan(
                                                  text: StringConstant.rupeesTitle,
                                                  style: TextStyle(
                                                    color: isSelected ? white : black,
                                                    fontSize: ResponsiveUtil.textSize(context, 14),
                                                  ),
                                                ),
                                                TextSpan(
                                                  text: "${formatToIndianCurrency(winnerDetailsModel.data?.contestDocs?[index].totalWinnigAmount)} Contest",
                                                  style: TextStyle(
                                                    color: isSelected ? white : black,
                                                    fontSize: ResponsiveUtil.textSize(context, 14),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                }),
                              ),
                            ),
                          ),
                    // Leaderboard ListView
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const ScrollPhysics(),
                      itemCount: leaderboardData?.length ?? 0,
                      itemBuilder: (context, index) {
                        final winnerList = leaderboardData;
                        return leaderboardData?[index].userDetails?.sId==null?Container():CustomSingleWinnerCard(
                          onTapUser: (){
                            if(leaderboardData?[index].userDetails?.sId!=userId) {
                              callNextScreen(
                                  context, AppRoute.winnerProfile,argument: {'userId': leaderboardData?[index].userDetails?.sId, 'sportList':  widget.sportList}
                              );
                            } else{
                              callNextScreen(
                                  context, AppRoute.myProfilePage,argument: {'userId': leaderboardData?[index].userDetails?.sId,'fromScreen':"Winner"}
                              );
                            }
                          },
                          winnerImageUrl: winnerList?[index].userDetails?.profilePhoto ?? ImagePathConstant.networkImage2,
                          wonTeamName: winnerList?[index].userTeamName ?? "",
                          userName:winnerList?[index].userDetails?.userTeamName ?? 'User Name',
                          fullName: winnerList?[index].userDetails?.fullName ?? "",
                          playSince: getYearFromDate(winnerList?[index].userDetails?.createdAt ??""),
                          rank: winnerList?[index].rank.toString() ?? "",
                          winningAmount: winnerList?[index].prize.toString() ?? "",
                        );
                      },
                    ),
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

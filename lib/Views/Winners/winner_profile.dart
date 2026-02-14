import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:intl/intl.dart';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_common_matches_card.dart';
import 'package:fantasy_app/Custom/custom_list_tile.dart';
import 'package:fantasy_app/Custom/custom_loader_skeleton.dart';
import 'package:fantasy_app/Custom/custom_recently_played_card.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/team_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/Model/winners_compare_details_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/all_repo/winner_repo.dart';
import 'package:fantasy_app/bloc_files/winner/winner_cubit.dart';
import 'package:fantasy_app/main.dart';
import 'package:share_plus/share_plus.dart';

//ignore: must_be_immutable
class WinnerProfile extends StatelessWidget {
  final dynamic userId;
  final dynamic sportList;
  WinnerProfile({super.key, required this.userId, required this.sportList});
  final WinnerDetailsRepo winnerDetailsRepo = WinnerDetailsRepo();
  CompareModel? winnersCompareDetailsModel;
  String? formattedDateUser;
  String? formattedDateWinner;
  dynamic progress=0.0;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => WinnerCubit(winnerDetailsRepo),
      child: BlocListener<WinnerCubit, WinnerState>(
        listener: (context, state) {
          if (state is WinnerApi) {
            //api call winner profile details using id
            context.read<WinnerCubit>().winnerCompareDetailsApi(userId);
          }
          if (state is WinnerData) {
            //initialize the model and get data from api in success state
            winnersCompareDetailsModel = state.data;
            //date parsed for joined user
            DateTime parsedDate = DateTime.parse(winnersCompareDetailsModel
                    ?.data?.userData?.userDetails?.createdAt ?? "");
            formattedDateUser = DateFormat('MMM yyyy').format(parsedDate);
            //date parsed for joined winner
            DateTime parsedDateWinner = DateTime.parse(
                winnersCompareDetailsModel?.data?.compareData?.userDetails?.createdAt ?? "");
            formattedDateWinner = DateFormat('MMM yyyy').format(parsedDateWinner);
            //calculate progress value - comparing data of user and winner
            String percentageValue = winnersCompareDetailsModel!.data!.percentage!.comparepercentage!.replaceAll("%", "");
            double progressValue = double.parse(percentageValue) / 100;
            progress = progressValue;
          }
          if (state is WinnerError) {
            //throws error message
            showTopSnackBar(context, StringConstant.internalServerError, errorToast);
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
            if (state is WinnerData) {
              //initialize the model and get data from api in success state
              winnersCompareDetailsModel = state.data;
              //date parsed for joined user
              DateTime parsedDate = DateTime.parse(winnersCompareDetailsModel
                  ?.data?.userData?.userDetails?.createdAt ?? "");
              formattedDateUser = DateFormat('MMM yyyy').format(parsedDate);
              //date parsed for joined winner
              DateTime parsedDateWinner = DateTime.parse(
                  winnersCompareDetailsModel?.data?.compareData?.userDetails?.createdAt ?? "");
              formattedDateWinner = DateFormat('MMM yyyy').format(parsedDateWinner);
              //calculate progress value - comparing data of user and winner
              String percentageValue = winnersCompareDetailsModel!.data!.percentage!.comparepercentage!.replaceAll("%", "");
              double progressValue = double.parse(percentageValue) / 100;
              progress = progressValue;
            }
            return Scaffold(
                backgroundColor: bodyBg,
                extendBodyBehindAppBar: true,
                appBar: AppBar(elevation: 0,
                  backgroundColor: transparent,
                  leading: Padding(
                    padding: const EdgeInsets.only(left: 16.0),
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: const Icon(
                        Icons.arrow_back_ios, color: white,
                      ),
                    ),
                  ),
                  title: Text( LocalizationService().getString('winnerProfile',StringConstant.winnerProfile),
                    style: TextThemeFile.white18BoldKunnari(context),
                  ),
                  flexibleSpace: FlexibleSpaceBar(
                    background: Image.asset(
                      ImagePathConstant.backAppBar, fit: BoxFit.cover,
                    ),
                  ),
                  actions: [
                   GestureDetector(
                      onTap: () {
                        shareWinnerProfile(winnersCompareDetailsModel
                            ?.data?.compareData?.userDetails
                            ?.fullName.toString() ?? "",winnersCompareDetailsModel
                            ?.data?.compareData?.winRate ?? "",winnersCompareDetailsModel
                            ?.data?.compareData?.userDetails?.sId??'');
                      },
                      child:SvgPicture.asset(
                        ImagePathConstant.shareIcon,
                      )
                    ),
                    sbw(10),
                    GestureDetector(
                      onTap: () {
                        showModalBottomSheet(constraints:
                                const BoxConstraints(maxWidth: double.infinity),
                            context: context, builder: (builder) {
                              return Container(
                                  decoration: const BoxDecoration(color: white,
                                      borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(1.0),
                                          topRight: Radius.circular(1.0))),
                                  child: Column(mainAxisSize: MainAxisSize.min,
                                    children: [
                                      sb(10),
                                      CustomListTile(
                                        onTap: () {
                                          pop(context);
                                          callNextScreen(
                                              context, AppRoute.reportProfile,argument: {'reportUserId':userId});
                                        },
                                        title:LocalizationService().getString('reportProfile',StringConstant.reportProfile),
                                        leadingIconPath: ImagePathConstant.reportProfile,
                                      ),
                                      sb(5),
                                      divider(),
                                    ],
                                  ));
                            });
                      },
                      child: const Icon(
                        Icons.more_vert, color: white,),
                    ),
                    sbw(16),
                  ],
                ),
                body: (state is WinnerLoading)
                    ? SafeArea(
                        child: CustomLoaderSkeleton(
                            widget: SingleChildScrollView(
                              child: Column(
                                children: [
                                  sb(15),
                                  Container(
                                    height: 150,
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(16),
                                        border: Border.all(color: lightGrey, width: 1),
                                        color: arrowBackground.withOpacity(0.1)),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          child: Row(
                                            children: [
                                              sbw(10),
                                              Container(
                                                height: 60, width: 60,
                                                decoration: const BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: devinderColor,
                                                ),
                                              ),
                                              sbw(10),
                                              Container(
                                                height: 20, width: 50,
                                                decoration: const BoxDecoration(
                                                  color: devinderColor,
                                                ),
                                              ),
                                              sbw(10),
                                            ],
                                          ),
                                        ),
                                        sb(8),
                                        Container(height: 45,
                                          margin: const EdgeInsets.only(
                                              left: 16, right: 16),
                                          decoration: BoxDecoration(
                                              color: arrowBackground
                                                  .withOpacity(0.3),
                                              border: Border.all(
                                                  color: arrowBackground, width: 1),
                                              borderRadius: BorderRadius.circular(8)),
                                          child: Row(
                                            children: [
                                              sbw(8),
                                              Container(height: 15, width: 45, color: devinderColor,),
                                              sbw(8),
                                              Container(height: 15, width: 45, color: devinderColor,),
                                              Expanded(child: Container()),
                                              Container(height: 25, width: 65,
                                                decoration: BoxDecoration(
                                                    color: arrowBackground.withOpacity(0.1),
                                                    border: Border.all(color: arrowBackground, width: 1),
                                                    borderRadius: BorderRadius.circular(30)),
                                              ),
                                              sbw(8),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(height: 10, width: 10,)
                                      ],
                                    ),
                                  ),
                                  sb(15),
                                  Container(
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(16),
                                        border: Border.all(color: lightGrey, width: 1),
                                        color: arrowBackground.withOpacity(0.1)),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        sb(10),
                                        Row(
                                          children: [
                                            sbw(10),
                                            Container(
                                              height: 20, width: 90,
                                              decoration: const BoxDecoration(
                                                color: devinderColor,
                                              ),
                                            ),
                                            sbw(10),
                                          ],
                                        ),
                                        sb(8),
                                        Row(
                                          children: [
                                            Expanded(
                                              child: Container(
                                                padding: const EdgeInsets.only(
                                                    left: 8, right: 8, top: 8, bottom: 8),
                                                margin: const EdgeInsets.only(left: 8, right: 8),
                                                decoration: BoxDecoration(
                                                    color: arrowBackground.withOpacity(0.3),
                                                    border: Border.all(color: arrowBackground, width: 1),
                                                    borderRadius: BorderRadius.circular(8)),
                                                child: Column(
                                                  children: [
                                                    Container(height: 35, width: 35,
                                                      decoration: const BoxDecoration(
                                                        shape: BoxShape.circle, color: devinderColor,),
                                                    ),
                                                    sb(5),
                                                    Container(height: 15, width: 45,
                                                      decoration: const BoxDecoration(
                                                        color: devinderColor,),
                                                    ),
                                                    sb(5),
                                                    Container(height: 20, width: 35,
                                                      decoration: const BoxDecoration(
                                                        color: devinderColor,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              child: Container(
                                                padding: const EdgeInsets.only(
                                                    left: 8, right: 8, top: 8, bottom: 8),
                                                margin: const EdgeInsets.only(left: 8, right: 8),
                                                decoration: BoxDecoration(
                                                    color: arrowBackground.withOpacity(0.3),
                                                    border: Border.all(color: arrowBackground, width: 1),
                                                    borderRadius: BorderRadius.circular(8)),
                                                child: Column(
                                                  children: [
                                                    Container(height: 35, width: 35,
                                                      decoration: const BoxDecoration(
                                                        shape: BoxShape.circle, color: devinderColor,
                                                      ),
                                                    ),
                                                    sb(5),
                                                    Container(height: 15, width: 45,
                                                      decoration: const BoxDecoration(
                                                        color: devinderColor,
                                                      ),
                                                    ),
                                                    sb(5),
                                                    Container(height: 20, width: 35,
                                                      decoration: const BoxDecoration(
                                                        color: devinderColor,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              child: Container(
                                                padding: const EdgeInsets.only(
                                                    left: 8, right: 8, top: 8, bottom: 8),
                                                margin: const EdgeInsets.only(left: 8, right: 8),
                                                decoration: BoxDecoration(
                                                    color: arrowBackground.withOpacity(0.3),
                                                    border: Border.all(color: arrowBackground, width: 1),
                                                    borderRadius: BorderRadius.circular(8)),
                                                child: Column(
                                                  children: [
                                                    Container(height: 35, width: 35,
                                                      decoration: const BoxDecoration(
                                                        shape: BoxShape.circle, color: devinderColor,
                                                      ),
                                                    ),
                                                    sb(5),
                                                    Container(height: 15, width: 45,
                                                      decoration: const BoxDecoration(
                                                        color: devinderColor,
                                                      ),
                                                    ),
                                                    sb(5),
                                                    Container(height: 20, width: 35,
                                                      decoration: const BoxDecoration(
                                                        color: devinderColor,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              child: Container(
                                                padding: const EdgeInsets.only(left: 8,
                                                    right: 8, top: 8, bottom: 8),
                                                margin: const EdgeInsets.only(left: 8, right: 8),
                                                decoration: BoxDecoration(
                                                    color: arrowBackground.withOpacity(0.3),
                                                    border: Border.all(color: arrowBackground, width: 1),
                                                    borderRadius: BorderRadius.circular(8)),
                                                child: Column(
                                                  children: [
                                                    Container(height: 35, width: 35,
                                                      decoration: const BoxDecoration(
                                                        shape: BoxShape.circle,
                                                        color: devinderColor,
                                                      ),
                                                    ),
                                                    sb(5),
                                                    Container(height: 15, width: 45,
                                                      decoration: const BoxDecoration(
                                                        color: devinderColor,
                                                      ),
                                                    ),
                                                    sb(5),
                                                    Container(height: 20, width: 35,
                                                      decoration: const BoxDecoration(
                                                        color: devinderColor,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        sb(10),
                                        Container(alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                            color: devinderColor.withOpacity(0.5),
                                          ),
                                          child: Container(
                                            margin: const EdgeInsets.only(top: 9, bottom: 9),
                                            height: 30, width: deviceWidth(context) * 0.6, color: white,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  sb(15),
                                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(decoration: BoxDecoration(
                                            color: arrowBackground.withOpacity(0.8)),
                                        height: 35, width: 85,
                                      ),
                                      Container(decoration: BoxDecoration(
                                            color: arrowBackground.withOpacity(0.8)),
                                        height: 35, width: 45,
                                      )
                                    ],
                                  ),
                                  sb(15),
                                  Container(
                                    padding: const EdgeInsets.only(top: 8, bottom: 8),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(color: arrowBackground, width: 1.5)),
                                    child: Column(
                                      children: [
                                        Row(
                                          children: [
                                            sbw(8),
                                            Container(height: 25, width: 35, color: devinderColor,),
                                            sbw(8),
                                            Container(height: 25, width: 35, color: devinderColor,),
                                            Expanded(child: Container()),
                                            Container(height: 25, width: 85,
                                              decoration: BoxDecoration(color: lightGrey.withOpacity(0.8),
                                                  borderRadius: BorderRadius.circular(30)),
                                            ),
                                            sbw(8),
                                          ],
                                        ),
                                        sb(5),
                                        Row(
                                          children: [
                                            sbw(8),
                                            Expanded(child: Container()),
                                            Container(
                                              height: 25, width: deviceWidth(context) * 0.4,
                                              decoration: BoxDecoration(
                                                  color: lightGrey.withOpacity(0.8),
                                                  borderRadius: BorderRadius.circular(3)),
                                            ),
                                            sbw(8),
                                          ],
                                        ),
                                        sb(5),
                                        Container(
                                          decoration: BoxDecoration(
                                            color: lightGrey.withOpacity(0.1),),
                                          child: Row(crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Container(
                                                height: 25, width: deviceWidth(context) * 0.3,
                                                decoration: BoxDecoration(
                                                    color: lightGrey.withOpacity(0.8),
                                                    borderRadius: BorderRadius.circular(3)),
                                              ),
                                              Expanded(child: Container()),
                                              Column(crossAxisAlignment: CrossAxisAlignment.end,
                                                children: [
                                                  Container(height: 25,
                                                    width: deviceWidth(context) * 0.3,
                                                    decoration: BoxDecoration(
                                                        color: lightGrey.withOpacity(0.8),
                                                        borderRadius: BorderRadius.circular(3)),
                                                  ),
                                                  sb(8),
                                                  Container(
                                                    height: 25, width: deviceWidth(context) * 0.1,
                                                    decoration: BoxDecoration(
                                                        color: lightGrey.withOpacity(0.8),
                                                        borderRadius: BorderRadius.circular(3)),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                            listLength: 1),
                      )
                    : SafeArea(child: SingleChildScrollView(
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(margin: const EdgeInsets.only(top: 24, right: 16, left: 16), width: deviceWidth(context),
                                padding: const EdgeInsets.only(top: 16, left: 16, right: 16, bottom: 10),
                                decoration: BoxDecoration(color: white, borderRadius: BorderRadius.circular(16),
                                    border: Border.all(color: myMatchCardBg, width: 1)),
                                child: Column(
                                  children: [
                                    Row(children: [
                                      Container(height: 68, width: 68,
                                        decoration: BoxDecoration(shape: BoxShape.circle,
                                          border: Border.all(color: myMatchCardBg, width: 1),
                                        ),
                                        child: ClipOval(
                                          child: CachedNetworkImage(
                                            imageUrl: winnersCompareDetailsModel
                                                ?.data?.compareData?.userDetails?.profilePhoto ??
                                                ImagePathConstant.networkImage2, fit: BoxFit.cover,
                                            errorWidget: (context, url, err) =>
                                                Image.network(ImagePathConstant
                                                    .networkImage2),
                                          ),
                                        ),
                                      ),
                                        sbw(8),
                                        Expanded(
                                          child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Row(children: [
                                                  Text(winnersCompareDetailsModel
                                                              ?.data?.compareData?.userDetails
                                                              ?.userTeamName.toString() ?? "",
                                                      style: TextThemeFile.black16SemiBold(context)),
                                                // winnersCompareDetailsModel
                                                //     ?.data?.compareData?.userDetails?.userTeamName
                                                  sbw(5),
                                                  if (true)
                                                    SizedBox(height: getHeight(20, context),
                                                      width: getWidth(20, context),
                                                      child: Image.asset(ImagePathConstant.userVerified),
                                                    )
                                                ],
                                              ),
                                             /* Text(winnersCompareDetailsModel
                                                  ?.data?.compareData?.userDetails
                                                  ?.userTeamName.toString() ?? "",
                                                  style: TextThemeFile.black13Medium(context)),*/
                                              sb(10),
                                              Container(
                                                padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                                                decoration: BoxDecoration(color: white,
                                                    borderRadius: BorderRadius.circular(140),
                                                    border: Border.all(color: myMatchCardBg, width: 2)),
                                                child: Text(
                                                  '${LocalizationService().getString('skillScore',StringConstant.skillScore)} : '
                                                  '${(winnersCompareDetailsModel?.data?.compareData?.userDetails?.skillScore != null && winnersCompareDetailsModel!.data!.compareData!.userDetails!.skillScore!.length >= 3) ? winnersCompareDetailsModel?.data?.compareData?.userDetails?.skillScore!.substring(0, 3) : winnersCompareDetailsModel?.data?.compareData?.userDetails?.skillScore ?? ''}',
                                                  style: TextThemeFile.black10BoldPoppins(context),
                                                ),
                                              ),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                    sb(10),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        //the below commented code will use in future
                                        Expanded(
                                          child:/*InkWell(
                                          onTap: (){
                                            callNextScreen(context, AppRoute.challengeChat,argument: {'userId':userId});
                                          },
                                          child: Container(
                                            alignment: Alignment.center,
                                            padding:const EdgeInsets.fromLTRB(8, 4, 8, 4),
                                              decoration: BoxDecoration(
                                                  color: darkGreen,
                                                borderRadius: BorderRadius.circular(4)
                                              ),
                                            child: Text(LocalizationService().getString('challengeButton',StringConstant.challenge),style: TextThemeFile.white12w600Poppins(context),),
                                          ),
                                        )*/Container() ),
                                        sbw(8),
                                        Expanded(child:Container() /*Container(
                                          alignment: Alignment.center,
                                          padding:const EdgeInsets.fromLTRB(8, 4, 8, 4),
                                          decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(4),
                                              border: Border.all(color: activeText.withOpacity(0.5))
                                          ),
                                          child: Text('MESSAGE',style: TextThemeFile.black12SemiBoldPoppins(context),),
                                        )*/),
                                        sbw(8),
                                        Expanded(child: Container()/*Container(
                                          alignment: Alignment.center,
                                          padding:const EdgeInsets.fromLTRB(8, 4, 8, 4),
                                          decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(4),border: Border.all(color: activeText.withOpacity(0.5))
                                          ),
                                          child: Text('FOLLOW',style: TextThemeFile.black12SemiBoldPoppins(context),),
                                        )*/
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(
                                    top: 24, right: 16, left: 16),
                                child: Text(LocalizationService().getString('careerStats',StringConstant.careerStats),
                                  textAlign: TextAlign.left,
                                  style:
                                      TextThemeFile.black16BoldPoppins(context),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  callNextScreen(context, AppRoute.skillScore,
                                      argument: {'userId': winnersCompareDetailsModel?.data
                                            ?.compareData?.userDetails?.sId, 'isFromProfile': false
                                      });
                                },
                                child: Container(
                                  margin: const EdgeInsets.only(top: 12, left: 16, right: 16),
                                  width: deviceWidth(context),
                                  decoration: BoxDecoration(color: white,
                                      border: Border.all(color: myMatchCardBg, width: 1),
                                      borderRadius: BorderRadius.circular(16),
                                      boxShadow: [
                                        BoxShadow(color: transparent.withOpacity(0.1),
                                            offset: const Offset(0, 4), blurRadius: 10)
                                      ]),
                                  child: Column(
                                    children: [
                                      Container(margin: const EdgeInsets.only(top: 10, left: 18, right: 18),
                                        alignment: Alignment.center, child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment: CrossAxisAlignment.end,
                                          children: [
                                            Column(children: [
                                                Container(height: 42, width: 42,
                                                  decoration: BoxDecoration(shape: BoxShape.circle,
                                                    border: Border.all(color: myMatchCardBg, width: 1),
                                                  ),
                                                  child: ClipOval(
                                                    child: CachedNetworkImage(
                                                      imageUrl: winnersCompareDetailsModel
                                                                  ?.data?.compareData?.userDetails?.profilePhoto ??
                                                              ImagePathConstant.networkImage2, fit: BoxFit.cover,
                                                        errorWidget: (context, url, err) =>
                                                Image.network(ImagePathConstant
                                                    .networkImage2),
                                                    ),
                                                  ),
                                                ),
                                                sb(8),
                                                Text(winnersCompareDetailsModel?.data?.compareData?.userDetails?.userTeamName ?? "",
                                                  style: TextThemeFile.black12Medium(context),
                                                ),
                                                Row(mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    Container(alignment: Alignment.center,
                                                      margin: const EdgeInsets.fromLTRB(0, 8, 0, 0),
                                                      padding: const EdgeInsets.fromLTRB(6, 3, 6, 3),
                                                      decoration: BoxDecoration(color: blackBg,
                                                          borderRadius: BorderRadius.circular(3.61),
                                                          border: const GradientBoxBorder(
                                                              gradient: LinearGradient(colors: [
                                                                    skillScoreGradient2, skillScoreGradient1
                                                                  ]), width: 0.36)),
                                                      child: Row(mainAxisSize: MainAxisSize.min,
                                                        children: [
                                                          Text(winnersCompareDetailsModel?.data
                                                                    ?.compareData?.userDetails?.skillScore?.substring(0, 1) ?? '0',
                                                            style: TextThemeFile.white15KunnariBold(context),
                                                          ),
                                                          Container(width: 1, height: 8,  alignment: Alignment.center,
                                                            margin: const EdgeInsets.only(right: 6, left: 6),
                                                            decoration: BoxDecoration(
                                                                    gradient: LinearGradient(begin: Alignment.topLeft,
                                                                        end: Alignment.bottomRight,
                                                                        colors: [dividerGradient1.withOpacity(0.1),
                                                                  dividerGradient2, dividerGradient3.withOpacity(0.1)
                                                                ])),
                                                          ),
                                                          Text(winnersCompareDetailsModel?.data
                                                                    ?.compareData?.userDetails?.skillScore?.substring(1, 2) ?? '0',
                                                            style: TextThemeFile.white15KunnariBold(context),
                                                          ),
                                                          Container(width: 1, height: 8, alignment: Alignment.center,
                                                            margin: const EdgeInsets.only(right: 6, left: 6),
                                                            decoration: BoxDecoration(
                                                                    gradient: LinearGradient(
                                                                        begin: Alignment.topLeft, end: Alignment.bottomRight,
                                                                        colors: [dividerGradient1.withOpacity(0.1),
                                                                  dividerGradient2, dividerGradient3.withOpacity(0.1)
                                                                ])),
                                                          ),
                                                          Text(winnersCompareDetailsModel?.data
                                                                    ?.compareData?.userDetails?.skillScore?.substring(2, 3) ?? '0',
                                                            style: TextThemeFile.white15KunnariBold(context),
                                                          )
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                            Container(
                                              margin: const EdgeInsets.only(bottom: 6),
                                              child: Text(  LocalizationService().getString('skillScore',StringConstant.skillScore),
                                                style: TextThemeFile.black12Medium(context),
                                              ),
                                            ),
                                            Column(
                                              children: [
                                                Container(height: 42, width: 42,
                                                  decoration: BoxDecoration(shape: BoxShape.circle,
                                                    border: Border.all(color: myMatchCardBg, width: 1),
                                                  ),
                                                  child: ClipOval(
                                                    child: CachedNetworkImage(
                                                      imageUrl: winnersCompareDetailsModel?.data
                                                                  ?.userData?.userDetails?.profilePhoto ??
                                                              ImagePathConstant.networkImage2, fit: BoxFit.cover,
                                                        errorWidget: (context, url, err) =>
                                                Image.network(ImagePathConstant
                                                    .networkImage2),
                                                    ),
                                                  ),
                                                ),
                                                sb(8),
                                                Text(winnersCompareDetailsModel?.data
                                                          ?.userData?.userDetails?.userTeamName ?? "",
                                                  style: TextThemeFile.black12Medium(context),
                                                ),
                                                Row(mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    Container(alignment: Alignment.center,
                                                      margin: const EdgeInsets.fromLTRB(0, 8, 0, 0),
                                                      padding: const EdgeInsets.fromLTRB(6, 3, 6, 3),
                                                      decoration: BoxDecoration(color: blackBg,
                                                          borderRadius: BorderRadius.circular(3.61),
                                                          border: const GradientBoxBorder(
                                                              gradient: LinearGradient(colors: [skillScoreGradient2,
                                                                skillScoreGradient1]), width: 0.36)),
                                                      child: Row(mainAxisSize: MainAxisSize.min,
                                                        children: [
                                                          //match PlayedCount
                                                          Text(winnersCompareDetailsModel?.data
                                                                    ?.userData?.userDetails?.skillScore?.substring(0, 1) ?? '0',
                                                            style: TextStyle(color: borderColor, fontSize: 15.38,
                                                                fontWeight: FontWeight.w700, fontFamily: StringConstant.kunnari),
                                                          ),
                                                          Container(width: 1, height: 8, alignment: Alignment.center,
                                                            margin: const EdgeInsets.only(right: 6,left: 6),
                                                            decoration: BoxDecoration(
                                                                    gradient: LinearGradient(begin: Alignment.topLeft,
                                                                        end: Alignment.bottomRight, colors: [
                                                                  dividerGradient1.withOpacity(0.1),
                                                                  dividerGradient2, dividerGradient3.withOpacity(0.1)
                                                                ])),
                                                          ),
                                                          Text(winnersCompareDetailsModel?.data?.userData
                                                                    ?.userDetails?.skillScore?.substring(1, 2) ?? '0',
                                                            style: TextStyle(color: borderColor,
                                                                fontSize: 15.38, fontWeight: FontWeight.w700,
                                                                fontFamily: StringConstant.kunnari),
                                                          ),
                                                          Container(width: 1, height: 8, alignment: Alignment.center,
                                                            margin: const EdgeInsets.only(right: 6, left: 6),
                                                            decoration: BoxDecoration(gradient: LinearGradient(
                                                                        begin: Alignment.topLeft, end: Alignment.bottomRight,
                                                                        colors: [dividerGradient1.withOpacity(0.1),
                                                                  dividerGradient2, dividerGradient3.withOpacity(0.1)
                                                                ])),
                                                          ),
                                                          Text(winnersCompareDetailsModel?.data?.userData
                                                              ?.userDetails?.skillScore?.substring(2, 3) ?? '0',
                                                            style: TextStyle(
                                                                color: borderColor, fontSize: 15.38,
                                                                fontWeight: FontWeight.w700,
                                                                fontFamily: StringConstant.kunnari),
                                                          )
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            )
                                          ],
                                        ),
                                      ),
                                      sb(25),
                                      dividerWithColor(myMatchCardBg),
                                      Container(margin: const EdgeInsets.only(
                                            top: 14, left: 0, right: 0, bottom: 13),
                                        alignment: Alignment.center,
                                        child: Row(
                                          children: [
                                            Expanded(
                                                child: Align(alignment: Alignment.center,
                                                    child: Text(((winnersCompareDetailsModel?.data
                                                                      ?.compareData?.paidContestsCount ?? 0) +
                                                              (winnersCompareDetailsModel?.data?.compareData
                                                                      ?.freeContestsCount ?? 0)+
                                                        (winnersCompareDetailsModel?.data?.compareData?.freePrivateContestsCount ?? 0) +
                                                        (winnersCompareDetailsModel?.data?.compareData?.paidPrivateContestsCount ?? 0)).toString(),
                                                      style: TextThemeFile.black12BoldPoppins(context),
                                                    ))),
                                            Expanded(
                                                child: Align(alignment: Alignment.center,
                                                    child: Text(  LocalizationService().getString('contest',StringConstant.contest),
                                                      style: TextThemeFile.activeText12MediumPoppins(context),
                                                    ))),
                                            Expanded(
                                                child: Align(alignment: Alignment.center,
                                                    child: Text(((winnersCompareDetailsModel?.data
                                                                      ?.userData?.paidContestsCount ?? 0) +
                                                              (winnersCompareDetailsModel?.data?.userData
                                                                      ?.freeContestsCount ?? 0) ).toString(),
                                                      style: TextThemeFile.black12BoldPoppins(context),
                                                    ))),
                                          ],
                                        ),
                                      ),
                                      dividerWithColor(myMatchCardBg),
                                      Container(margin: const EdgeInsets.only(
                                            top: 14, bottom: 13), alignment: Alignment.center,
                                        child: Row(
                                          children: [
                                            Expanded(
                                                child: Align(alignment: Alignment.center,
                                                    child: Text(winnersCompareDetailsModel
                                                        ?.data?.compareData?.matches.toString() ?? "0",
                                                      style: TextThemeFile.black12BoldPoppins(context),
                                                    ))),
                                            Expanded(
                                                child: Align(alignment: Alignment.center,
                                                    child: Text( LocalizationService().getString('matches',StringConstant.matches),
                                                      style: TextThemeFile.activeText12MediumPoppins(context),
                                                    ))),
                                            Expanded(
                                                child: Align(alignment: Alignment.center,
                                                    child: Text(winnersCompareDetailsModel
                                                        ?.data?.userData?.matches.toString() ?? "0",
                                                      style: TextThemeFile.black12BoldPoppins(context),
                                                    ))),
                                          ],
                                        ),
                                      ),
                                      dividerWithColor(myMatchCardBg),
                                      Container(margin: const EdgeInsets.only(top: 14, bottom: 13),
                                        alignment: Alignment.center,
                                        child: Row(
                                          children: [
                                            Expanded(
                                                child: Align(alignment: Alignment.center,
                                                    child: Text(winnersCompareDetailsModel
                                                              ?.data?.compareData?.winRate.toString() ?? "0",
                                                      style: TextThemeFile.black12BoldPoppins(context),
                                                    ))),
                                            Expanded(
                                                child: Align(alignment: Alignment.center,
                                                    child: Text( LocalizationService().getString('winning',StringConstant.winning),
                                                      style: TextThemeFile.activeText12MediumPoppins(context),
                                                    ))),
                                            Expanded(
                                                child: Align(alignment: Alignment.center,
                                                    child: Text(winnersCompareDetailsModel
                                                              ?.data?.userData?.matches.toString() ?? "0",
                                                      style: TextThemeFile.black12BoldPoppins(context),
                                                    ))),
                                          ],
                                        ),
                                      ),
                                      dividerWithColor(myMatchCardBg),
                                      Container( alignment: Alignment.center,
                                        margin: const EdgeInsets.only(top: 14, bottom: 13),
                                        child: Row(
                                          children: [
                                            Expanded(
                                                child: Align(alignment: Alignment.center,
                                                    child: Text(winnersCompareDetailsModel
                                                              ?.data?.compareData?.lostMatch
                                                              .toString() ?? "0",
                                                      style: TextThemeFile.black12BoldPoppins(context),
                                                    ))),
                                            Expanded(
                                                child: Align(alignment: Alignment.center,
                                                    child: Text( LocalizationService().getString('losing',StringConstant.losing),
                                                      style: TextThemeFile.activeText12MediumPoppins(context),
                                                    ))),
                                            Expanded(
                                                child: Align(alignment: Alignment.center,
                                                    child: Text(winnersCompareDetailsModel
                                                              ?.data?.userData?.lostMatch.toString() ?? "0",
                                                      style: TextThemeFile.black12BoldPoppins(context),
                                                    ))),
                                          ],
                                        ),
                                      ),
                                      dividerWithColor(myMatchCardBg),
                                      Container(alignment: Alignment.center,
                                        margin: const EdgeInsets.only(top: 14, bottom: 13),
                                        child: Row(
                                          children: [
                                            Expanded(
                                                child: Align(alignment: Alignment.center,
                                                    child: Text(formattedDateWinner ?? "",
                                                      style: TextThemeFile.black12BoldPoppins(context),
                                                    ))),
                                            Expanded(
                                                child: Align(alignment: Alignment.center,
                                                    child: Text(LocalizationService().getString('playingSince',StringConstant.playingSince),
                                                      style: TextThemeFile.activeText12MediumPoppins(context),
                                                    ))),
                                            Expanded(
                                                child: Align(alignment: Alignment.center,
                                                    child: Text(formattedDateUser ?? "",
                                                      style: TextThemeFile.black12BoldPoppins(context),
                                                    ))),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              //recent match list of winner
                              if (winnersCompareDetailsModel?.data?.compareData
                                      ?.recentMatches?.isNotEmpty ?? false) ...[
                                Container(margin: const EdgeInsets.fromLTRB(16, 16, 16, 7),
                                  child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                          child: Text(LocalizationService().getString('recentlyPlayed',StringConstant.recentlyPlayed),
                                        style: TextThemeFile.black16SemiBold(context),
                                      )),
                                      InkWell(
                                        onTap: () {
                                          callNextScreen(context, AppRoute.userCareerStats,
                                              argument: {'userId': winnersCompareDetailsModel?.data
                                                    ?.compareData?.userDetails?.sId, "sportList": sportList ,"fromScreen":"winner"
                                              });
                                        },
                                        child: Row(
                                          children: [
                                            Text(LocalizationService().getString('viewAll',StringConstant.viewAll),
                                              style: TextThemeFile.black12Poppins(context),
                                            ),
                                            sbw(8),
                                            Icon(Icons.arrow_forward_ios,
                                              size: getIconSize(14, context),
                                            )
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left: 16.0, right: 16, bottom: 20),
                                  child: SingleChildScrollView(scrollDirection: Axis.horizontal,
                                      child: Row(
                                        children: List.generate(
                                            winnersCompareDetailsModel?.data
                                                    ?.compareData?.recentMatches
                                                    ?.length ?? 0, (index) {
                                          return (winnersCompareDetailsModel?.data?.compareData
                                                      ?.recentMatches?[index].matchDetails
                                                      ?.sportId == initialTab + 1)
                                              ? CustomRecentlyPlayedCard(
                                            shareTap: (){
                                              shareTeamWinner( winnersCompareDetailsModel?.data?.compareData?.userDetails?.userTeamName??'', "${winnersCompareDetailsModel
                                                  ?.data?.compareData?.recentMatches?[index]
                                                  .matchDetails?.team1?.teamName ?? ''} VS  ${winnersCompareDetailsModel?.data
                                                  ?.compareData?.recentMatches?[index]
                                                  .matchDetails?.team2?.teamName ??''}",winnersCompareDetailsModel?.data
                                                  ?.compareData?.recentMatches?[index].maxTeam?.sId??'');
                                            },
                                                  userWinnerName: winnersCompareDetailsModel?.data?.compareData?.userDetails?.userTeamName,
                                                  team1Name: winnersCompareDetailsModel
                                                              ?.data?.compareData?.recentMatches?[index]
                                                              .matchDetails?.team1?.teamSName ?? '',
                                                  team2Name: winnersCompareDetailsModel?.data
                                                              ?.compareData?.recentMatches?[index]
                                                              .matchDetails?.team2?.teamSName ?? '',
                                                  team2ImageUrl: winnersCompareDetailsModel?.data
                                                              ?.compareData?.recentMatches?[index].matchDetails
                                                              ?.team2?.image ?? ImagePathConstant.teamDummyImage,
                                                  team1ImageUrl: winnersCompareDetailsModel?.data?.compareData
                                                              ?.recentMatches?[index].matchDetails?.team1?.image ??
                                                          ImagePathConstant.teamDummyImage,
                                                  sportName: winnersCompareDetailsModel?.data
                                                              ?.compareData?.recentMatches?[index]
                                                              .matchDetails?.sportId.toString() ?? '1',
                                                  winningTagLine: winnersCompareDetailsModel?.data
                                                              ?.compareData?.recentMatches?[index]
                                                              .matchDetails?.state ?? '',
                                                  date: formatDateToIST(int.parse(
                                                          winnersCompareDetailsModel?.data
                                                                  ?.compareData?.recentMatches?[index]
                                                                  .matchDetails?.startDate ?? ''),
                                                  format: 'dd MMM yyyy'),
                                                  createdTeamCount: winnersCompareDetailsModel?.data?.compareData
                                                              ?.recentMatches?[index].teamCount.toString() ?? '',
                                                  highestPoint: winnersCompareDetailsModel?.data
                                                              ?.compareData?.recentMatches?[index]
                                                              .maxTeamPoints.toString() ?? "",
                                                  highestPointTeamName: winnersCompareDetailsModel?.data
                                                              ?.compareData?.recentMatches?[index]
                                                              .maxTeam?.userTeamName ?? '',
                                                  dreamTeamPoints: '0',
                                                  teamData: winnersCompareDetailsModel?.data
                                                              ?.compareData?.recentMatches?[index].maxTeam ?? TeamData(),
                                                  upcomingMatchData: winnersCompareDetailsModel?.data
                                                              ?.compareData?.recentMatches?[index].matchDetails ?? UpcomingMatchData(),
                                                ) : Container();
                                        }),
                                      )),
                                )
                              ],
                              //list of recentCommonMatches btw winner and user
                              if (winnersCompareDetailsModel?.data?.matchedMatches?.isNotEmpty ??
                                  false) ...[
                                Container(margin: const EdgeInsets.fromLTRB(16, 2, 16, 7),
                                  child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                          child: Text(LocalizationService().getString('recentCommonMatches',StringConstant.recentCommonMatches),
                                        style: TextThemeFile.black16SemiBold(context),
                                      )),
                                      InkWell(
                                          onTap: () {
                                            callNextScreen(context, AppRoute.recentCommonMatches,
                                                argument: {'data': winnersCompareDetailsModel,'compareId':userId});
                                          },
                                          overlayColor: WidgetStateColor.transparent,
                                          child: Text(LocalizationService().getString('viewAll',StringConstant.viewAll),
                                            style: TextThemeFile.black12Poppins(context),
                                          )),
                                      sbw(8),
                                      Icon(Icons.arrow_forward_ios,
                                        size: getIconSize(14, context),
                                      )
                                    ],
                                  ),
                                ),
                                Container(
                                  margin: const EdgeInsets.only(left: 16, right: 16),
                                  width: deviceWidth(context),
                                  decoration: BoxDecoration(color: white,
                                      border: Border.all(color: myMatchCardBg, width: 1),
                                      borderRadius: BorderRadius.circular(16),
                                      boxShadow: [
                                        BoxShadow(color: transparent.withOpacity(0.1),
                                            offset: const Offset(0, 4), blurRadius: 10)
                                      ]),
                                  child: Column(crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      sb(12),
                                      Text("${winnersCompareDetailsModel?.data?.matchedMatches?.length.toString() ??
                                          LocalizationService().getString('no',StringConstant.no)} ${LocalizationService().getString('matchesPlayed',StringConstant.matchesPlayed)}",
                                          style: TextThemeFile.activeText12MediumPoppins(context)),
                                      sb(12),
                                      divider(),
                                      Padding(padding: const EdgeInsets.all(12.0),
                                        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: Text(winnersCompareDetailsModel?.data?.compareData?.userDetails?.userTeamName ?? "",
                                                  softWrap: true,overflow: TextOverflow.ellipsis,
                                                  style: TextThemeFile.black12Poppins(context)),
                                            ),
                                            Text(StringConstant.vs,
                                                style: TextThemeFile.activeText12NormalPoppins(context)),
                                            Expanded(
                                              child: Text(winnersCompareDetailsModel?.data?.userData?.userDetails?.userTeamName ?? "",textAlign:TextAlign.right,softWrap: true,overflow: TextOverflow.ellipsis,
                                                  style: TextThemeFile.black12Poppins(context)),
                                            ),
                                          ],
                                        ),
                                      ),
                                      divider(),
                                      Padding(
                                        padding: const EdgeInsets.all(12.0),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(winnersCompareDetailsModel?.data?.percentage?.comparepercentage?? "",
                                                style: TextThemeFile.black12SemiBoldPoppins(context)),
                                            Row(
                                              children: [
                                                Text(LocalizationService().getString('matchesWon',StringConstant.matchesWon),
                                                    style: TextThemeFile.activeText12NormalPoppins(context)),
                                                sbw(5),
                                                GestureDetector(
                                                  onTap: (){},
                                                  child: const Icon(
                                                    Icons.info_outline, color: activeText,
                                                  ),
                                                )
                                              ],
                                            ),
                                            Text(winnersCompareDetailsModel?.data?.percentage?.userpercentage?? "",
                                                style: TextThemeFile.black12SemiBoldPoppins(context)),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        height: 8.0,
                                        margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(20),
                                          child: LinearProgressIndicator(
                                            color: green, backgroundColor: green,
                                            valueColor: const AlwaysStoppedAnimation<
                                                Color>(mainColor2),
                                            value: progress,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                sb(5),
                                Padding(
                                  padding: const EdgeInsets.only(left: 16.0, right: 16, bottom: 20),
                                  child: SingleChildScrollView(scrollDirection: Axis.horizontal,
                                      child: Row(crossAxisAlignment: CrossAxisAlignment.start,
                                        children: List.generate(
                                            winnersCompareDetailsModel?.data?.matchedMatches?.length ??
                                                0, (index) {
                                              final recentCommonMatches=  winnersCompareDetailsModel?.data?.matchedMatches?[index];
                                          return recentCommonMatches?.comparisonResults?.compareUserTeamName==null?Container():
                                          CustomCommonMatchesCard(compareId:userId,
                                            matchId:recentCommonMatches?.matchId,
                                            createdTeamCountCompare:recentCommonMatches?.comparisonResults?.compareuserteamcount.toString() ??"" ,
                                            highestPointCompare:recentCommonMatches?.comparisonResults?.compareuserMaxPoints.toString() ??"",
                                            highestPointTeamNameCompare: recentCommonMatches?.comparisonResults?.compareUserTeamName ??"",
                                            userWinnerName: winnersCompareDetailsModel?.data?.compareData?.userDetails?.userTeamName,
                                            team1Name:recentCommonMatches?.matchData?.team1?.teamSName ??'',
                                            team2Name:recentCommonMatches?.matchData?.team2?.teamSName ??'',
                                            team2ImageUrl: recentCommonMatches?.matchData?.team2?.image ??
                                                ImagePathConstant.teamDummyImage,
                                            team1ImageUrl: recentCommonMatches?.matchData?.team1?.image ?? ImagePathConstant.teamDummyImage,
                                            sportName: winnersCompareDetailsModel?.data
                                                ?.matchedMatches?[index].matchData?.sportId ?? 0,
                                            winningTagLine: recentCommonMatches?.matchData?.state ?? '',
                                            date: formatDateToIST(int.parse(
                                                winnersCompareDetailsModel?.data?.
                                                    matchedMatches?[index].matchData?.startDate ?? ''),
                                                format: 'dd MMM yyyy'),
                                            createdTeamCount: recentCommonMatches?.comparisonResults?.userteamcount.toString() ??"",
                                            highestPoint:recentCommonMatches?.comparisonResults?.userMaxPoints.toString() ??"",
                                            highestPointTeamName:recentCommonMatches?.comparisonResults?.userTeamName ??"",
                                            dreamTeamPoints: '0',
                                            teamData: winnersCompareDetailsModel?.data?.compareData
                                                ?.recentMatches?[index].maxTeam ?? TeamData(),
                                            upcomingMatchData: winnersCompareDetailsModel?.data?.compareData
                                                ?.recentMatches?[index].matchDetails ?? UpcomingMatchData(), cardType: 1,
                                          ) ;
                                        }),
                                      )),
                                )
                              ],
                            ],
                          ),
                        ),
                      )
                );
          },
        ),
      ),
    );
  }

  void shareTeamWinner(String teamName, String matchDetails,String teamId) {
    String message = '''
${LocalizationService().getString('teamWinnerTitle', '🏏 Check Out Recently Played Match Winner\'s Team on Legend11! 🏆')}

${LocalizationService().getString('teamName', '📋 Team Name:')} $teamName  
${LocalizationService().getString('matchDetails', '🔥 Match:')} $matchDetails  

${LocalizationService().getString('teamPlayers', '💪 Team Players:')} ${ApiConstant.teamShareDeepLink+teamId}

${LocalizationService().getString('downloadApp', 'Download the app:')} ${StringConstant.playStoreLink} 
${LocalizationService().getString('useReferralCode', 'Don\'t forget to use my referral code for a bonus! 🎉')}
''';

    Share.share(message, subject: LocalizationService().getString('teamWinnerSubject', 'Winner\'s Team Performance on Legend11'));
  }

  void shareWinnerProfile(String winnerName, dynamic prizeAmount,String userId) {
    String message = '''
${LocalizationService().getString('winnerTitle', '🏆 Meet the Legend11 Champion! 🏏')}

${LocalizationService().getString('winnerName', '🎉 Name:')} $winnerName  
${LocalizationService().getString('prizeAmount', '💰 Winning Rate:')} $prizeAmount%  

${LocalizationService().getString('winnerProfileShare', 'Explore the profile of our star player and get inspired to create your own path to victory!')}  
👉 $winnerName  ${ApiConstant.profileShareDeepLink}$userId

${LocalizationService().getString('challengeShare', 'Think you have what it takes to be the next champion? Join Legend11 now and prove your skills! 🚀')}  

${LocalizationService().getString('downloadApp', 'Download the app:')} ${StringConstant.playStoreLink} 
''';

    Share.share(message, subject: LocalizationService().getString('winnerSubject', 'Legend11 Winner: $winnerName'));
  }

//   void shareTeamWinner(String teamName, String matchDetails) {
//     String message = '''
// 🏏 Check Out Recently Played Match Winner's Team on Legend11! 🏆
//
// 📋 Team Name: $teamName
// 🔥 Match: $matchDetails
//
// 💪 My Team Players:  url
//
//
// Download the app: https://example.com
// Don't forget to use my referral code for a bonus! 🎉
// ''';
//
//     Share.share(message, subject: "Winner's Team Performance on Legend11");
//   }
//   void shareWinnerProfile(String winnerName, dynamic prizeAmount) {
//     String message = '''
// 🏆 Meet the Legend11 Champion! 🏏
//
// 🎉 Name: $winnerName
// 💰 Winning Rate: $prizeAmount%
//
// Explore the profile of our star player and get inspired to create your own path to victory!
// 👉 View Profile: $winnerName
//
// Think you have what it takes to be the next champion? Join Legend11 now and prove your skills! 🚀
//
// Download the app: https://example.com
// ''';
//
//     Share.share(message, subject: "Legend11 Winner: $winnerName");
//   }

}
import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_achievement_card.dart';
import 'package:fantasy_app/Custom/custom_career_stats_card.dart';
import 'package:fantasy_app/Custom/custom_list_tile.dart';
import 'package:fantasy_app/Custom/custom_loader_skeleton.dart';
import 'package:fantasy_app/Custom/custom_recently_played_card.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/team_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/Model/user_details_model.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/user_stats_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Views/drawer/setting.dart';
import 'package:fantasy_app/all_repo/drawer_repo.dart';
import 'package:fantasy_app/bloc_files/drawer_cubit/drawer_cubit.dart';
import 'package:fantasy_app/Utils/app_utils.dart';
import 'package:fantasy_app/main.dart';
import 'package:share_plus/share_plus.dart';

//ignore: must_be_immutable
class MyProfile extends StatefulWidget {
  dynamic userId;
  String? fromScreen;
   MyProfile({super.key, required this.userId, this.fromScreen});

  @override
  State<MyProfile> createState() => _MyProfileState();
}

class _MyProfileState extends State<MyProfile> {
  DrawerRepo drawerRepo = DrawerRepo();
  UserDetailsModel? userDetails;
  UserStatsModel? userStatsModel;
  int contestCount=0;
    String? formattedDateUser;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DrawerCubit(drawerRepo),
      child: BlocListener<DrawerCubit, DrawerState>(
        listener: (context, state) {
          if (state is DrawerAPI) {
            //get user data api calling
            context.read<DrawerCubit>().fetchUserWithStats(userId,StringConstant.sportIds);
          }
          if (state is DrawerUserStatsLoaded) {
            //getting data from api success state
            userDetails = state.data;
            userStatsModel=state.userStatsModel;
            DateTime parsedDate = DateTime.parse(userDetails?.data?.createdAt ?? "");
            formattedDateUser = DateFormat('MMM yyyy').format(parsedDate);
            int freeContest=userStatsModel?.data?.freeContestsCount??0;
            int paidContest=userStatsModel?.data?.paidContestsCount??0;
            int freeContestPrivate=userStatsModel?.data?.freePrivateContestsCount??0;
            int paidContestPrivate=userStatsModel?.data?.paidPrivateContestsCount??0;
            contestCount=paidContest+ freeContest + freeContestPrivate +paidContestPrivate;
            profileImage=userDetails?.data?.profilePhoto;
            AppPreference.setString(StringConstant.profilePhoto, userDetails?.data?.profilePhoto);
            AppPreference.setString(StringConstant.userSkillScore, userDetails?.data?.skillScore);
            AppPreference.setString(StringConstant.mobileNumber, userDetails?.data?.mobileNumber);
          }
          if (state is DrawerProfileImageUpdated) {
            //update profile image state
            userDetails = state.data;
            profileImage=userDetails?.data?.profilePhoto;
            AppPreference.setString(StringConstant.profilePhoto, userDetails?.data?.profilePhoto);
          }
          if (state is DrawerError) {
            //throws error message
            showTopSnackBar(context, StringConstant.internalServerError, errorToast);
          }
          if (state is DrawerErrorImage) {
            //throws error message for image size
            showTopSnackBar(context, 'File size exceeds 10 MB. Please select a smaller file.', errorToast);
          }
        },
        child: BlocBuilder<DrawerCubit, DrawerState>(
          builder: (context, state) {
            if (state is DrawerInitial) {
              DeveloperModeChecker.checkAndShowDialog(context);
              DeveloperModeChecker.closeDialog(context);
              //get DrawerAPI state
              context.read<DrawerCubit>().api();
            }
            return WillPopScope(
              onWillPop: () async {
                if(widget.fromScreen=="profile") {
                  callNextScreenWithEnd(context, AppRoute.dashBoardViewPage,
                      argument: {'index': 0});
                } else{
                  pop(context);
                }
                return false;
              },
              child: Scaffold(
                  backgroundColor: inviteBackground,
                  appBar: PreferredSize(
                    preferredSize: const Size.fromHeight(55),
                    child: GradientAppBar(
                      onTap: (){
                        if(widget.fromScreen=="profile") {
                          callNextScreenWithEnd(context, AppRoute.dashBoardViewPage,
                              argument: {'index': 0});
                        } else{
                          pop(context);
                        }
                      },
                      title: LocalizationService().getString('myProfile', StringConstant.myProfile).toUpperCase(),
                      actions: [
                        IconButton(
                          onPressed: () {
                            showModalBottomSheet(
                                constraints: const BoxConstraints(maxWidth: double.infinity),
                                context: context, builder: (builder) {
                                  return Container(
                                      decoration: const BoxDecoration(
                                          color: white,
                                          borderRadius: BorderRadius.only(
                                              topLeft: Radius.circular(1.0),
                                              topRight: Radius.circular(1.0))),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          CustomListTile(
                                            onTap: () {
                                              pop(context);
                                              Navigator.of(context).push(MaterialPageRoute(builder: (context)=> Setting())).then((onValue){
                                                context.read<DrawerCubit>().api();
                                              });
                                            },
                                            title:LocalizationService().getString('infoSettings', StringConstant.infoSettings),
                                            leadingIconPath: ImagePathConstant.setting,
                                          ),
                                          sb(5),
                                          divider(),
                                          CustomListTile(
                                            onTap: () {
                                              pop(context);
                                              shareProfile(userDetails?.data?.referalCode ??"");
                                            },
                                            title:LocalizationService().getString('shareProfile', StringConstant.shareProfile),
                                            leadingIconPath: ImagePathConstant.shareIcon,
                                          ),
                                          sb(5),
                                          divider(),
                                          CustomListTile(
                                            onTap: () {
                                              pop(context);
                                              callNextScreen(context, AppRoute.deleteAccount);
                                            },
                                            title:LocalizationService().getString('deleteAccount', StringConstant.deleteAccount),
                                            leadingIconPath: ImagePathConstant.deleteAccount,
                                          ),
                                          sb(5),
                                        ],
                                      ));
                                });
                          },
                          icon: const Icon(
                            Icons.more_vert, color: white,
                          ),
                          style: ButtonStyle(overlayColor: WidgetStateProperty.all(transparent)),
                        )
                      ],
                    ),
                  ),
                  body:(state is DrawerLoading)
                      ? CustomLoaderSkeleton(
                      widget: SingleChildScrollView(
                        child: Column(
                          children: [
                            sb(15),
                            Container(height: 150,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(color: lightGrey,width: 1),
                                  color: arrowBackground.withOpacity(0.1)),
                              child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Row(
                                      children: [
                                        sbw(10),
                                        Container(height: 60, width: 60,
                                          decoration:const BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: devinderColor,
                                          ),
                                        ),
                                        sbw(10),
                                        Container(height: 20, width: 50,
                                          decoration:const BoxDecoration(
                                            color: devinderColor,
                                          ),
                                        ),
                                        sbw(10),
                                      ],
                                    ),
                                  ),
                                  sb(8),
                                  Container(height: 45,
                                      margin:const EdgeInsets.only(left: 16,right: 16),
                                      decoration: BoxDecoration(
                                        color: arrowBackground.withOpacity(0.3),
                                        border: Border.all(color: arrowBackground,width: 1),
                                        borderRadius: BorderRadius.circular(8)
                                      ),
                                    child: Row(
                                      children: [
                                        sbw(8),
                                        Container(
                                          height: 15,width: 45,color: devinderColor,
                                        ),sbw(8),Container(
                                          height: 15,width: 45,color: devinderColor,
                                        ),
                                        Expanded(child: Container()),
                                        Container(height: 25, width: 65,
                                          decoration: BoxDecoration(
                                              color: arrowBackground.withOpacity(0.1),
                                              border: Border.all(color: arrowBackground,width: 1),
                                              borderRadius: BorderRadius.circular(30)
                                          ),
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
                                  border: Border.all(color: lightGrey,width: 1),
                                  color: arrowBackground.withOpacity(0.1)),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  sb(10),
                                  Row(
                                    children: [
                                      sbw(10),
                                      Container(height: 20, width: 90,
                                        decoration:const BoxDecoration(
                                          color: devinderColor,),
                                      ),
                                      sbw(10),
                                    ],
                                  ),
                                  sb(8),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Container(
                                          padding: const EdgeInsets.only(left: 8,right: 8,top: 8,bottom: 8),
                                            margin: const EdgeInsets.only(left: 8,right: 8),
                                            decoration:   BoxDecoration(
                                              color: arrowBackground.withOpacity(0.3),
                                              border: Border.all(color: arrowBackground,width: 1),
                                              borderRadius: BorderRadius.circular(8)
                                            ),
                                          child: Column(
                                            children: [
                                              Container(height: 35, width: 35,
                                                decoration:const BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: devinderColor,
                                                ),
                                              ),
                                              sb(5),
                                              Container(height: 15, width: 45,
                                                decoration:const BoxDecoration(
                                                  color: devinderColor,
                                                ),
                                              ),
                                              sb(5),
                                              Container(height: 20, width: 35,
                                                decoration:const BoxDecoration(
                                                  color: devinderColor,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        child: Container(
                                          padding: const EdgeInsets.only(left: 8,right: 8,top: 8,bottom: 8),
                                            margin: const EdgeInsets.only(left: 8,right: 8),
                                            decoration:   BoxDecoration(
                                              color: arrowBackground.withOpacity(0.3),
                                              border: Border.all(color: arrowBackground,width: 1),
                                              borderRadius: BorderRadius.circular(8)
                                            ),
                                          child: Column(
                                            children: [
                                              Container(height: 35, width: 35,
                                                decoration:const BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: devinderColor,
                                                ),
                                              ),
                                              sb(5),
                                              Container(height: 15, width: 45,
                                                decoration:const BoxDecoration(
                                                  color: devinderColor,
                                                ),
                                              ),
                                              sb(5),
                                              Container(height: 20, width: 35,
                                                decoration:const BoxDecoration(
                                                  color: devinderColor,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ), 
                                      Expanded( 
                                        child: Container(
                                          padding: const EdgeInsets.only(left: 8,right: 8,top: 8,bottom: 8),
                                            margin: const EdgeInsets.only(left: 8,right: 8),
                                            decoration:   BoxDecoration(
                                              color: arrowBackground.withOpacity(0.3),
                                              border: Border.all(color: arrowBackground,width: 1),
                                              borderRadius: BorderRadius.circular(8)
                                            ),
                                          child: Column(
                                            children: [
                                              Container(height: 35, width: 35,
                                                decoration:const BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: devinderColor,
                                                ),
                                              ),
                                              sb(5),
                                              Container(height: 15, width: 45,
                                                decoration:const BoxDecoration(
                                                  color: devinderColor,
                                                ),
                                              ),
                                              sb(5),
                                              Container(height: 20, width: 35,
                                                decoration:const BoxDecoration(
                                                  color: devinderColor,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        child: Container(
                                          padding: const EdgeInsets.only(left: 8,right: 8,top: 8,bottom: 8),
                                            margin: const EdgeInsets.only(left: 8,right: 8),
                                            decoration:   BoxDecoration(
                                              color: arrowBackground.withOpacity(0.3),
                                              border: Border.all(color: arrowBackground,width: 1),
                                              borderRadius: BorderRadius.circular(8)
                                            ),
                                          child: Column(
                                            children: [
                                              Container(height: 35, width: 35,
                                                decoration:const BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: devinderColor,
                                                ),
                                              ),
                                              sb(5),
                                              Container(height: 15, width: 45,
                                                decoration:const BoxDecoration(
                                                  color: devinderColor,
                                                ),
                                              ),
                                              sb(5),
                                              Container(height: 20, width: 35,
                                                decoration:const BoxDecoration(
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
                                  Container(
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: devinderColor.withOpacity(0.5),
                                    ),child: Container(
                                    margin: const EdgeInsets.only(top: 9,bottom: 9),
                                    height: 30,width: deviceWidth(context)*0.6,
                                    color: white,),
                                  ),
                                ],
                              ),
                            ),
                            sb(15),
                            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                      color: arrowBackground.withOpacity(0.8)),
                                  height: 35,width: 85,
                                ),
                                Container(
                                  decoration: BoxDecoration(
                                      color: arrowBackground.withOpacity(0.8)),
                                  height: 35,width: 45,
                                )
                              ],
                            ),
                            sb(15),
                            Container(
                              padding: const EdgeInsets.only(top:8,bottom: 8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: arrowBackground,width: 1.5)
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      sbw(8),
                                      Container(height: 25,width: 35,color: devinderColor,),
                                      sbw(8),
                                      Container(height: 25,width: 35,color: devinderColor,),
                                      Expanded(child: Container()),
                                      Container(height: 25,width: 85,
                                        decoration: BoxDecoration(
                                          color: lightGrey.withOpacity(0.8),
                                          borderRadius: BorderRadius.circular(30)
                                        ),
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
                                        height: 25,width: deviceWidth(context) * 0.4,
                                        decoration: BoxDecoration(
                                            color: lightGrey.withOpacity(0.8),
                                            borderRadius: BorderRadius.circular(3)
                                        ),
                                      ),
                                      sbw(8),
                                    ],
                                  ),
                                  sb(5),
                                  Container(
                                    decoration: BoxDecoration(color: lightGrey.withOpacity(0.1),),
                                    child: Row(crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          height: 25,width: deviceWidth(context) * 0.3,
                                          decoration: BoxDecoration(
                                              color: lightGrey.withOpacity(0.8),
                                              borderRadius: BorderRadius.circular(3)
                                          ),
                                        ),
                                        Expanded(child: Container()),
                                        Column(crossAxisAlignment: CrossAxisAlignment.end,
                                          children: [
                                            Container(
                                              height: 25,width: deviceWidth(context) * 0.3,
                                              decoration: BoxDecoration(
                                                  color: lightGrey.withOpacity(0.8),
                                                  borderRadius: BorderRadius.circular(3)
                                              ),
                                            ),
                                            sb(8),
                                            Container(
                                              height: 25,width: deviceWidth(context) * 0.1,
                                              decoration: BoxDecoration(
                                                  color: lightGrey.withOpacity(0.8),
                                                  borderRadius: BorderRadius.circular(3)
                                              ),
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
                      listLength: 1)
                      : SingleChildScrollView(
                    child: Column(
                      children: [
                        Container(
                          margin: const EdgeInsets.only(top: 24, right: 16, left: 16),
                          width: deviceWidth(context),
                          padding: const EdgeInsets.only(
                              top: 16, left: 16, right: 16, bottom: 10),
                          decoration: BoxDecoration(
                              color: white,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: myMatchCardBg, width: 1)),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Stack(children: [
                                    Container(height: 68, width: 68,
                                      margin: const EdgeInsets.only(right: 8),
                                      decoration: BoxDecoration(shape: BoxShape.circle,
                                        border: Border.all(color: myMatchCardBg, width: 1),
                                      ),
                                      child: ClipOval(
                                        child: CachedNetworkImage(
                                          imageUrl: userDetails?.data?.profilePhoto ??
                                              ImagePathConstant.networkImage2, fit: BoxFit.cover,
                                          errorWidget: (context, url, err) =>
                                              Image.network(ImagePathConstant
                                                  .networkImage2),
                                        ),
                                      ),
                                    ),
                                    // Container(
                                    //   height: getHeight(80, context),
                                    //   width: getWidth(80, context),
                                    //   margin: const EdgeInsets.only(right: 8),
                                    //   decoration: const BoxDecoration(
                                    //     shape: BoxShape.circle,
                                    //   ),
                                    //   child: CircleAvatar(
                                    //     radius: 25, backgroundColor: transparent,
                                    //     backgroundImage: (userDetails
                                    //                     ?.data?.profilePhoto != "" &&
                                    //             userDetails?.data?.profilePhoto != null)
                                    //         ? NetworkImage(userDetails?.data?.profilePhoto ?? '')
                                    //         : const AssetImage(ImagePathConstant.dummyUserProfileImage,),
                                    //   ),
                                    // ),
                                    Positioned(top: 40, left: 45,
                                        child: InkWell(
                                          onTap: () async {
                                            showModalBottomSheetWithProvider(context);
                                          },
                                          child: Container(
                                            height: getHeight(30, context),
                                            width: getWidth(30, context),
                                            decoration: const BoxDecoration(
                                                shape: BoxShape.circle, color: blackBg),
                                            child: Icon(
                                              Icons.camera_alt_outlined,
                                              size: getIconSize(18, context),
                                              color: white,
                                            ),
                                          ),
                                        ))
                                  ]),
                                  sbw(8),
                                  Expanded(
                                    child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(userTeamName??userDetails?.data?.username.toString() ?? "",
                                            style: TextThemeFile.black16SemiBold(context)),
                                        Row(
                                          children: [
                                            Text(userDetails?.data?.fullName.toString() ?? "",
                                                style: TextThemeFile.activeText12MediumPoppins(context)),
                                            sbw(5),
                                          ],
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                              if(int.parse(userDetails?.data?.skillScore??'0') >0 )Container(
                                alignment: Alignment.center,
                                margin: const EdgeInsets.only(
                                    top: 8, right: 0, left: 0),
                                padding: const EdgeInsets.fromLTRB(8, 8, 8, 8),
                                decoration: BoxDecoration(
                                    color: fieldBoxBg,
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                        color: arrowBackground, width: 1)),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    //it will use in future
                                    const Row(
                                      children: [
                                      /*  Text(
                                          '2',
                                          style:
                                              TextThemeFile.black12Bold(context),
                                        ),
                                        sbw(3),
                                        Text(
                                          StringConstant.followers,
                                          style:
                                              TextThemeFile.activeText12Poppins(
                                                  context),
                                        ),
                                        sbw(10),
                                        Text(
                                          '4',
                                          style:
                                          TextThemeFile.black12Bold(context),
                                        ),
                                        sbw(3),
                                        Text(
                                          StringConstant.following,
                                          style:
                                          TextThemeFile.activeText12Poppins(
                                              context),
                                        )*/
                                      ],
                                    ),
                                    if(int.parse(userDetails?.data?.skillScore??'0') >0)InkWell(
                                      onTap: (){
                                        callNextScreen(context, AppRoute.skillScore,argument: {'userId': userId,'isFromProfile':true});
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.fromLTRB(8, 8, 8, 8),
                                        decoration: BoxDecoration(
                                            color: white,
                                            borderRadius:
                                                BorderRadius.circular(140),
                                            border: Border.all(
                                                color: myMatchCardBg, width: 2)),
                                        child: Text(
                                          '${LocalizationService().getString('skillScore',
                                              StringConstant.skillScore.toUpperCase())}: '
                                              '${(userDetails?.data?.skillScore != null && userDetails!.data!.skillScore!.length >= 3)
                                              ? userDetails?.data!.skillScore!.substring(0, 3)
                                              : userDetails?.data?.skillScore ?? ''}',
                                          style: TextThemeFile.black10BoldPoppins(context),
                                        ),

                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        InkWell(
                          overlayColor: WidgetStateProperty.all(transparent),
                          onTap: (){
                            callNextScreen(context, AppRoute.userCareerStats,argument: {'userId': userId,
                              "sportList":StringConstant.sportIds,"fromScreen":"user"});
                          },
                          child: CustomCareerStatsCard(
                            contestCount: contestCount.toString(),
                            matchesCount: userStatsModel?.data?.matches.toString()??'',
                            losingCount: userStatsModel?.data?.lostMatch.toString()??'',
                            winningCount: userStatsModel?.data?.winRate.toString()??'',
                            joiningLine: "${LocalizationService().getString('playingSinceOnLegend', StringConstant.playingSinceOnLegend)} ${formattedDateUser ??""}",
                          ),
                        ),
                        Container(
                          alignment:Alignment.centerLeft,
                          margin: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                          child: Text( LocalizationService().getString('achievements', StringConstant.achievement),
                            style: TextThemeFile.black16SemiBold(context),
                           ),
                        ),
                        Container(
                          margin:const EdgeInsets.only(left: 16,right: 16,top: 10),
                          child: SingleChildScrollView(scrollDirection: Axis.horizontal,
                            child: GestureDetector(
                              onTap: (){
                                callNextScreen(context, AppRoute.levelScreen);
                              },
                              child: CustomAchievementCard(
                                levelNo:userStatsModel?.data?.data?.levelNumber.toString() ??"",
                                tagLine: userStatsModel?.data?.data?.reqForNext?.message ??"",
                                levelTotalCount:userStatsModel?.data?.data?.reqForNext?.isLastLevel==true?userStatsModel?.data?.data?.legendCoins ??0:userStatsModel?.data?.data?.reqForNext?.threshold ??0,
                                levelAchieveCount: userStatsModel?.data?.data?.legendCoins ??0,
                                bgColor: lightRed,
                                imageUrl: ImagePathConstant.networkImage2,
                              ),
                            )
                          ),
                        ),
                        if(userStatsModel?.data?.recentMatches?.isNotEmpty??false)...[
                          Container(
                            margin: const EdgeInsets.fromLTRB(16, 16, 16, 7),
                            child: InkWell(
                              onTap: () {
                                callNextScreen(context, AppRoute.userCareerStats,argument: {'userId': userId, "sportList":StringConstant.sportIds,"fromScreen":""});
                              },
                              overlayColor: WidgetStateColor.transparent,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                      child: Text( LocalizationService().getString('recentlyPlayed', StringConstant.recentlyPlayed),
                                        style: TextThemeFile.black16SemiBold(context),
                                      )),
                                  Text( LocalizationService().getString('viewAll', StringConstant.viewAll),
                                    style: TextThemeFile.black12Poppins(context),
                                  ),
                                  sbw(8),
                                  Icon(
                                    Icons.arrow_forward_ios,
                                    size: getIconSize(14, context),
                                  )
                                ],
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 16.0,right: 16,bottom: 16),
                            child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  children:List.generate(userStatsModel?.data?.recentMatches?.length??0, (index) {
                                    return CustomRecentlyPlayedCard(
                                        team1Name: userStatsModel?.data?.recentMatches?[index].matchDetails?.team1?.teamSName??'',
                                        team2Name: userStatsModel?.data?.recentMatches?[index].matchDetails?.team2?.teamSName??'',
                                        team2ImageUrl:userStatsModel?.data?.recentMatches?[index].matchDetails?.team2Image??
                                            ImagePathConstant.teamDummyImage,
                                        team1ImageUrl:userStatsModel?.data?.recentMatches?[index].matchDetails?.team1Image??
                                            ImagePathConstant.teamDummyImage,
                                        sportName: userStatsModel?.data?.recentMatches?[index].matchDetails?.sportId.toString()??'1',
                                        winningTagLine: userStatsModel?.data?.recentMatches?[index].matchDetails?.status??'',
                                        date: formatDateToIST(int.parse(
                                            userStatsModel?.data?.recentMatches?[index].matchDetails
                                                ?.startDate ??
                                                ''),format: 'dd MMM yyyy'),
                                        createdTeamCount: userStatsModel?.data?.recentMatches?[index].teamCount.toString()??'',
                                        highestPoint: userStatsModel?.data?.recentMatches?[index].maxTeamPoints,
                                        highestPointTeamName: userStatsModel?.data?.recentMatches?[index].teamData?.userTeamName??'',
                                        dreamTeamPoints: '0',
                                      teamData: userStatsModel?.data?.recentMatches?[index].teamData??TeamData(),
                                      upcomingMatchData: userStatsModel?.data?.recentMatches?[index].matchDetails??UpcomingMatchData(),
                                    shareTap: (){
                                      shareTeam(userStatsModel?.data?.recentMatches?[index].teamData?.userTeamName??'',
                                          "${userStatsModel?.data?.recentMatches?[index].matchDetails?.team1?.teamName??''} VS  ${userStatsModel?.data?.recentMatches?[index].matchDetails?.team1?.teamName ??''}");
                                    },);
                                  }),
                                )),
                          )
                        ]
                      ],
                    ),
                  )
                  ),
            );
          },
        ),
      ),
    );
  }
  void shareTeam(String teamName, String matchDetails) {
    String message = '''
    ${LocalizationService().getString('checkOutTeam', '🏏 Check out my team on Legend11! 🏆')}  
${LocalizationService().getString('teamName', '📋 Team Name:')} $teamName  
${LocalizationService().getString('matchDetails', '🔥 Match:')} $matchDetails  

${LocalizationService().getString('teamPlayers', '💪 Team Players:')} 

${LocalizationService().getString('challengeShare', 'Think you have what it takes to be the next champion? Join Legend11 now and prove your skills! 🚀')}  

${LocalizationService().getString('downloadApp', 'Download the app:')} ${StringConstant.playStoreLink} 
${LocalizationService().getString('useReferralCode', 'Don\'t forget to use my referral code for a bonus! 🎉')} 
''';

    Share.share(message, subject:LocalizationService().getString('subjectFantasy', 'My Fantasy Team on Legend11'));
  }
//   void shareTeam(String teamName, String matchDetails) {
//     String message = '''
// 🏏 Check Out My Recently Played Match on Legend11! 🏆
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
//     Share.share(message, subject: "My Team's Performance on Legend11");
//   }
  //profile image selection 
  void showModalBottomSheetWithProvider(BuildContext parentContext) {
    showModalBottomSheet(
      context: parentContext, isScrollControlled: true,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
          ),
          child: Row(crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: InkWell(
                  onTap: () async {
                    File? imageFile = await AppUtils().pickImage(ImageSource.camera,context);
                    if (imageFile != null) {
                      pop(context);
                      parentContext.read<DrawerCubit>()
                          .uploadProfileImage(imageFile.path,userStatsModel??UserStatsModel());
                    }

                  },
                  child: Column(mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.photo_camera,
                          size: 55, color: splashBgColor),
                      Text(
                        LocalizationService().getString('camera', StringConstant.camera),
                        style: TextThemeFile.black16MediumPoppins(parentContext),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: InkWell(
                  onTap: () async {
                    File? imageFile =
                        await AppUtils().pickImage(ImageSource.gallery,context);
                    if (imageFile != null) {
                      pop(context);
                      parentContext.read<DrawerCubit>()
                          .uploadProfileImage(imageFile.path,userStatsModel??UserStatsModel());

                    }

                  },
                  child: Column(mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.photo, size: 55, color: splashBgColor),
                      Text(
                        LocalizationService().getString('gallery', StringConstant.gallery),
                        style: TextThemeFile.black16MediumPoppins(parentContext),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }


  void shareProfile(String referralCode) {
    final String profileUrl = "${ApiConstant.profileShareDeepLink}$userId"; // Dynamic profile link
    String message = '''
${LocalizationService().getString('legendProfileTitle', StringConstant.legendProfileTitle)}

${LocalizationService().getString('username', StringConstant.username)} ${userTeamName?.toUpperCase()}  
${LocalizationService().getString('referralCode', StringConstant.referralCode)} $referralCode  

${LocalizationService().getString('joinLegend11', StringConstant.joinLegend11)}  
${LocalizationService().getString('profileLink', StringConstant.profileLink)} $profileUrl  

${LocalizationService().getString('useReferralCode',StringConstant.useReferralCode)}
''';

    Share.share(message, subject: LocalizationService().getString('profileSubject',StringConstant.profileSubject ));
  }

}

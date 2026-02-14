import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
// import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_list_tile.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/all_repo/drawer_repo.dart';
import 'package:fantasy_app/bloc_files/drawer_cubit/drawer_cubit.dart';
import 'package:fantasy_app/main.dart';

class DrawerScreen extends StatefulWidget {
  const DrawerScreen({super.key});

  @override
  State<DrawerScreen> createState() => _DrawerScreenState();
}
class _DrawerScreenState extends State<DrawerScreen> {
  // final FirebaseAuth firebaseAuth = FirebaseAuth.instance;
  final GoogleSignIn googleSignIn = GoogleSignIn();
  final DrawerRepo drawerRepo = DrawerRepo();
  Map<String, dynamic> userDetailsModel = {};

  String skillScore='0';
  String balance='0';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => DrawerCubit(drawerRepo)..loadUserName(),
        child: BlocListener<DrawerCubit, DrawerState>(
          listener: (context, state) {
            if (state is DrawerLoaded) {
              userDetailsModel = state.data;
              skillScore=userDetailsModel['skillScore'];
              balance=userDetailsModel['balance'];
            }
            if(state is DrawerError){
              showTopSnackBar(context, state.error, errorToast);
            }
          },
          child: BlocBuilder<DrawerCubit, DrawerState>(
            builder: (context, state) {
              return Scaffold(
                  appBar: AppBar(
                    toolbarHeight: 150,
                    systemOverlayStyle: SystemUiOverlayStyle.light,
                    automaticallyImplyLeading: false,
                    title: Padding(
                      padding: const EdgeInsets.only(
                          top: 0.0, left: 0, right: 0, bottom: 10),
                      child: Column(
                        children: [
                          ListTile(
                            onTap:() {
                              if( aadharVerifyStatus==false){
                                showTopSnackBar(context, aadharStatus=="InReview"?"Your aadhaar details is in Review":"Please verify Aadhaar to access this section.", warnToast);
                                Future.delayed(const Duration(seconds: 1), () async {
                                  callNextScreenThen(context, AppRoute.verifyDetails,(then){
                                    callNextScreenAndClearStack(context, AppRoute.dashBoardViewPage,
                                        argument: {'index': 0});
                                  });
                                });
                              } else{
                                pop(context);
                                callNextScreenWithEnd(context, AppRoute.myProfilePage,argument: {'fromScreen': "profile"});
                              }
                            },
                            leading: ProfileAvatar(completionPercentage: (double.parse(profileCompletePercentage)/100),profileImage: profileImage,)/*Container(height: 45, width: 45,
                              decoration: BoxDecoration(shape: BoxShape.circle,
                                color: myMatchCardBg,
                                border: Border.all(color: myMatchCardBg, width: 1),
                              ),
                              child: ClipOval(
                                child: CachedNetworkImage(
                                  imageUrl:profileImage ??
                                      ImagePathConstant.networkImage2, fit: BoxFit.cover,
                                  errorWidget: (context, url, err) =>
                                      Image.asset(ImagePathConstant.noProfileImage),
                                ),
                              ),
                            )*/,
                            
                            title: Text(
                              userDetailsModel['username'] ?? 'USERNAME',
                              style: TextThemeFile.white16BoldPoppins(context),
                            ),
                            trailing: const Icon(
                              Icons.arrow_forward_ios,
                              color: white, size: 20,
                            ),
                            subtitle:userDetailsModel['aadharVerifyStatus']==false?null: (int.parse(skillScore)>0) ? Text(
                              '${LocalizationService().getString('skillScore',
                                  StringConstant.skillScore)}: $skillScore',
                              style: TextThemeFile.white12OpacityPoppins(
                                  context),
                            ) : null,
                          ),
                          sb(5),
                          GestureDetector(
                            onTap:()  {
                              if( aadharVerifyStatus==false){
                                //pop(context);
                                showTopSnackBar(context,aadharStatus=="InReview"?"Your aadhaar details is in Review": "Please verify Aadhaar to access this section.", warnToast);
                                Future.delayed(const Duration(seconds: 1), () async {
                                  callNextScreenThen(context, AppRoute.verifyDetails,(then){
                                    callNextScreenAndClearStack(context, AppRoute.dashBoardViewPage,
                                        argument: {'index': 0});
                                  });
                                });
                              } else{
                                pop(context);
                                callNextScreen(context, AppRoute.myBalancePage,argument: userDetailsModel);
                              }
                            },
                            child: Container(
                              width: MediaQuery.of(context).size.width,
                              decoration: BoxDecoration(
                                color: white,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: ListTile(
                                minTileHeight: 50,
                                leading: SizedBox(
                                  height: 25, width: 25,
                                  child: SvgPicture.asset(
                                    ImagePathConstant.walletIcon,
                                    colorFilter: const ColorFilter.mode(blackBg, BlendMode.srcIn),
                                  ),
                                ),
                                title: Text(double.parse(balance) > 0?
                                  LocalizationService().getString(
                                      'myBalance', StringConstant.myBalance):LocalizationService().getString(
                                    'myBonus', StringConstant.myBonus),
                                  style: TextThemeFile.black14SemiBold(
                                      context),
                                ),
                                trailing:  RichText(
                                    text:  TextSpan(children: [
                                      TextSpan(
                                        text: StringConstant.rupeesTitle,
                                        style: TextThemeFile.black14SemiBold(context),
                                      ),
                                      TextSpan(
                                        text: formatToIndianCurrency(double.parse(balance) > 0 ? balance:userWalletBonus.toString()),
                                        style:  TextThemeFile.black14SemiBold(context),
                                      ),
                                    ])),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    flexibleSpace: Container(
                      width: deviceWidth(context),
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                            end: Alignment.centerRight,
                            colors: [dashboardGradient1, dashboardGradient2],
                            stops: [0.2, 1.0]),
                      ),

                    ),
                  ),
                  body: Column(
                    children: [
                      Expanded(child: SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.all(18.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Card( color: white, elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(0),
                                ),
                                child: Column(
                                  children: [
                                    sb(5),
                                    userDetailsModel['aadharVerifyStatus']==false?Container() : CustomListTile(
                                      leadingIconPath: ImagePathConstant.walletIcon,
                                      title: LocalizationService()
                                          .getString('refer', StringConstant.refer),
                                      onTap: () {
                                        pop(context);
                                        callNextScreen(context, AppRoute.inviteFriendsPage);
                                      },
                                    ),
                                    userDetailsModel['aadharVerifyStatus']==false?Container() :   sb(5),
                                    userDetailsModel['aadharVerifyStatus']==false?Container() :   divider(),
                                    sb(5),
                                    CustomListTile(
                                      leadingIconPath: ImagePathConstant.setting,
                                      title: LocalizationService().getString(
                                          'setting', StringConstant.setting),
                                      onTap: () {
                                        pop(context);
                                        callNextScreen(context, AppRoute.settingPage);
                                      },
                                    ),
                                    sb(5),
                                    divider(),
                                    sb(5),
                                    CustomListTile(
                                      leadingIconPath: ImagePathConstant.headset,
                                      title: LocalizationService()
                                          .getString('help', StringConstant.help),
                                      onTap: () {
                                        pop(context);
                                        callNextScreen(context, AppRoute.helpSupportPage);
                                      },
                                    ),
                                    sb(5),
                                    userDetailsModel['aadharVerifyStatus']==false?Container() :divider(),
                                    userDetailsModel['aadharVerifyStatus']==false?Container() :sb(5),
                                    userDetailsModel['aadharVerifyStatus']==false?Container() : CustomListTile(
                                      leadingIconPath: ImagePathConstant.chat,
                                      title: LocalizationService().getString('challenge', StringConstant.challenge),
                                      onTap: () {
                                        pop(context);
                                        callNextScreen(context, AppRoute.chatScreen);
                                      },
                                      widget:unReadChallenge> 0?Container(
                                        padding: const EdgeInsets.all(4),
                                        decoration: const BoxDecoration(
                                          shape: BoxShape.circle,color: mainColor2
                                        ),
                                        child: Text(unReadChallenge.toString(),style: TextThemeFile.white12Medium(context),),
                                      ):null,
                                    ),
                                    sb(5),
                                    if(webViewData['howToPlay'] != '')...[
                                      divider(),
                                      sb(5),
                                      CustomListTile(
                                          onTap: (){
                                            pop(context);
                                            callNextScreen(context, AppRoute.webView,argument: {'screenName':'6'});
                                          },
                                          leadingIconPath: ImagePathConstant.howPlay,
                                          title: LocalizationService().getString('howPlay', StringConstant.howPlay)),
                                    ]
                            ],
                          ),
                        ),
                        sb(15),
                        Text( LocalizationService().getString('moreApp', StringConstant.moreApp)),
                        sb(5),
                        Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(0),
                          ),
                          color: white, elevation: 0,
                          child: Column(
                            children: [
                              sb(5),
                            CustomListTile(
                              leadingIconPath: ImagePathConstant.guideline,
                              title:LocalizationService().getString(
                                  'privacy', StringConstant.privacy),
                              trailingIconPath: ImagePathConstant.rightArrow,
                              onTap: (){
                                pop(context);
                                callNextScreen(context, AppRoute.webView,argument: {"screenName":'18'});
                              },
                            ),
                            sb(5),
                            divider(),
                              sb(5),
                              CustomListTile(
                                onTap: (){
                                  pop(context);
                                  callNextScreen(context, AppRoute.webView,argument: {"screenName":'2'});
                                },
                                leadingIconPath: ImagePathConstant.legally,
                                title: LocalizationService().getString(
                                    'legally', StringConstant.legally),
                                trailingIconPath: ImagePathConstant.rightArrow,
                              ),
                              sb(5),
                              divider(),
                              sb(5),
                              CustomListTile(
                                onTap: (){
                                  pop(context);
                                  callNextScreen(context, AppRoute.webView,argument: {"screenName":'1'});
                                },
                                leadingIconPath: ImagePathConstant.terms,
                                title: LocalizationService().getString('terms', StringConstant.terms),
                                trailingIconPath: ImagePathConstant.rightArrow,
                              ),
                              sb(5),
                              if(webViewData['playResponsible'] != '')...[
                                divider(),
                                sb(5),
                                CustomListTile(
                                  leadingIconPath: ImagePathConstant.responsibly,
                                  title: LocalizationService().getString(
                                      'playResp', StringConstant.playResp),
                                  trailingIconPath: ImagePathConstant.rightArrow,
                                  onTap: (){
                                    pop(context);
                                    callNextScreen(context, AppRoute.webView,argument: {'screenName':'5'});
                                  },
                                ),
                                sb(5),
                              ],
                              if(webViewData['aboutUs'] != '')...[
                                divider(),
                                sb(5),
                                CustomListTile(
                                  leadingIconPath: ImagePathConstant.aboutUs,
                                  title: LocalizationService().getString(
                                      'aboutUs', StringConstant.aboutUs),
                                  trailingIconPath: ImagePathConstant.rightArrow,
                                  onTap: (){
                                    pop(context);
                                    callNextScreen(context, AppRoute.webView,argument: {'screenName':'4'});
                                  },
                                ),
                                sb(5),
                              ],
                              divider(),
                              sb(5),
                              CustomListTile(
                                leadingIconPath: ImagePathConstant.question,
                                title: LocalizationService().getString(
                                    'businessInquiry', StringConstant.businessInquiry),
                                trailingIconPath: ImagePathConstant.rightArrow,
                                onTap: (){
                                  pop(context);
                                  callNextScreen(context, AppRoute.businessInquiry);
                                },
                              ),
                              sb(5),
                              divider(),
                              sb(5),
                              CustomListTile(
                                leadingIconPath: ImagePathConstant.logout,
                                title: LocalizationService().getString(
                                    'logout', StringConstant.logout),
                                onTap: () async {
                                  showLogoutDialog(context,() async{
                                    await AppPreference.setBool('isLoggedIn', false);
                                    await AppPreference.setBool(StringConstant.isLicenseVerify, false);
                                    // await firebaseAuth.signOut();
                                    await googleSignIn.signOut();
                                    // await FirebaseAuth.instance.signOut();
                                    unReadChallenge=0;unReadNotification=0;
                                    userName="";userId="";profileImage="";initialTab=0;sportTab=0;
                                    isUserLicenseVerify=false;panVerifyStatus=false;
                                    aadharVerifyStatus=false;
                                    aadharStatus="";
                                    profileCompletePercentage='0';
                                    minApplicableBonus='0';
                                    userWalletBonus='0';
                                    screenShotPermission=true;
                                    totalLegendCoins="";deviceToken="";
                                    FacebookAuth.instance.logOut();
                                    CacheManagerLocalData cache=CacheManagerLocalData();
                                    cache.removeCache();
                                    await AppPreference.clearPreference();
                                    pop(context);
                                    if(bannerModel.isLicenseMandatory??false){
                                      callNextScreenAndClearStack(context,AppRoute.licensePage);
                                    }else{

                                      callNextScreenAndClearStack(context,AppRoute.loginWidgetPage,argument: {"from": "1"});
                                    }

                                  });
                                 },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ))
                      ],
                    )
    );
  },
),
));
  }

  void showLogoutDialog(BuildContext context,VoidCallback onTap) {
    if (Platform.isAndroid) {
     showAndroidLogoutDialog(context,onTap);
    } else if (Platform.isIOS) {
      showIOSLogoutDialog(context,onTap);
    }
  }
  void showAndroidLogoutDialog(BuildContext context,VoidCallback onTap) {
    showDialog(
      context: context,
        barrierDismissible:false,
      builder: (context) {
        return AlertDialog(
          backgroundColor: white,
           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
           actionsPadding: const EdgeInsets.only(bottom: 16,right: 16),
          contentPadding: const EdgeInsets.only(left: 16,right: 0,top: 16,bottom: 0),
          title:  Text(LocalizationService().getString('logout',StringConstant.logout)),
          titlePadding: const EdgeInsets.only(left: 16,top: 16),
          content:  Text(LocalizationService().getString('areYouSureLogOut',StringConstant.areYouSureLogOut)),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Close the dialog
              },
              child: Text(LocalizationService().getString('cancel',StringConstant.cancel)),
            ),
            InkWell(
              onTap: onTap,
              child:  Text(LocalizationService().getString('logout',StringConstant.logout),style: const TextStyle(color: mainColor2),),
            ),
          ],
        );
      },
    );
  }

  void showIOSLogoutDialog(BuildContext context,VoidCallback onTap) {
    showCupertinoDialog(
      context: context,
      builder: (context) {
        return CupertinoAlertDialog(
          title:  Text(LocalizationService().getString('logout',StringConstant.logout)),
          content:  Text(LocalizationService().getString('areYouSureLogOut',StringConstant.areYouSureLogOut)),
          actions: [
            CupertinoDialogAction(
              onPressed: () {
                Navigator.pop(context); // Close the dialog
              },
              child:  Text(LocalizationService().getString('cancel',StringConstant.cancel)),
            ),
            CupertinoDialogAction(
              onPressed: onTap,
             isDestructiveAction: true,
              child: Text(LocalizationService().getString('logout',StringConstant.logout)),
            ),
          ],
        );
      },
    );
  }

  void performLogout(BuildContext context) async{
   // Perform the logout logic here


  }

}

class ProfileAvatar extends StatelessWidget {
  final String? profileImage;
  final double completionPercentage; // Value from 0.0 to 1.0 (0% - 100%)

  const ProfileAvatar({super.key, this.profileImage, required this.completionPercentage});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Background white border
        Container(
          height: 50,
          width: 50,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
          ),
        ),
        SizedBox(
          height: 50,
          width: 50,
          child: CircularProgressIndicator(
            value: completionPercentage, // Progress based on percentage
            strokeWidth:completionPercentage>=1?0: 3.5,
            backgroundColor: white, // Unfilled part of border
            valueColor:   AlwaysStoppedAnimation<Color>(completionPercentage>=1?transparent:green), // Filled part of border
          ),
        ),

        // Profile Image
        Container(
          height: completionPercentage<1?46:50,
          width: completionPercentage<1?46:50,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,),
          child: ClipOval(
            child: CachedNetworkImage(
              imageUrl: profileImage ??ImagePathConstant.networkImage2,// Placeholder if no image
              fit: BoxFit.cover,
    errorWidget: (context, url, err) =>
    Image.asset(ImagePathConstant.noProfileImage), // Fallback image
            ),
          ),
        ),
      ],
    );
  }
}

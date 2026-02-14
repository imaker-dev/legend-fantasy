import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/referal_code_model.dart';
import 'package:fantasy_app/Model/referal_details_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/all_repo/referal_repo.dart';
import 'package:fantasy_app/bloc_files/referal_bloc/referal_cubit.dart';
import 'package:fantasy_app/main.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class InviteFriends extends StatefulWidget {
  const InviteFriends({super.key});

  @override
  State<InviteFriends> createState() => _InviteFriendsState();
}

class _InviteFriendsState extends State<InviteFriends> {
  bool isClick = false;
  double progressValue = 1 - (2000 / 5000);
  bool isClickOnChallenge = false;
  //manage back screen
  Future<bool> _willPopCallback() async {
    if (isClickOnChallenge == true) {
      setState(() {
        isClickOnChallenge = false;
        isClick = true;
      });
    } else if (isClick == true) {
      setState(() {
        isClickOnChallenge = false;
        isClick = false;
      });
    } else {
      pop(context);
    }
    return false;
  }
  ReferalRepo referalRepo= ReferalRepo();
  ReferalCodeModel referalCodeModel= ReferalCodeModel();
  ReferalDetailsModel referalDetailsModel= ReferalDetailsModel();
  String? referCode;
  List<ReferralData>? referralDataList;
  String? userReferalProfile;
  ReferralData referralData= ReferralData();
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
  create: (context) => ReferalCubit(referalRepo),
  child: BlocListener<ReferalCubit, ReferalState>(
  listener: (context, state) {
    if (state is ReferalAPI) {
      //api calling to get referal code
       context.read<ReferalCubit>().getReferalCode();
    }
    if(state is ReferalLoaded) {
      //get api data after api success response
      referalCodeModel=state.data;
      referCode= referalCodeModel.data?.user?.referalCode;
    }
    if(state is ReferalDetailLoaded) {
      //get api data after api success response referal details
      referalDetailsModel=state.data;
      referralDataList=referalDetailsModel.data?.referralData;
    }
    if (state is ReferalError) {
      //throws error message api response
      showTopSnackBar(context,state.error, errorToast);
    }
    if(state is ReferalErrorCatch){
      //throws error message catch
      showTopSnackBar(context,state.error, errorToast);
    }
  },
  child: BlocBuilder<ReferalCubit, ReferalState>(
  builder: (context, state) {
    if (state is ReferalInitial) {
      DeveloperModeChecker.checkAndShowDialog(context);
      DeveloperModeChecker.closeDialog(context);
      //calling ReferalAPI state to call api
      context.read<ReferalCubit>().api();
    }
    if (state is ReferalLoading) {
     showProgressBar();
    }
    return Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(55),
          child: GradientAppBar(
            onTap: () {
              if (isClickOnChallenge == true) {
                setState(() {
                  isClickOnChallenge = false;
                  isClick = true;
                });
              } else if (isClick == true) {
                setState(() {
                  isClickOnChallenge = false;
                  isClick = false;
                });
              } else {
                pop(context);
              }
            },
            title: LocalizationService().getString('inviteFriends', StringConstant.inviteFriends),
            actions: [
              if(webViewData['inviteFrdhelp'] != '')GestureDetector(
                onTap: (){
                  callNextScreen(context, AppRoute.webView,argument: {'screenName':'14'});
                },
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: SvgPicture.asset(
                    ImagePathConstant.question,
                    colorFilter: const ColorFilter.mode(white, BlendMode.srcIn),
                  ),
                ),
              )
            ],
          ),
        ),
        body: WillPopScope(
          onWillPop: _willPopCallback,
          child:(state is ReferalLoading)?showProgressBar(): Stack(
            children: [isClick == false
            //invite 1st screen
                  ? Column(
                      children: [
                        Padding(padding: const EdgeInsets.all(12.0),
                          child: state is ReferalError?
                          Text(state.error, textAlign: TextAlign.center,
                             style: TextThemeFile.black14BoldPoppins(context),
                           ):
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                isClick = true;
                              });
                              context.read<ReferalCubit>().getReferalDetails();
                            },
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(8.0),
                                      decoration: myInputBorder(),
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text( "₹${referalCodeModel.data?.accountDetail?.parentReferalAmount.toString() ??""}" ,
                                              style: TextThemeFile.black20Bold(context)),
                                          Text(LocalizationService().getString('rewardCollected', StringConstant.rewardCollected),
                                              style: TextThemeFile.black10PoppinsRegular(context)),
                                        ],
                                      ),
                                    ),
                                    sbw(5),
                                    Expanded(
                                      child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text.rich(
                                            TextSpan(
                                              children: [
                                                TextSpan(
                                                    text: LocalizationService().getString('inviteAccepted', StringConstant.inviteAccepted),
                                                    style: TextThemeFile.activeText10Poppins(context)),
                                                TextSpan(
                                                  text: referalCodeModel.data?.accountDetail?.referedTime.toString() ??"",
                                                  style: TextThemeFile.black12Bold(context),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Text.rich(
                                            TextSpan(
                                              children: [
                                                TextSpan(
                                                    text:LocalizationService().getString('rewardRemaining', StringConstant.rewardRemaining),
                                                    style: TextThemeFile.activeText10Poppins(context)),
                                                TextSpan(
                                                  text: ' ₹${referalCodeModel.data?.accountDetail?.parentRemainingReferal.toString() ??""}',
                                                  style: TextThemeFile.black12Bold(context),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    CircleAvatar(
                                      radius: 20, backgroundColor: arrowBackground,
                                      child: SvgPicture.asset(ImagePathConstant.rightArrow),
                                    )
                                  ],
                                ),
                                if(betaVersion != '')...[
                                  Container(
                                    color: lightRed.withOpacity(.6),
                                    margin: const EdgeInsets.only(top: 10,bottom: 10),
                                    padding: const EdgeInsets.all(16.0),
                                    child: Text("*Note: $betaVersion",style: TextThemeFile.red13MediumPoppins(context),),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            SizedBox(
                                height: 300,
                                child: Image.asset(
                                  ImagePathConstant.bgImage,
                                  width:deviceWidth(context),
                                  fit: BoxFit.cover,
                                )),
                            Column(
                              children: [
                                const Center(child: CircleAvatar(
                                  radius: 40,
                                  backgroundImage: AssetImage(ImagePathConstant.inviteImage)
                                )),
                                sb(10),
                                Text(LocalizationService().getString('collectUpTo', StringConstant.collectUpTo),
                                    style: TextThemeFile.white14Bold(context)),
                                Text( LocalizationService().getString('perFriend', StringConstant.perFriend),
                                    style: TextThemeFile.white14Poppins(context)),
                              ],
                            ),
                          ],
                        ),
                        Expanded(
                          child: Transform.translate(
                            offset: const Offset(0, -20),
                            child: Container(
                              padding: const EdgeInsets.all(16.0),
                              margin: const EdgeInsets.only(bottom: 20),
                              decoration: BoxDecoration(
                                color: inviteBackground,
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(20),
                                  topRight: Radius.circular(20),
                                ),
                              ),
                              child: SingleChildScrollView(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text( LocalizationService().getString('howItWorks', StringConstant.howItWorks),
                                      style: TextThemeFile.black20Bold(context),
                                    ),
                                    sb(10),
                                    divider(),
                                    ListTile(
                                      leading: Image.asset(
                                          ImagePathConstant.invite1),
                                      title: Text(LocalizationService().getString('inviteRegister', StringConstant.inviteRegister),
                                        style: TextThemeFile.black14BoldPoppins(context),
                                      ),
                                      subtitle: Text(  LocalizationService().getString('inviteRegisterDetails', StringConstant.inviteRegisterDetails),
                                          style: TextThemeFile.black12Poppins(context)),
                                    ),
                                    ListTile(
                                      leading: Image.asset(ImagePathConstant.invite2),
                                      title: Text(  LocalizationService().getString('collectReward', StringConstant.collectReward),
                                        style: TextThemeFile.black14BoldPoppins(context),
                                      ),
                                      subtitle: Text(  LocalizationService().getString('collectRewardDetails', StringConstant.collectRewardDetails),
                                          style: TextThemeFile.black12Poppins(context)),
                                    ),
                                    ListTile(
                                      leading: Image.asset(ImagePathConstant.invite3),
                                      title: Text(LocalizationService().getString('trackCollect', StringConstant.trackCollect),
                                        style: TextThemeFile.black14BoldPoppins(context),
                                      ),
                                      subtitle: Text( LocalizationService().getString('trackCollectDetails', StringConstant.trackCollectDetails),
                                          style: TextThemeFile.black12Poppins(context)),
                                    ),
                                    sb(10),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    )
                  :  //invite friends 2nd screen
            Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20.0, vertical: 10),
                          color: inviteBackClick,
                          child: Column(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(12.0),
                                decoration: myInputBorder(),
                                child: Row(
                                  children: [
                                    Text( LocalizationService().getString('totalRewardCollected', StringConstant.totalRewardCollected),
                                        style: TextThemeFile.black16MediumPoppins(context)),
                                    const Spacer(),
                                    Image.asset(ImagePathConstant.goldCoin),
                                    sbw(5),
                                    Text("₹${referalDetailsModel.data?.userData?.parentReferalAmount}",
                                        style: TextThemeFile.black16SemiBold(context)),
                                  ],
                                ),
                              ),
                              sb(10),
                              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(LocalizationService().getString('inviteAccepted', StringConstant.inviteAccepted),
                                      style: TextThemeFile.black10PoppinsRegular(context)),
                                  Text(referalDetailsModel.data?.userData?.referedTime.toString() ??"",
                                      style: TextThemeFile.black12Bold(context))
                                ],
                              ),
                              sb(8),
                              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(LocalizationService().getString('rewardRemaining', StringConstant.rewardRemaining),
                                      style: TextThemeFile.black10PoppinsRegular(context)),
                                  Text("₹${referalDetailsModel.data?.userData?.parentRemainingReferal}",
                                      style: TextThemeFile.black12Bold(context))
                                ],
                              ),
                            ],
                          ),
                        ),
                        isClickOnChallenge != true
                        //invite friends 2 screen
                            ? Expanded(
                                child: referralDataList==null || referralDataList!.isEmpty?Center(child:
                                Text(LocalizationService().getString('noReferal', StringConstant.noReferal),style:
                                TextThemeFile.black16SemiBold(context)))
                                    : SingleChildScrollView(
                                  child: Container(
                                    width: deviceWidth(context),
                                    color: inviteBackground,
                                    padding: const EdgeInsets.all(12.0),
                                    child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(LocalizationService().getString('yourReferrals', StringConstant.yourReferrals),
                                            style: TextThemeFile.black16SemiBold(context)),
                                        sb(10),
                                           ListView.builder(
                                            itemCount:referralDataList?.length,
                                            shrinkWrap: true,
                                            physics: const ScrollPhysics(),
                                            itemBuilder: (context, index) {
                                              dynamic remainingAmount = referralDataList?[index].accountDetails?.remainingReferalAmount ?? 0.0;
                                              dynamic totalAmount = referralDataList?[index].accountDetails?.referedAmount ?? 1.0;
                                              dynamic progressValue = totalAmount > 0 ? (totalAmount - remainingAmount) / totalAmount : 0.0;
                                              return Card(
                                                child: Padding(
                                                  padding: const EdgeInsets.all(8.0),
                                                  child: Column(
                                                    children: [
                                                      ListTile(
                                                        leading: Container(height: 42, width: 42,
                                                          decoration: BoxDecoration(shape: BoxShape.circle,
                                                            border: Border.all(color: myMatchCardBg, width: 2),
                                                          ),
                                                          child: ClipOval(
                                                            child: CachedNetworkImage(
                                                              imageUrl:referralDataList?[index].userDetails?.profilePhoto  ??
                                                                  ImagePathConstant.networkImage2, fit: BoxFit.cover,
                                                            ),
                                                          ),
                                                        ),
                                                        title: Text(
                                                          referralDataList?[index].userDetails?.fullName ??"",
                                                          style: TextThemeFile.black14SemiBoldPoppins(context),
                                                        ),
                                                        trailing: Container(
                                                          decoration: BoxDecoration(
                                                              color: lightRed,
                                                              borderRadius: BorderRadius.circular(4)),
                                                          height: 23, width: 110,
                                                          child: Center(child: Text(
                                                            "₹ ${ referralDataList?[index].credited}",
                                                            textAlign: TextAlign.center,
                                                            style: TextThemeFile.red10(context),
                                                          )),
                                                        ),
                                                        //lightRed
                                                      ),
                                                      Padding(
                                                        padding: const EdgeInsets.all(15.0),
                                                        child: Column(
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          children: [
                                                            LinearProgressIndicator(
                                                              color: lightRed,
                                                              backgroundColor: lightRed,
                                                              valueColor: const AlwaysStoppedAnimation<
                                                                          Color>(mainColor2),
                                                              value: progressValue,
                                                            ),
                                                            sb(10),
                                                            remainingAmount==0?Container():
                                                            Text(
                                                              '₹${referralDataList?[index].accountDetails?.remainingReferalAmount ??"0"} '
                                                                  'remaining of ₹${referralDataList?[index].accountDetails?.remainingReferalAmount ??"0"}',
                                                              style: TextThemeFile.red10(context),
                                                            ),
                                                            sb(10),
                                                            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                              children: [
                                                                GestureDetector(
                                                                  onTap: () {
                                                                   // setState(() {
                                                                      // isClickOnChallenge = true;
                                                                      callNextScreenThen(context,AppRoute.challengeChat,(then){
                                                                        pop(context);
                                                                      }, argument: {
                                                                        'challengeJoinedUser':referralDataList?[index].chat});
                                                                      // referralData= referralDataList?[index] ??referralData;
                                                                   // });
                                                                  },
                                                                  child: Container(
                                                                    height: 40,
                                                                    width: deviceWidth(context) * .38,
                                                                    padding: const EdgeInsets.all(8),
                                                                    decoration: BoxDecoration(
                                                                      color: green,
                                                                      borderRadius: BorderRadius.circular(40),
                                                                    ),
                                                                    child: Row(
                                                                      mainAxisAlignment: MainAxisAlignment.center,
                                                                      children: [
                                                                        SvgPicture.asset(
                                                                          ImagePathConstant.trophyImage,
                                                                          colorFilter: const ColorFilter.mode(white, BlendMode.srcIn),
                                                                        ),
                                                                        sbw(8),
                                                                        Text( LocalizationService().getString('challenge', StringConstant.challenge),
                                                                            style: TextThemeFile.white12BoldPoppins(context)),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                ),
                                                                GestureDetector(
                                                                  onTap: () {
                                                                    isClickOnChallenge = true;
                                                                    setState(() {});
                                                                    referralData= referralDataList?[index] ??referralData;
                                                                  },
                                                                  child: Container(
                                                                    height: 40,
                                                                    width: deviceWidth(context) * .38,
                                                                    padding: const EdgeInsets.all(8),
                                                                    decoration: BoxDecoration(borderRadius:
                                                                            BorderRadius.circular(40),
                                                                        border: Border.all(color: textFieldBorderColor)),
                                                                    child: Row(
                                                                      mainAxisAlignment: MainAxisAlignment.center,
                                                                      children: [
                                                                        // Icon(Icons.celebration_outlined),
                                                                        // sbw(8),
                                                                        Text(  LocalizationService().getString('milestones', StringConstant.milestones.toUpperCase()),
                                                                            style: TextThemeFile.black12Bold(context)),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ],
                                                        ),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                              );
                                            }),
                                        sb(100)
                                      ],
                                    ),
                                  ),
                                ),
                              )
                        //invite friends 3 screen
                            : Expanded(
                                child: SingleChildScrollView(
                                  child: Container(
                                    color: white,
                                    child: Column(
                                      // crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        sb(10),
                                        Text( LocalizationService().getString('acceptedInvites', StringConstant.acceptedInvites),
                                          style: TextThemeFile.black16SemiBold(context),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 60.0),
                                          child: Text.rich(
                                            TextSpan(
                                              children: [
                                                TextSpan(
                                                    text: LocalizationService().getString('tip', StringConstant.tip),
                                                    style: TextThemeFile.black10BoldPoppins(context)),
                                                TextSpan(
                                                  text:LocalizationService().getString('getYourFriend', StringConstant.getYourFriend) ,
                                                  style: TextThemeFile.black10PoppinsRegular(context),
                                                ),
                                              ],
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(15.0),
                                          child: Card(
                                            elevation: 5,
                                            color: white,
                                            child: Column(
                                              children: [
                                                ListTile(
                                                  leading: Container(height: 42, width: 42,
                                                    decoration: BoxDecoration(shape: BoxShape.circle,
                                                      border: Border.all(color: myMatchCardBg, width: 2),
                                                    ),
                                                    child: ClipOval(
                                                      child: CachedNetworkImage(
                                                        imageUrl:referralData.userDetails?.profilePhoto  ??
                                                            ImagePathConstant.networkImage2, fit: BoxFit.cover,
                                                      ),
                                                    ),
                                                  ),
                                                  title: Text(
                                                    referralData.userDetails?.fullName ??"",
                                                    style: TextThemeFile.black14SemiBoldPoppins(context),
                                                  ),
                                                  subtitle: Text(
                                                    'UserName',
                                                    style: TextThemeFile.activeText10Poppins(context),
                                                  ),
                                                  trailing: Column(
                                                    mainAxisSize: MainAxisSize.min,
                                                    children: [
                                                      Text(  LocalizationService().getString('forReferalThis', StringConstant.forReferalThis),
                                                        style: TextThemeFile.activeText10Poppins(context),
                                                      ),
                                                      sb(3),
                                                      Row(mainAxisSize: MainAxisSize.min,
                                                        children: [
                                                          Image.asset(ImagePathConstant.goldCoin),
                                                          sbw(5),
                                                          Text("₹${referralData.parentCredit.toString()}",
                                                            style: TextThemeFile.black14SemiBold(context),
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                sb(10),
                                                Container(
                                                  color: inviteBackground,
                                                  child: Column(
                                                    children: [
                                                      sb(10),
                                                        MilestoneTile(
                                                        isCompleted: true,
                                                        isFirst:true,
                                                        milestone:LocalizationService().getString('milestone1', StringConstant.milestone1),
                                                        reward: LocalizationService().getString('milestone1', StringConstant.milestone1),
                                                      ),
                                                       MilestoneTile(
                                                        isCompleted:referralData.isValid ?? false,
                                                         isFirst:false,
                                                        milestone: LocalizationService().getString('milestone2', StringConstant.milestone2),
                                                        reward: referralData.isValid==true?
                                                        LocalizationService().getString('milestone2Completed', StringConstant.milestone2Completed):
                                                        LocalizationService().getString('entryAmount', StringConstant.entryAmount),
                                                         amount: referralData.parentRemaingAmount.toString()=="0"?referralData.parentCredit.toString():referralData.parentRemaingAmount.toString(),
                                                      ),
                                                      // const MilestoneTile(
                                                      //   isCompleted: false,
                                                      //   milestone:
                                                      //       'Milestone 3',
                                                      //   reward:
                                                      //       'Entry amount left to play rewards',
                                                      // ),
                                                      sb(10),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              )
                      ],
                    ),
              isClickOnChallenge == true
                  ? Container()
                  : Align(
                      alignment: Alignment.bottomCenter,
                      child:Container(
                        color: white,
                        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                        child: state is ReferalError?Text(LocalizationService().getString('detailsForRefer', StringConstant.detailsForRefer),
                          style: TextThemeFile.black14MediumPoppins(context),textAlign: TextAlign.center,): Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: CustomButton(
                                title: LocalizationService().getString('inviteNow', StringConstant.inviteNow),
                                titleWidget: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SvgPicture.asset(
                                      ImagePathConstant.whatsApp,
                                      colorFilter: const ColorFilter.mode(white, BlendMode.srcIn),
                                    ),
                                    sbw(8),
                                    Text(LocalizationService().getString('inviteNow', StringConstant.inviteNow),
                                        style: TextThemeFile.white12BoldPoppins(context)),
                                  ],
                                ),
                                onPress: () async {
                                  shareOnWhatsApp(referCode ??"");
                                },
                                padding: const EdgeInsets.all(8.0),
                                bgColor: green,
                                height: deviceHeight(context) * .055,
                                width: deviceWidth(context) * .4,
                                borderRadius: 68,
                                textStyle: TextThemeFile.white12Poppins(context),
                              ),
                            ),
                            sbw(10),
                            Expanded(
                              child: CustomButton(
                                title: "",
                                titleWidget: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SvgPicture.asset(ImagePathConstant.shareIcon,color: blackBg,),
                                    sbw(5),
                                    Text(LocalizationService().getString('otherOptions', StringConstant.otherOptions), style: TextThemeFile.black12Bold(context)),
                                  ],
                                ),
                                onPress: () {
                                  shareReferralCode(referCode ??"");
                                  // shareUserCode(referCode ??"");
                                },
                                padding: const EdgeInsets.all(3.0),
                                height: deviceHeight(context) * .055,
                                width: deviceWidth(context) * .42,
                                borderRadius: 68,
                                borderWith: 2,
                                borderColor: textFieldBorderColor,
                                textStyle: TextThemeFile.white12BoldPoppins(context),
                                bgColor: white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
            ],
          ),
        ));
  },
),
),
);
  }
   //share code
  void shareReferralCode(String userCode) {
    String message = '''
${LocalizationService().getString('referralTitle', '🎉 Ready to join the fun on Legend11? Here\'s your exclusive deal!')}

${LocalizationService().getString('downloadApp', '🔥 Download the Legend11 app:')}  ${StringConstant.playStoreLink} 
${LocalizationService().getString('referralCode', '✨ Use my referral code:')} $userCode  
${LocalizationService().getString('welcomeBonus', '💰 Get ₹50 as a welcome bonus!')} ${ApiConstant.referShareDeepLink}$userCode

${LocalizationService().getString('startJourney', 'Don\'t wait—start your journey to big wins today! 🏆')}
''';

    Share.share(message, subject: LocalizationService().getString('referralSubject', 'Join Legend11 and Get ₹50!'));
  }
//   void shareReferralCode(String userCode) {
//     String message = '''
// 🎉 Ready to join the fun on Legend11? Here's your exclusive deal!
//
// 🔥 Download the Legend11 app: app link
// ✨ Use my referral code: $userCode
// 💰 Get ₹50 as a welcome bonus!
//
// Don't wait—start your journey to big wins today! 🏆
// ''';
//     Share.share(message, subject: "Join Legend11 and Get ₹50!");
//   }
 // final String message = "Hello! This is a test message from my Flutter app.";
  Future<void> shareOnWhatsApp(String userCode) async {
    String message = '''
${LocalizationService().getString('referralTitle', '🎉 Ready to join the fun on Legend11? Here\'s your exclusive deal!')}

${LocalizationService().getString('downloadApp', '🔥 Download the Legend11 app:')} ${StringConstant.playStoreLink}  
${LocalizationService().getString('referralCode', '✨ Use my referral code:')} $userCode  
${LocalizationService().getString('welcomeBonus', '💰 Get ₹50 as a welcome bonus!')} ${ApiConstant.referShareDeepLink}$userCode

${LocalizationService().getString('startJourney', 'Don\'t wait—start your journey to big wins today! 🏆')}
''';

    final String whatsappUrl = "whatsapp://send?text=$message";
    if (await canLaunchUrl(Uri.parse(whatsappUrl))) {
      await launchUrl(Uri.parse(whatsappUrl));
    } else {
      throw LocalizationService().getString('error', 'Could not launch WhatsApp');
    }
  }
//
//   Future<void> shareOnWhatsApp(String userCode) async {
//     String message = '''
// 🎉 Ready to join the fun on Legend11? Here's your exclusive deal!
//
// 🔥 Download the Legend11 app: app link
// ✨ Use my referral code: $userCode
// 💰 Get ₹50 as a welcome bonus!
//
// Don't wait—start your journey to big wins today! 🏆
// ''';
//     final String whatsappUrl = "whatsapp://send?text=$message";
//     if (await canLaunchUrl(Uri.parse(whatsappUrl))) {
//       await launchUrl(Uri.parse(whatsappUrl));
//     } else {
//       throw 'Could not launch WhatsApp';
//     }
//   }

}
  //milestone level widget
class MilestoneTile extends StatelessWidget {
  final bool isCompleted;
  final bool isFirst;
  final String milestone;
  final String reward;
  final String? amount;

  const MilestoneTile({
    super.key,
    required this.isCompleted,
    required this.isFirst,
    required this.milestone,
    required this.reward,
    this.amount
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: deviceWidth(context),
          margin: const EdgeInsets.only(top: 5.0, left: 50.0, right: 10, bottom: 5),
          padding: const EdgeInsets.all(10.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.0),
            gradient: LinearGradient(
              end: Alignment.centerRight,
              colors: isCompleted ? [greenLight, white] : [lightGradient, white],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(milestone,
                style: TextStyle(
                  fontSize: 12, fontWeight: FontWeight.bold,
                  color: isCompleted ? green : black,
                ),
              ),
              Text(reward, style: TextThemeFile.activeText10Poppins(context)),
              isFirst
                  ? Container()
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        sb(5),
                        divider(),
                        sb(5),
                        Text(isCompleted?LocalizationService().getString('youCollected', StringConstant.youCollected):LocalizationService().getString('youCollect', StringConstant.youCollect),
                            style: TextThemeFile.activeText10Poppins(context)),
                        sb(5),
                        IntrinsicHeight(
                          child: Row(
                            children: [
                              Image.asset(ImagePathConstant.goldCoin),
                              sbw(8),
                              Text("₹$amount", style: TextThemeFile.black16SemiBold(context),),
                              const VerticalDivider(),
                              Text(LocalizationService().getString('rewardPoint', StringConstant.rewardPoint),
                                  style: TextThemeFile.activeText10Poppins(context)),
                            ],
                          ),
                        )
                      ],
                    )
            ],
          ),
        ),
        Positioned(
          left: 12, top: 0, bottom: 0,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(width: 3, color: isCompleted ? green : mainColor,),
              Container(
                width: 12, height: 12,
                decoration: BoxDecoration(
                  color: isCompleted ? green : white,
                  shape: BoxShape.circle,
                  border: Border.all(color: isCompleted ? green : mainColor, width: 2,),
                ),
              ),
              Expanded(
                child: Container(
                  width: 3, color: isCompleted ? green : arrowBackground,),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

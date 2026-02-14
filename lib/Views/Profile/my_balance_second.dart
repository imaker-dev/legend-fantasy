
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_list_tile.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/verify_detail_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/bloc_files/verify_details/verify_details_cubit.dart';
import 'package:fantasy_app/main.dart';

class MyBalanceSecond extends StatefulWidget {
  final bool isAllVerify;
  const MyBalanceSecond({super.key, required this.isAllVerify});

  @override
  State<MyBalanceSecond> createState() => _MyBalanceSecondState();
}

class _MyBalanceSecondState extends State<MyBalanceSecond> {
  VerifyDetailModel? verifyDetailModel;

  String maskBankACNumber(String bankACNumber) {
    int length = bankACNumber.length;
    // Mask all but the last 4 digits
    if(length > 4){
      return '*' * (length - 4) + bankACNumber.substring(length - 4);
    }else{
      return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => VerifyDetailsCubit(),
      child: BlocListener<VerifyDetailsCubit, VerifyDetailsState>(
        listener: (context, state) {
          if (state is VerifyApiCallingState) {
            //getVerifyStatus api calling
            context.read<VerifyDetailsCubit>().getVerifyStatus();
          }
          if (state is VerifySucessState) {
            //verify data get from api
            verifyDetailModel = state.verifyDetailModel;
          }
          if(state is VerifyDigitalLockerSucessAadhaarState){
            if(state.verifyDetailModel.data?.first.panVerifyStatus??false){
              showTopSnackBar(context, 'Your Pan Verify Successfully.', sucessToast);
              context
                  .read<VerifyDetailsCubit>()
                  .getVerifyStatus();
            }else{
              showTopSnackBar(context, 'Your Pan Card Verification is still pending.Please Allow it via digilocker', errorToast);
            }
          }
          if(state is VerifyDigitalLockerSucessState){
            pop(context);
            callNextScreenThen(context, AppRoute.digitalLockerWebView, ((then){
              if(then != null){
                if(then['code'] != ""){
                  context.read<VerifyDetailsCubit>().getDigitalLockerVerify(then['code']);
                }else if(then['error'] != ""){
                  showTopSnackBar(context, StringConstant.someThingWentWrongError, errorToast);
                }
              }
            }),argument: {'webUri':state.commonModel.id,'type':2});
            //showTopSnackBar(context, 'sucess get', sucessToast);
          }
          if(state is VerifyErrorState){
            //throws error message
            showTopSnackBar(context, state.error, errorToast);
          }
          if(state is VerificationOptionState){
            if(!(state.verificationOption.data?.kycOptions?.digiLocker??false) && !(state.verificationOption.data?.kycOptions?.cashFree??false) && !(state.verificationOption.data?.kycOptions?.manual??false) ){
              showTopSnackBar(context, StringConstant.verificationServicesDown, errorToast);
            }else{
              showModalBottomSheet(isDismissible:true,backgroundColor: transparent,context: context, builder: (builder){
                return Container(
                  padding: const EdgeInsets.all(16),
                  decoration: const BoxDecoration(
                      color: white,borderRadius: BorderRadius.only(topLeft: Radius.circular(8),topRight: Radius.circular(8))
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Verify KYC to Continue',style: TextThemeFile.black16SemiBoldPoppins(context),),
                      sb(15),
                      if((state.verificationOption.data?.kycOptions?.cashFree??false) || (state.verificationOption.data?.kycOptions?.manual??false))...[
                        InkWell(
                          onTap: (){
                            pop(context);
                            callNextScreenThen(context, AppRoute.verifyPanCard, (then){
                              context
                                  .read<VerifyDetailsCubit>()
                                  .getVerifyStatus();
                            },argument: {"isVerify":false});
                          },
                          child: Container(
                            padding: const EdgeInsets.fromLTRB(10, 12, 10, 12),
                            decoration: BoxDecoration(
                                color: white,
                                border: Border.all(color: arrowBackground,width: 1),
                                borderRadius: BorderRadius.circular(8),
                                boxShadow: const [
                                  BoxShadow(
                                      color: borderColor,
                                      offset:
                                      Offset(
                                          0, 4),
                                      blurRadius: 5,
                                      spreadRadius:
                                      2)
                                ]
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Verify Manually',style: TextThemeFile
                                    .black16MediumPoppins(
                                    context) ,),
                                const Icon(Icons.arrow_forward_ios,color: black,)
                              ],
                            ),
                          ),
                        ),
                        sb(13),
                      ],
                      if(state.verificationOption.data?.kycOptions?.digiLocker??false)...[
                        InkWell(
                          onTap: (){
                            context.read<VerifyDetailsCubit>().getDigitalLockerWebView();
                          },
                          child: Container(
                            padding: const EdgeInsets.fromLTRB(10, 12, 10, 12),
                            decoration: BoxDecoration(
                                color: white,
                                border: Border.all(color: arrowBackground,width: 1),
                                borderRadius: BorderRadius.circular(8), boxShadow: const [
                              BoxShadow(
                                  color: borderColor,
                                  offset:
                                  Offset(
                                      0, 4),
                                  blurRadius: 5,
                                  spreadRadius:
                                  2)
                            ]
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Verify With DigiLocker',style: TextThemeFile
                                    .black16MediumPoppins(
                                    context) ,),
                                const Icon(Icons.arrow_forward_ios,color: black,)
                              ],
                            ),
                          ),
                        ),
                        sb(13),
                      ]
                    ],
                  ),
                );
              });
            }
          }
        },
        child: BlocBuilder<VerifyDetailsCubit, VerifyDetailsState>(
          builder: (context, state) {
            if (state is VerifyDetailsInitial) {
              DeveloperModeChecker.checkAndShowDialog(context);
              DeveloperModeChecker.closeDialog(context);
              //get VerifyApiCallingState state
              context.read<VerifyDetailsCubit>().callApi();
            }
            return Scaffold(backgroundColor: bodyBg,
                appBar: PreferredSize(
                  preferredSize: const Size.fromHeight(60),
                  child: GradientAppBar(
                    title:widget.isAllVerify ? LocalizationService().getString('verifyAccountDetails',StringConstant.verifyAccountDetails.toUpperCase()) :LocalizationService().getString('myBalance',StringConstant.myBalance.toUpperCase()),
                  ),
                ),
                body: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: (state is VerifyLoadingState)
                      ? showProgressBar()
                      : widget.isAllVerify
                      ? Column(crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                      padding: const EdgeInsets.only(left: 16,right: 16,top: 12,bottom: 12),
                      decoration: BoxDecoration(color: white,
                        borderRadius: const BorderRadius.only(topLeft: Radius.circular(10),topRight: Radius.circular(10)),
                        border: Border.all(color: arrowBackground,width: 1)
                      ),
                      child: Row(
                        children: [
                          SizedBox(height: 30,width: 30,
                            child: SvgPicture.asset(
                             ImagePathConstant.mobile,
                              colorFilter: const ColorFilter.mode(black, BlendMode.srcIn),
                            ),
                          ),
                          sbw(15),
                          Column(crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(LocalizationService().getString('mobileNumber',StringConstant.mobileNumber),
                                      style:  TextThemeFile.black14SemiBoldPoppins(context)
                                  ),
                                  sbw(6),
                                  Container(
                                    decoration: BoxDecoration(
                                        color:verifiedBackColor,
                                        borderRadius: BorderRadius.circular(4)),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 6.0, vertical: 2),
                                      child: Text(StringConstant.verified.toUpperCase(),
                                        style: TextThemeFile.green10Poppins(context),
                                      ),
                                    ),
                                  )
                                ],
                              ),
                              Text(verifyDetailModel?.data?.first.mobileNumber??'',
                                  softWrap: true, overflow: TextOverflow.visible,
                                  style: TextThemeFile.activeText11Poppins(context)
                              ),
                            ],
                          )
                        ],
                      ),),
                      Container(
                        padding: const EdgeInsets.only(left: 16,right: 16,top: 12,bottom: 12),
                        decoration: BoxDecoration(color: white,
                            border: Border(left: BorderSide(color: arrowBackground,width: 1),right: BorderSide(color: arrowBackground,width: 1),bottom: BorderSide(color: arrowBackground,width: 1))
                        ),
                        child: Row(
                          children: [
                            SizedBox(
                              height: 30,width: 30,
                              child: SvgPicture.asset(
                                ImagePathConstant.email,
                                colorFilter: const ColorFilter.mode(black, BlendMode.srcIn),
                              ),
                            ),
                            sbw(15),
                            Column(crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(LocalizationService().getString('emailAddress',StringConstant.emailAddress),
                                        style:  TextThemeFile.black14SemiBoldPoppins(context)
                                    ),
                                    sbw(6),
                                    Container(
                                      decoration: BoxDecoration(
                                          color:verifiedBackColor,
                                          borderRadius: BorderRadius.circular(4)),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 6.0, vertical: 2),
                                        child: Text(StringConstant.verified.toUpperCase(),
                                          style: TextThemeFile.green10Poppins(context),
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                                Text(
                                    verifyDetailModel?.data?.first.email??'',
                                    softWrap: true,
                                    overflow: TextOverflow.visible,
                                    style: TextThemeFile.activeText11Poppins(context)
                                ),
                              ],
                            )
                          ],
                        ),),
                      InkWell(
                        overlayColor: WidgetStateColor.transparent,
                        onTap: (){
                          callNextScreen(context, AppRoute.verifyPanCard,argument: {"isVerify":true});
                        },
                        child: Container(
                          padding: const EdgeInsets.only(left: 16,right: 16,top: 12,bottom: 12),
                          decoration: BoxDecoration(
                              color: white,
                              borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(10),bottomRight: Radius.circular(10)),
                              border: Border(left: BorderSide(color: arrowBackground,width: 1),right: BorderSide(color: arrowBackground,width: 1),bottom: BorderSide(color: arrowBackground,width: 1))
                          ),
                          child: Row(
                            children: [
                              SizedBox(
                                height: 30,width: 30,
                                child: SvgPicture.asset(
                                  ImagePathConstant.pan,
                                  colorFilter: const ColorFilter.mode(black, BlendMode.srcIn),
                                ),
                              ),
                              sbw(15),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Text(LocalizationService().getString('panCard',StringConstant.panCard),
                                            style:  TextThemeFile.black14SemiBoldPoppins(context)
                                        ),
                                        sbw(6),
                                        Container(
                                          decoration: BoxDecoration(
                                              color:verifiedBackColor,
                                              borderRadius: BorderRadius.circular(4)),
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 6.0, vertical: 2),
                                            child: Text(StringConstant.verified.toUpperCase(),
                                              style: TextThemeFile.green10Poppins(context),
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                    if((verifyDetailModel?.data?.first.panNumber?.isNotEmpty??false))Text(
                                        '${verifyDetailModel?.data?.first.panNumber?.substring(0,2)}*******${verifyDetailModel?.data?.first.panNumber?.substring(9)}',
                                        softWrap: true,
                                        overflow: TextOverflow.visible,
                                        style: TextThemeFile.activeText11Poppins(context)
                                    ),
                                  ],
                                ),
                              ),
                              SvgPicture.asset(ImagePathConstant.rightArrow,)
                            ],
                          ),),
                      ),
                      sb(30),
                      InkWell(
                        onTap: (){
                         callNextScreen(context, AppRoute.verifyBankDetailsPage,argument: {"isVerify":true});
                        },
                        overlayColor: WidgetStateColor.transparent,
                        child: Container(
                          padding: const EdgeInsets.only(left: 16,right: 16,top: 12,bottom: 12),
                          decoration: BoxDecoration(
                              color: white,
                              borderRadius:   BorderRadius.circular(10),
                              border: Border(left: BorderSide(color: arrowBackground,width: 1),right: BorderSide(color: arrowBackground,width: 1),bottom: BorderSide(color: arrowBackground,width: 1))
                          ),
                          child: Row(
                            children: [
                              SizedBox(
                                height: 30,width: 30,
                                child: SvgPicture.asset(
                                  ImagePathConstant.bank,
                                  colorFilter: const ColorFilter.mode(black, BlendMode.srcIn),
                                ),
                              ),
                              sbw(15),
                              Expanded(
                                child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Text(LocalizationService().getString('bankAccount',StringConstant.bankAccount),
                                            style:  TextThemeFile.black14SemiBoldPoppins(context)
                                        ),
                                        sbw(6),
                                        Container(
                                          decoration: BoxDecoration(
                                              color:verifiedBackColor,
                                              borderRadius: BorderRadius.circular(4)),
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 6.0, vertical: 2),
                                            child: Text(StringConstant.verified.toUpperCase(),
                                              style: TextThemeFile.green10Poppins(context),
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                    Text(maskBankACNumber(verifyDetailModel?.data!.first.bankACNumber.toString()??''),
                                        softWrap: true,
                                        overflow: TextOverflow.visible,
                                        style: TextThemeFile.activeText11Poppins(context)
                                    ),
                                  ],
                                ),
                              ),
                              SvgPicture.asset(ImagePathConstant.rightArrow,)
                            ],
                          ),),
                      ),

                      if(betaVersion != '')...[
                        Container(
                          color: lightRed.withOpacity(.6),
                          margin: const EdgeInsets.only(top: 20),
                          padding: const EdgeInsets.all(16.0),
                          child: Text("*Note: $betaVersion",style: TextThemeFile.red13MediumPoppins(context),),
                        ),
                      ],
                      const Spacer(),
                      CustomListTile(
                        onTap: (){
                          callNextScreen(context, AppRoute.webView,argument: {"screenName":'23'});
                        },
                        leadingIconPath: ImagePathConstant.question,
                        height: deviceHeight(context) * 0.07,
                        radius: BorderRadius.circular(12),
                        title:LocalizationService().getString('howToVerifyKyc',StringConstant.howToVerifyKyc),
                        trailingIconPath: ImagePathConstant.rightArrow,
                      ),
                    ],
                  )
                      : Stack(
                        children: [
                          Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(LocalizationService().getString('getVerified',StringConstant.getVerified),
                                    style: TextThemeFile.black16SemiBold(context)),
                                Text( LocalizationService().getString('withdrawWinningBankAccount',StringConstant.withdrawWinningBankAccount),
                                    style: TextThemeFile.activeText10Poppins(context)),
                                sb(20),
                                CustomListTile(
                                  height: deviceHeight(context) * 0.09,
                                  leadingIconPath: ImagePathConstant.mobile,
                                  title: StringConstant.mobileNumber,
                                  widget: Container(
                                    decoration: BoxDecoration(
                                        color: verifyDetailModel
                                                    ?.data?[0].mobileNumberVerify ??
                                                false
                                            ? verifiedBackColor
                                            : lightRed,
                                        borderRadius: BorderRadius.circular(4)),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 6.0, vertical: 2),
                                      child: Text(verifyDetailModel
                                                    ?.data?[0].mobileNumberVerify ??
                                                false ? StringConstant.verified.toUpperCase() : StringConstant.verify.toUpperCase(),
                                        style: verifyDetailModel?.data?[0].mobileNumberVerify ?? false
                                            ? TextThemeFile.green10Poppins(context)
                                            : TextThemeFile.red10(context),
                                      ),
                                    ),
                                  ),
                                ),
                                divider(),
                                CustomListTile(
                                  height: deviceHeight(context) * 0.09,
                                  leadingIconPath: ImagePathConstant.email,
                                  title:LocalizationService().getString('emailAddress',StringConstant.emailAddress),
                                  widget: Container(
                                    decoration: BoxDecoration(
                                        color: verifyDetailModel
                                            ?.data?[0].emailVerify ??
                                            false ? verifiedBackColor
                                            : verifyDetailModel?.data?[0]
                                            .mobileNumberVerify ??
                                            false ? notVerifyActiveRed : lightRed,
                                        borderRadius: BorderRadius.circular(4)),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 6.0, vertical: 2),
                                      child: Text(
                                        verifyDetailModel?.data?[0].emailVerify ??
                                            false
                                            ? StringConstant.verified.toUpperCase()
                                            : StringConstant.verify.toUpperCase(),
                                        style: verifyDetailModel
                                            ?.data?[0].emailVerify ??
                                            false
                                            ? TextThemeFile.green10Poppins(context)
                                            : verifyDetailModel?.data?[0]
                                            .mobileNumberVerify ??
                                            false
                                            ? TextThemeFile
                                            .white10PoppinsRegular(context)
                                            : TextThemeFile.red10(context),
                                      ),
                                    ),
                                  ),
                                  onTap: (){
                                    if(verifyDetailModel?.data?[0].emailVerify ??
                                        false){}else{
                                      callNextScreenThen(context, AppRoute.addNumber, (then){
                                        context
                                            .read<VerifyDetailsCubit>()
                                            .getVerifyStatus();
                                      },argument: {'verifyType':'2'});
                                    }
                                  },
                                ),
                                divider(),
                                CustomListTile(
                                  onTap: () {
                                    if (verifyDetailModel?.data?[0].emailVerify ??
                                        false) {
                                      if (verifyDetailModel?.data?[0].panStatus?.toLowerCase() ==
                                          StringConstant.rejected.toLowerCase() ||
                                          verifyDetailModel?.data?[0].panStatus?.toLowerCase() ==
                                              StringConstant.pending.toLowerCase() ||
                                          verifyDetailModel?.data?[0].panStatus ==
                                              null || verifyDetailModel?.data?[0].panStatus == '') {
                                        context.read<VerifyDetailsCubit>().getVerificationOption();

                                          }else if(verifyDetailModel?.data?[0].panStatus?.toLowerCase() == StringConstant.verified.toLowerCase()){
                                        callNextScreen(context, AppRoute.verifyPanCard,argument: {"isVerify":true});
                                      }
                                    }else{
                                      showTopSnackBar(context, "Please verify email first", errorToast);
                                    }
                                  },
                                  height: MediaQuery.of(context).size.height * 0.09,
                                  leadingIconPath: ImagePathConstant.pan,
                                  title:LocalizationService().getString('panCard',StringConstant.panCard),
                                  widget: Container(
                                    decoration: BoxDecoration(
                                        color: verifyDetailModel?.data?[0].panStatus?.toLowerCase() ==
                                            StringConstant.verified.toLowerCase() ? verifiedBackColor
                                            : verifyDetailModel?.data?[0].emailVerify ??
                                            false ? notVerifyActiveRed : lightRed,
                                        borderRadius: BorderRadius.circular(4)),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 6.0, vertical: 2),
                                      child: Text(
                                        verifyDetailModel?.data?[0].panStatus?.toLowerCase() ==
                                            StringConstant.verified.toLowerCase() ? StringConstant.verified.toUpperCase()
                                            : verifyDetailModel
                                            ?.data?[0].panStatus?.toLowerCase() ==
                                            StringConstant.inReview.toLowerCase() ? StringConstant.inReview.replaceAll('Review', ' Review').toUpperCase() : verifyDetailModel
                                            ?.data?[0].panStatus?.toLowerCase() ==
                                            StringConstant.rejected.toLowerCase() ? StringConstant.rejected.toUpperCase() : StringConstant.verify.toUpperCase(),
                                        style: verifyDetailModel
                                            ?.data?[0].panStatus?.toLowerCase() == StringConstant.verified.toLowerCase()
                                            ? TextThemeFile.green10Poppins(context)
                                            : verifyDetailModel
                                            ?.data?[0].emailVerify ?? false
                                            ? TextThemeFile.white10PoppinsRegular(context)
                                            : TextThemeFile.red10(context),
                                      ),
                                    ),
                                  ),
                                ),
                                sb(30),
                                CustomListTile(
                                  onTap: () {
                                    if (verifyDetailModel?.data?[0].panStatus?.toLowerCase() ==
                                        StringConstant.verified.toLowerCase()) {
                                      if ((verifyDetailModel
                                          ?.data?[0].bankAccountStatus?.toLowerCase() ==
                                          StringConstant.rejected.toLowerCase() ||
                                          verifyDetailModel?.data?[0].bankAccountStatus?.toLowerCase() ==
                                              StringConstant.pending.toLowerCase() || verifyDetailModel
                                              ?.data?[0].bankAccountStatus ==
                                              null || verifyDetailModel
                                          ?.data?[0].bankAccountStatus ==
                                          '')) {
                                        callNextScreenThen(
                                            context, AppRoute.verifyBankDetailsPage,
                                                (then) {
                                              context.read<VerifyDetailsCubit>()
                                                  .getVerifyStatus();
                                            },argument: {"isVerify": false});
                                      }
                                    }  else{
                                      showTopSnackBar(context, "Please verify pan first", errorToast);
                                    }
                                  },
                                  leadingIconPath: ImagePathConstant.bank,
                                  height: MediaQuery.of(context).size.height * 0.1,
                                  radius: BorderRadius.circular(12),
                                  title:LocalizationService().getString('bankAccount',StringConstant.bankAccount),
                                  subTitle:LocalizationService().getString('enterBankDetails',StringConstant.enterBankDetails),
                                  widget: Container(
                                    decoration: BoxDecoration(
                                        color: verifyDetailModel
                                            ?.data?[0].bankAccountStatus?.toLowerCase() == StringConstant.verified.toLowerCase()
                                            ? verifiedBackColor : verifyDetailModel
                                            ?.data?[0].panStatus?.toLowerCase() ==
                                            StringConstant.verified.toLowerCase() ? notVerifyActiveRed : lightRed,
                                        borderRadius: BorderRadius.circular(4)),
                                    child: Padding(padding: const EdgeInsets.symmetric(
                                            horizontal: 6.0, vertical: 2),
                                        child: Text(
                                          verifyDetailModel?.data?[0].bankAccountStatus?.toLowerCase() ==
                                              StringConstant.verified.toLowerCase() ? StringConstant.verified.toUpperCase()
                                              : verifyDetailModel?.data?[0]
                                              .bankAccountStatus?.toLowerCase() ==
                                              StringConstant.inReview.toLowerCase() ? StringConstant.inReview.replaceAll('Review', ' Review').toUpperCase()
                                              : verifyDetailModel?.data?[0]
                                              .bankAccountStatus?.toLowerCase() == StringConstant.rejected.toLowerCase()
                                              ? StringConstant.rejected.toUpperCase() : StringConstant.verify.toUpperCase(),
                                          style: verifyDetailModel?.data?[0]
                                              .bankAccountStatus?.toLowerCase() == StringConstant.verified.toLowerCase()
                                              ? TextThemeFile.green10Poppins(context)
                                              : verifyDetailModel
                                              ?.data?[0].panStatus?.toLowerCase() == StringConstant.verified.toLowerCase()
                                              ? TextThemeFile.white10PoppinsRegular(context)
                                              : TextThemeFile.red10(context),
                                        )),
                                  ),
                                ),
                                if(betaVersion != '')...[
                                  Container(
                                    color: lightRed.withOpacity(.6),
                                    margin: const EdgeInsets.only(top: 20),
                                    padding: const EdgeInsets.all(16.0),
                                    child: Text("*Note: $betaVersion",style: TextThemeFile.red13MediumPoppins(context),),
                                  ),
                                ],
                                const Spacer(),
                                CustomListTile(
                                  onTap: (){
                                    callNextScreen(context, AppRoute.webView,argument: {"screenName":'23'});
                                  },
                                  leadingIconPath: ImagePathConstant.question,
                                  height: deviceHeight(context) * 0.07,
                                  radius: BorderRadius.circular(12),
                                  title: LocalizationService().getString('howToVerifyKyc',StringConstant.howToVerifyKyc),
                                  trailingIconPath: ImagePathConstant.rightArrow,
                                ),
                              ],
                            ),
                          if(state is VerifyProcessingState)showProgressBar()
                        ],
                      ),
                ));
          },
        ),
      ),
    );
  }
  
  
}

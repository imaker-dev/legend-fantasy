import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
// import 'package:easy_pdf_viewer/easy_pdf_viewer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
// import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:image_picker/image_picker.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/camera_scanner_custom.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/user_details_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Utils/app_utils.dart';
import 'package:fantasy_app/all_repo/drawer_repo.dart';
import 'package:fantasy_app/bloc_files/drawer_cubit/drawer_cubit.dart';

//ignore:must_be_immutable
class ProfilePendingView extends StatefulWidget {
  ProfilePendingView({super.key});

  @override
  State<ProfilePendingView> createState() => _ProfilePendingViewState();
}

class _ProfilePendingViewState extends State<ProfilePendingView> {
  final drawerRepo = DrawerRepo();

  UserDetailsModel? userDetails;

  bool isAadharManualExpand = false;

  bool isPanManualExpand = false;

  bool isFrontImageSelected = false;

  bool isBackImageSelected = false;

  File? frontImageFile;

  File? backImageFile;

  bool isButtonActive = false;

  bool isExpanded = false;

  bool isImage(String url) {
    return url.toLowerCase().endsWith('.jpg') ||
        url.toLowerCase().endsWith('.jpeg') ||
        url.toLowerCase().endsWith('.png') ||
        url.toLowerCase().endsWith('.gif');
  }

  // PDFDocument? document;

  isPdf(String url) {
    return url.toLowerCase().endsWith('.pdf');
  }

  bool isLoading = false;
  Future<void> loadDocument(String url) async {
    try {
      // final pdf = await PDFDocument.fromURL(url);
      setState(() {
        // document = pdf;
        //isLoading = false;
      });
    } catch (e) {}
  }
  // String? frontImageError;
  // String? backImageError;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DrawerCubit(drawerRepo),
      child: BlocListener<DrawerCubit, DrawerState>(
        listener: (context, state) {
          if (state is DrawerAPI) {
            //get user data api calling
            context.read<DrawerCubit>().fetchUser();
          }
          if (state is DrawerError) {
            showTopSnackBar(context, state.error, errorToast);
          }
          if (state is DrawerLoaded) {
            // api response data  set
            userDetails = state.data;
            frontImageFile = null;
            backImageFile = null;
            isFrontImageSelected = false;
            isBackImageSelected = false;
            isAadharManualExpand = false;
            isPanManualExpand = false;
            if (isPdf(userDetails?.data?.accountDetails?.panImage ?? "")) {
              loadDocument(userDetails?.data?.accountDetails?.panImage ?? "");
            }
            //showTopSnackBar(context, state.data.message, sucessToast);
          }
          if (state is SupportQueryState) {
            if (state.selectedIndex == 1) {
              isAadharManualExpand = !isAadharManualExpand;
            } else if (state.selectedIndex == 2) {
              isPanManualExpand = !isPanManualExpand;
            }
          }

          if (state is KycDocumentImageSelectState) {
            if (state.type == 1) {
              frontImageFile = state.file;
              isFrontImageSelected = true;
            } else if (state.type == 2) {
              backImageFile = state.file;
              isBackImageSelected = true;
            }
            if ((state.docType == 1 &&
                    isFrontImageSelected &&
                    isBackImageSelected) ||
                (state.docType == 2 && isFrontImageSelected)) {
              isButtonActive = true;
            }
          }
          if (state is ExpandedState) {
            isExpanded = state.isExpanded;
          }
        },
        child: BlocBuilder<DrawerCubit, DrawerState>(
          builder: (context, state) {
            if (state is DrawerInitial) {
              DeveloperModeChecker.checkAndShowDialog(context);
              DeveloperModeChecker.closeDialog(context);
              //get drawerApi state
              context.read<DrawerCubit>().api();
            }
            if (state is DrawerLoaded) {
              // api response data  set
              userDetails = state.data;
              frontImageFile = null;
              backImageFile = null;
              isFrontImageSelected = false;
              isBackImageSelected = false;
              isAadharManualExpand = false;
              isPanManualExpand = false;

              //showTopSnackBar(context, state.data.message, sucessToast);
            }
            return Scaffold(
              backgroundColor: bodyBg,
              appBar: PreferredSize(
                preferredSize: const Size.fromHeight(55),
                child: GradientAppBar(
                  title: 'KYC Process',
                  actions: [
                    InkWell(
                      onTap: () {
                        callNextScreen(context, AppRoute.webView,
                            argument: {"screenName": '23'});
                      },
                      child: SvgPicture.asset(
                        ImagePathConstant.question,
                        colorFilter:
                            const ColorFilter.mode(white, BlendMode.srcIn),
                      ),
                    ),
                    sbw(16)
                  ],
                ),
              ),
              body: Stack(
                children: [
                  Column(
                    children: [
                      Expanded(
                          child: (state is DrawerLoading)
                              ? showProgressBar()
                              : SingleChildScrollView(
                                  padding: const EdgeInsets.all(15),
                                  child: Column(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(12),
                                        decoration: BoxDecoration(
                                            color: white,
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            border: Border.all(
                                                color: backupOrderGradient,
                                                width: 0.7)),
                                        child: Row(
                                          children: [
                                            const Icon(
                                              Icons.call,
                                              color: black,
                                            ),
                                            sbw(12),
                                            Expanded(
                                                child: Text(
                                              'Phone Verify',
                                              style: TextThemeFile
                                                  .black16MediumPoppins(
                                                      context),
                                            )),
                                            Text(
                                              userDetails?.data?.accountDetails
                                                          ?.mobileNumberVerify ==
                                                      true
                                                  ? "Verified"
                                                  : "Pending",
                                              style: userDetails
                                                          ?.data
                                                          ?.accountDetails
                                                          ?.mobileNumberVerify ==
                                                      true
                                                  ? TextThemeFile.green10(
                                                      context)
                                                  : TextThemeFile.red10(
                                                      context),
                                            ),
                                            sbw(2),
                                            Icon(
                                              (userDetails?.percentage?.details
                                                          ?.mobileNumber ??
                                                      false)
                                                  ? Icons.verified_sharp
                                                  : Icons.warning_amber,
                                              color: (userDetails
                                                          ?.percentage
                                                          ?.details
                                                          ?.mobileNumber ??
                                                      false)
                                                  ? green
                                                  : mainColor2,
                                            )
                                          ],
                                        ),
                                      ), //phone
                                      sb(12),
                                      InkWell(
                                        onTap: () {
                                          // if (!(userDetails?.percentage?.details
                                          //         ?.aadhar ??
                                          //     false)) {
                                          callNextScreenThen(
                                              context, AppRoute.verifyDetails,
                                              (then) {
                                            context.read<DrawerCubit>().api();
                                          });
                                          // }
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.all(12),
                                          decoration: BoxDecoration(
                                              color: white,
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              border: Border.all(
                                                  color: backupOrderGradient,
                                                  width: 0.7)),
                                          child: Row(
                                            children: [
                                              const Icon(
                                                Icons.file_copy_outlined,
                                                color: black,
                                              ),
                                              sbw(12),
                                              Expanded(
                                                  child: Text(
                                                'Aadhar Verify',
                                                style: TextThemeFile
                                                    .black16MediumPoppins(
                                                        context),
                                              )),
                                              Text(
                                                userDetails
                                                        ?.data
                                                        ?.accountDetails
                                                        ?.aadharStatus ??
                                                    "",
                                                style: userDetails
                                                            ?.data
                                                            ?.accountDetails
                                                            ?.aadharStatus ==
                                                        "Verified"
                                                    ? TextThemeFile.green10(
                                                        context)
                                                    : TextThemeFile.red10(
                                                        context),
                                              ),
                                              sbw(2),
                                              Icon(
                                                userDetails
                                                    ?.data
                                                    ?.accountDetails
                                                    ?.aadharStatus ==
                                                    "Verified"
                                                    ? Icons.verified_sharp
                                                    : Icons.warning_amber,
                                                color:userDetails?.data?.accountDetails?.aadharStatus == "Verified"
                                                    ? green
                                                    : mainColor2,
                                              )
                                            ],
                                          ),
                                        ),
                                      ), //Aadhar
                                      sb(12),
                                      InkWell(
                                        onTap: () {
                                          context
                                              .read<DrawerCubit>()
                                              .isQuerySelected(1);
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.all(12),
                                          decoration: BoxDecoration(
                                              color: white,
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              border: Border.all(
                                                  color: backupOrderGradient,
                                                  width: 0.7)),
                                          child: Column(
                                            children: [
                                              Row(
                                                children: [
                                                  const Icon(
                                                    Icons.file_copy_outlined,
                                                    color: black,
                                                  ),
                                                  sbw(12),
                                                  Expanded(
                                                      child: Text(
                                                    'Aadhar Manually Upload',
                                                    style: TextThemeFile
                                                        .black16MediumPoppins(
                                                            context),
                                                  )),
                                                  Text(
                                                    (userDetails?.data?.accountDetails?.aadharManualStatus ?? "").isNotEmpty
                                                        ? userDetails!.data!.accountDetails!.aadharManualStatus!
                                                        : (userDetails?.data?.accountDetails?.cashFreeStatus?.aadharStatus == true &&
                                                        userDetails?.data?.accountDetails?.aadharStatus == "Verified"
                                                        ? "Verified"
                                                        : "Pending"),
                                                    style: (userDetails?.data?.accountDetails?.aadharManualStatus ?? "").isNotEmpty
                                                        ? (userDetails?.data?.accountDetails?.aadharManualStatus == "Verified"
                                                        ? TextThemeFile.green10(context)
                                                        : TextThemeFile.red10(context))
                                                        : ((userDetails?.data?.accountDetails?.cashFreeStatus?.aadharStatus == true &&
                                                        userDetails?.data?.accountDetails?.aadharStatus == "Verified")
                                                        ? TextThemeFile.green10(context)
                                                        : TextThemeFile.red10(context)),
                                                  ),
                                                  sbw(5),
                                                  Icon(
                                                    (userDetails?.data?.accountDetails?.aadharManualStatus ?? "").isNotEmpty
                                                        ? (userDetails?.data?.accountDetails?.aadharManualStatus == "Verified"
                                                        ? Icons.verified_sharp
                                                        : userDetails?.data?.accountDetails?.aadharManualStatus == "InReview"
                                                        ? Icons.receipt_long_sharp
                                                        : Icons.warning_amber)
                                                        : ((userDetails?.data?.accountDetails?.cashFreeStatus?.aadharStatus == true &&
                                                        userDetails?.data?.accountDetails?.aadharStatus == "Verified")
                                                        ? Icons.verified_sharp
                                                        : Icons.warning_amber),
                                                    color: (userDetails?.data?.accountDetails?.aadharManualStatus ?? "").isNotEmpty
                                                        ? (userDetails?.data?.accountDetails?.aadharManualStatus == "Verified"
                                                        ? green
                                                        : userDetails?.data?.accountDetails?.aadharManualStatus == "InReview"
                                                        ? lightRedBorder
                                                        : mainColor2)
                                                        : ((userDetails?.data?.accountDetails?.cashFreeStatus?.aadharStatus == true &&
                                                        userDetails?.data?.accountDetails?.aadharStatus == "Verified")
                                                        ? green
                                                        : mainColor2),
                                                  ),
                                                  // Icon(
                                                  //   userDetails?.data?.accountDetails?.aadharManualStatus== 'Verified'  ||userDetails?.data?.accountDetails?.cashFreeStatus?.aadharStatus==true
                                                  //       ? Icons.verified_sharp
                                                  //       :   userDetails?.data?.accountDetails?.aadharManualStatus== 'InReview'
                                                  //           ? Icons.receipt_long_sharp
                                                  //           : Icons.warning_amber,
                                                  //   color:  userDetails?.data?.accountDetails?.aadharManualStatus== 'Verified' ||userDetails?.data?.accountDetails?.cashFreeStatus?.aadharStatus==true
                                                  //       ? green
                                                  //       :   userDetails?.data?.accountDetails?.aadharManualStatus== 'InReview'
                                                  //           ? lightRedBorder
                                                  //           : mainColor2,
                                                  // )
                                                ],
                                              ),
                                              AnimatedSize(
                                                duration: const Duration(
                                                    milliseconds: 800),
                                                child: isAadharManualExpand
                                                    ? Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          sb(15),
                                                          userDetails?.data?.accountDetails?.aadharManualStatus=="Pending" ||  userDetails?.data?.accountDetails?.aadharManualStatus=="Rejected" ||
                                                              (userDetails?.data?.accountDetails?.cashFreeStatus?.aadharStatus==false&&userDetails?.data?.accountDetails?.aadharStatus=="Pending"||
                                                                  userDetails?.data?.accountDetails?.aadharStatus=="Rejected")
                                                              ? Text(
                                                                  "Upload Your Aadhaar",
                                                                  style: TextThemeFile
                                                                      .black14SemiBoldPoppinsFixed(
                                                                          context),
                                                                )
                                                              : Container(),
                                                          Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .center,
                                                            children: [
                                                              Expanded(
                                                                child: Column(
                                                                  children: [
                                                                    userDetails?.data?.accountDetails?.aadharManualStatus=="Pending" ||  userDetails?.data?.accountDetails?.aadharManualStatus=="Rejected" ||
                                                                        (userDetails?.data?.accountDetails?.cashFreeStatus?.aadharStatus==false||userDetails?.data?.accountDetails?.aadharStatus=="Pending"||
                                                                            userDetails?.data?.accountDetails?.aadharStatus=="Rejected")?
                                                                    GestureDetector(
                                                                      onTap:
                                                                      // userDetails?.data?.accountDetails?.aadharManualStatus=="Pending" ||  userDetails?.data?.accountDetails?.aadharManualStatus=="Rejected" ||
                                                                      //     (userDetails?.data?.accountDetails?.cashFreeStatus?.aadharStatus==false&&userDetails?.data?.accountDetails?.aadharStatus=="Pending"||
                                                                      //         userDetails?.data?.accountDetails?.aadharStatus=="Rejected")
                                                                      //     ?
                                                                          () {
                                                                        //open bottom sheet option selection upload image front
                                                                        _openUploadBottomSheet(
                                                                            context,
                                                                            1,
                                                                            isFrontImage:
                                                                            true);
                                                                      },
                                                                      child: Card(
                                                                        color: white,
                                                                        child:/* Padding(
                                                                                padding: const EdgeInsets
                                                                                    .all(
                                                                                    12.0),
                                                                                child:
                                                                                    Column(
                                                                                  children: [
                                                                                    ClipRRect(
                                                                                      borderRadius: BorderRadius.circular(12),
                                                                                      child: CachedNetworkImage(
                                                                                        width: 100,
                                                                                        height: 120,
                                                                                        placeholder: (context, url) => const Center(
                                                                                          child: CircularProgressIndicator(),
                                                                                        ),
                                                                                        imageUrl: userDetails?.data?.accountDetails?.aadharImage1 ?? "",
                                                                                        fit: BoxFit.fill,
                                                                                        errorWidget: (context, url, err) => Container(),
                                                                                      ),
                                                                                      // Image.network(userDetails?.data?.accountDetails?.aadharImage1 ??"", width: 120,
                                                                                      //     height: 120,fit: BoxFit.fill,),
                                                                                    ),
                                                                                    sb(5),
                                                                                    Text("Front Image", style: TextThemeFile.black12BoldPoppins(context)),
                                                                                  ],
                                                                                ),
                                                                              )
                                                                            :*/ Padding(
                                                                          padding: const EdgeInsets
                                                                              .all(
                                                                              12.0),
                                                                          child:
                                                                          Column(
                                                                            children: [
                                                                              frontImageFile != null ? Image.file(frontImageFile!, width: 50, height: 50) : const Icon(Icons.cloud_upload_outlined),
                                                                              Text("Front Image", style: TextThemeFile.black12BoldPoppins(context)),
                                                                            ],
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    )
                                                                    :Card(
                                                                     color: white,
                                                                      child: Padding(padding: const EdgeInsets.all(12.0),
                                                                        child:
                                                                        Column(
                                                                          children: [
                                                                            ClipRRect(
                                                                              borderRadius: BorderRadius.circular(12),
                                                                              child: CachedNetworkImage(
                                                                                width: 100,
                                                                                height: 120,
                                                                                placeholder: (context, url) => const Center(
                                                                                  child: CircularProgressIndicator(),
                                                                                ),
                                                                                imageUrl: userDetails?.data?.accountDetails?.aadharImage1 ?? "",
                                                                                fit: BoxFit.fill,
                                                                                errorWidget: (context, url, err) => Container(),
                                                                              ),
                                                                            ),
                                                                            sb(5),
                                                                            Text("Front Image", style: TextThemeFile.black12BoldPoppins(context)),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                    )
                                                                    ,
                                                                    // if (frontImageError != null)
                                                                    //   Padding(
                                                                    //     padding: const EdgeInsets.only(top: 4.0),
                                                                    //     child: Text(frontImageError!, style:TextThemeFile.red10(context),textAlign: TextAlign.center,),
                                                                    //   ),
                                                                  ],
                                                                ),
                                                              ),
                                                              sbw(10),
                                                              Expanded(
                                                                child: Column(
                                                                  children: [
                                                                    GestureDetector(
                                                                      onTap:  userDetails?.data?.accountDetails?.aadharManualStatus=="Pending" ||  userDetails?.data?.accountDetails?.aadharManualStatus=="Rejected" ||
                                                                          (userDetails?.data?.accountDetails?.cashFreeStatus?.aadharStatus==false&&userDetails?.data?.accountDetails?.aadharStatus=="Pending"||
                                                                              userDetails?.data?.accountDetails?.aadharStatus=="Rejected")
                                                                          ? () {
                                                                              //open bottom sheet option selection upload image back
                                                                              _openUploadBottomSheet(
                                                                                  context,
                                                                                  1,
                                                                                  isFrontImage:
                                                                                      false);
                                                                            }
                                                                          : null,
                                                                      child: Card(
                                                                        color: white,
                                                                        child: userDetails?.data?.accountDetails?.aadharManualStatus=="InReview"  || userDetails?.data?.accountDetails?.aadharManualStatus=="Verified" ||userDetails?.data?.accountDetails?.cashFreeStatus?.aadharStatus==true
                                                                            ? Padding(
                                                                                padding: const EdgeInsets
                                                                                    .all(
                                                                                    12.0),
                                                                                child:
                                                                                    Column(
                                                                                  children: [
                                                                                    ClipRRect(
                                                                                      borderRadius: BorderRadius.circular(12),
                                                                                      child: CachedNetworkImage(
                                                                                        width: 100,
                                                                                        height: 120,
                                                                                        placeholder: (context, url) => const Center(
                                                                                          child: CircularProgressIndicator(),
                                                                                        ),
                                                                                        imageUrl: userDetails?.data?.accountDetails?.aadharImage2 ?? "",
                                                                                        fit: BoxFit.fill,
                                                                                        errorWidget: (context, url, err) => Container(),
                                                                                      ),
                                                                                      // Image.network(userDetails?.data?.accountDetails?.aadharImage2 ??"", width: 120,
                                                                                      //   height: 120,fit: BoxFit.fill,),
                                                                                    ),
                                                                                    sb(5),
                                                                                    Text("Back Image", style: TextThemeFile.black12BoldPoppins(context)),
                                                                                  ],
                                                                                ),
                                                                              )
                                                                            : Padding(
                                                                                padding: const EdgeInsets
                                                                                    .all(
                                                                                    12.0),
                                                                                child:
                                                                                    Column(
                                                                                  children: [
                                                                                    backImageFile != null ? Image.file(backImageFile!, width: 50, height: 50) : const Icon(Icons.cloud_upload_outlined),
                                                                                    Text("Back Image", style: TextThemeFile.black12BoldPoppins(context)),
                                                                                  ],
                                                                                ),
                                                                              ),
                                                                      ),
                                                                    ),
                                                                    // if (backImageError != null)
                                                                    //   Padding(
                                                                    //     padding: const EdgeInsets.only(top: 4.0),
                                                                    //     child: Text(backImageError!, style:  TextThemeFile.red10(context),textAlign: TextAlign.center,),
                                                                    //   ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          sb(16),
                                                          userDetails?.data?.accountDetails?.aadharManualStatus=="Rejected"  || userDetails?.data?.accountDetails?.aadharManualStatus=="Pending" ||userDetails?.data?.accountDetails?.cashFreeStatus?.aadharStatus==false
                                                              ? CustomButton(
                                                                  title:
                                                                      'Upload',
                                                                  onPress:
                                                                      isButtonActive
                                                                          ? () {
                                                                        // // Check for validation errors
                                                                        // if (frontImageError != ""|| backImageError != "") {
                                                                        //   showTopSnackBar(context, "Please upload valid documents", errorToast);
                                                                        //   return;
                                                                        // }

                                                                        // Proceed with API call if all validations pass
                                                                        if (state is! DrawerProcessing && state is! DrawerLoading) {
                                                                          context.read<DrawerCubit>().uploadManualDocumentImages(
                                                                              frontImageFile?.path ?? "",
                                                                              backImageFile?.path ?? "",
                                                                              1
                                                                          );
                                                                         }
                                                                        //       if ((frontImageFile?.path == "" || frontImageFile?.path == null) && (backImageFile?.path == "" || backImageFile?.path == null)) {
                                                                        //         showTopSnackBar(context, "Upload Aadhaar images", warnToast);
                                                                        //       } else {
                                                                        //         if (state is! DrawerProcessing && state is! DrawerLoading) {
                                                                        //           context.read<DrawerCubit>().uploadManualDocumentImages(frontImageFile?.path ?? "", backImageFile?.path ?? "", 1);
                                                                        //         }
                                                                        //       }
                                                                            }
                                                                          : null,
                                                                  bgColor: isButtonActive
                                                                      ? green
                                                                      : activeText
                                                                          .withOpacity(
                                                                              .1),
                                                                  borderRadius:
                                                                      8,
                                                                  textStyle: isButtonActive
                                                                      ? TextThemeFile
                                                                          .white12BoldPoppins(
                                                                              context)
                                                                      : TextThemeFile
                                                                          .activeText14MediumPoppins(
                                                                              context),
                                                                  padding:
                                                                      const EdgeInsets
                                                                          .all(
                                                                          12),
                                                                  borderColor:
                                                                      activeText,
                                                                )
                                                              : Container(),
                                                          sb(4),
                                                          userDetails?.data?.accountDetails?.aadharManualStatus!="Verified"  ||userDetails?.data?.accountDetails?.cashFreeStatus?.aadharStatus==false
                                                              ? Text(
                                                                  "*Note:Aadhar verification will take 1-3 business days to verify.",
                                                                  style: TextThemeFile
                                                                      .red10(
                                                                          context),
                                                                ):Container(),
                                                          Image.asset("assets/aadharInstruction.jpg")
                                                        ],
                                                      )
                                                    : Container(),
                                              )
                                            ],
                                          ),
                                        ),
                                      ), //Aadhar manual
                                      sb(12),
                                      InkWell(
                                        onTap: () {
                                          if ((userDetails?.percentage?.details
                                                      ?.aadhar ??
                                                  false) &&
                                              !(userDetails?.percentage?.details
                                                      ?.email ??
                                                  false)) {
                                            callNextScreenThen(context,
                                                AppRoute.myBalanceSecondPage,
                                                (then) {
                                              context.read<DrawerCubit>().api();
                                            }, argument: {
                                              "isAllVerify": false
                                            });
                                          }
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.all(12),
                                          decoration: BoxDecoration(
                                              color: white,
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              border: Border.all(
                                                  color: backupOrderGradient,
                                                  width: 0.7)),
                                          child: Row(
                                            children: [
                                              const Icon(
                                                Icons.email_outlined,
                                                color: black,
                                              ),
                                              sbw(12),
                                              Expanded(
                                                  child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    'Email',
                                                    style: TextThemeFile
                                                        .black16MediumPoppins(
                                                            context),
                                                  ),
                                                  userDetails?.data?.email!=
                                                      ""?  Text(
                                                    userDetails?.data?.email??"",
                                                    style: TextThemeFile
                                                        .activeText10NormalPoppins(
                                                        context),
                                                  ):Container(),
                                                ],
                                              )),
                                              Text(
                                                userDetails?.data?.accountDetails
                                                            ?.emailVerify == true
                                                    ? "Verified" : "Pending",
                                                style: userDetails?.data
                                                            ?.accountDetails
                                                            ?.emailVerify ==
                                                        true
                                                    ? TextThemeFile.green10(
                                                        context)
                                                    : TextThemeFile.red10(
                                                        context),
                                              ),
                                              sbw(2),
                                              Icon(
                                                ((userDetails?.percentage
                                                            ?.details?.email ??
                                                        false))
                                                    ? Icons.verified_sharp
                                                    : Icons.warning_amber,
                                                color: ((userDetails?.percentage
                                                            ?.details?.email ??
                                                        false))
                                                    ? green
                                                    : mainColor2,
                                              )
                                            ],
                                          ),
                                        ),
                                      ), //Email
                                      sb(12),
                                      InkWell(
                                        onTap: () {
                                          if ((userDetails?.data?.accountDetails?.aadharStatus == "Verified") &&
                                              (userDetails?.percentage?.details?.email ?? false) &&
                                              (userDetails?.data?.accountDetails?.panStatus == "Verified")){
                                            callNextScreen(
                                                context, AppRoute.verifyPanCard,
                                                argument: {"isVerify": true});
                                          }
                                         else if ((userDetails?.data?.accountDetails?.aadharStatus == "Verified") &&
                                              (userDetails?.percentage?.details?.email ?? false) &&
                                              userDetails?.data?.accountDetails?.panStatus != "Verified") {
                                            callNextScreenThen(context,
                                                AppRoute.myBalanceSecondPage,
                                                (then) {
                                              context.read<DrawerCubit>().api();
                                            }, argument: {
                                              "isAllVerify": false
                                            });
                                          } else {
                                            if(userDetails?.percentage?.details?.email==false){
                                              showTopSnackBar(context,"Please verify email" , errorToast);
                                            }else if(userDetails?.data?.accountDetails?.aadharStatus != "Verified"){
                                              showTopSnackBar(context,"Please verify aadhar" , errorToast);
                                            }
                                          }
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.all(12),
                                          decoration: BoxDecoration(
                                              color: white,
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              border: Border.all(
                                                  color: backupOrderGradient,
                                                  width: 0.7)),
                                          child: Row(
                                            children: [
                                              SvgPicture.asset(
                                                ImagePathConstant.verifyIcon,
                                                height: 18,
                                                width: 18,
                                                colorFilter:
                                                    const ColorFilter.mode(
                                                        blackBg,
                                                        BlendMode.srcIn),
                                              ),
                                              sbw(12),
                                              Expanded(
                                                  child: Text(
                                                'Pan Card',
                                                style: TextThemeFile
                                                    .black16MediumPoppins(
                                                        context),
                                              )),
                                              Text(
                                                userDetails
                                                        ?.data
                                                        ?.accountDetails
                                                        ?.panStatus ??
                                                    "",
                                                style: userDetails?.data
                                                            ?.accountDetails?.panStatus == "Verified"
                                                    ? TextThemeFile.green10(
                                                        context)
                                                    : TextThemeFile.red10(
                                                        context),
                                              ),
                                              sbw(2),
                                              Icon(
                                                userDetails?.data
                                                    ?.accountDetails?.panStatus == "Verified"
                                                    ? Icons.verified_sharp
                                                    : Icons.warning_amber,
                                                color:userDetails?.data
                                                    ?.accountDetails?.panStatus == "Verified"
                                                    ? green
                                                    : mainColor2,
                                              )
                                            ],
                                          ),
                                        ),
                                      ), //Pan card
                                      sb(12),
                                      InkWell(
                                        onTap: () {
                                          if(userDetails?.percentage?.details?.email==false){
                                            showTopSnackBar(context,"Please verify email" , errorToast);
                                          }else if(userDetails?.data?.accountDetails?.aadharStatus != "Verified"){
                                            showTopSnackBar(context,"Please verify aadhar" , errorToast);
                                          } else{
                                            context
                                                .read<DrawerCubit>()
                                                .isQuerySelected(2);
                                          }
                                          // if ((userDetails?.percentage?.details?.aadhar ?? false) &&
                                          //     (userDetails?.percentage?.details
                                          //             ?.email ??
                                          //         false) &&
                                          //
                                          //     !(userDetails?.percentage?.details
                                          //             ?.panImage ??
                                          //         false) && (userDetails?.percentage?.panImageExist == '')) {

                                          //  }
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.all(12),
                                          decoration: BoxDecoration(
                                              color: white,
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              border: Border.all(
                                                  color: backupOrderGradient,
                                                  width: 0.7)),
                                          child: Column(
                                            children: [
                                              Row(
                                                children: [
                                                  SvgPicture.asset(
                                                    ImagePathConstant
                                                        .verifyIcon,
                                                    height: 18,
                                                    width: 18,
                                                    colorFilter:
                                                        const ColorFilter.mode(
                                                            blackBg,
                                                            BlendMode.srcIn),
                                                  ),
                                                  sbw(12),
                                                  Expanded(
                                                      child: Text(
                                                    'Pan Card Manually upload',
                                                    style: TextThemeFile
                                                        .black16MediumPoppins(
                                                            context),
                                                  )),
                                                  Text(
                                                    (userDetails?.data?.accountDetails?.panManualStatus ?? "").isNotEmpty
                                                        ? userDetails!.data!.accountDetails!.panManualStatus!
                                                        : (userDetails?.data?.accountDetails?.cashFreeStatus?.panStatus == true &&
                                                        userDetails?.data?.accountDetails?.panStatus == "Verified"
                                                        ? "Verified"
                                                        : "Pending"),
                                                    style: (userDetails?.data?.accountDetails?.panManualStatus ?? "").isNotEmpty
                                                        ? (userDetails?.data?.accountDetails?.panManualStatus == "Verified"
                                                        ? TextThemeFile.green10(context)
                                                        : TextThemeFile.red10(context))
                                                        : ((userDetails?.data?.accountDetails?.cashFreeStatus?.panStatus == true &&
                                                        userDetails?.data?.accountDetails?.panStatus == "Verified")
                                                        ? TextThemeFile.green10(context)
                                                        : TextThemeFile.red10(context)),
                                                  ),
                                                  sbw(5),
                                                  Icon(
                                                    (userDetails?.data?.accountDetails?.panManualStatus ?? "").isNotEmpty
                                                        ? (userDetails?.data?.accountDetails?.panManualStatus == "Verified"
                                                        ? Icons.verified_sharp
                                                        : userDetails?.data?.accountDetails?.panManualStatus == "InReview"
                                                        ? Icons.receipt_long_sharp
                                                        : Icons.warning_amber)
                                                        : ((userDetails?.data?.accountDetails?.cashFreeStatus?.panStatus == true &&
                                                        userDetails?.data?.accountDetails?.panStatus == "Verified")
                                                        ? Icons.verified_sharp
                                                        : Icons.warning_amber),
                                                    color: (userDetails?.data?.accountDetails?.panManualStatus ?? "").isNotEmpty
                                                        ? (userDetails?.data?.accountDetails?.panManualStatus == "Verified"
                                                        ? green
                                                        : userDetails?.data?.accountDetails?.panManualStatus == "InReview"
                                                        ? lightRedBorder
                                                        : mainColor2)
                                                        : ((userDetails?.data?.accountDetails?.cashFreeStatus?.panStatus == true &&
                                                        userDetails?.data?.accountDetails?.panStatus == "Verified")
                                                        ? green
                                                        : mainColor2),
                                                  ),
                                                  // Text((userDetails?.data?.accountDetails?.panManualStatus ?? "").isNotEmpty
                                                  //     ? userDetails!.data!.accountDetails!.panManualStatus!
                                                  //     : (userDetails?.data?.accountDetails?.cashFreeStatus?.panStatus == true&&userDetails?.data?.accountDetails?.panStatus=="Verified" ? "Verified" : "Pending"),
                                                  //   style:(userDetails?.data?.accountDetails?.panManualStatus ?? "").isNotEmpty &&userDetails?.data?.accountDetails?.panManualStatus=="Verified"  || (userDetails?.data?.accountDetails?.cashFreeStatus?.panStatus == true&&userDetails?.data?.accountDetails?.panStatus=="Verified")
                                                  //       ? TextThemeFile.green10(
                                                  //           context)
                                                  //       : TextThemeFile.red10(
                                                  //           context),
                                                  // ),
                                                  // sbw(2),
                                                  // Icon(
                                                  //   (userDetails?.data?.accountDetails?.panManualStatus ?? "").isNotEmpty &&userDetails?.data?.accountDetails?.panManualStatus=="Verified"  || (userDetails?.data?.accountDetails?.cashFreeStatus?.panStatus == true&&userDetails?.data?.accountDetails?.panStatus=="Verified")
                                                  //       ? Icons.verified_sharp
                                                  //       : userDetails?.data?.accountDetails?.panManualStatus=="InReview"
                                                  //           ? Icons
                                                  //               .receipt_long_sharp
                                                  //           : Icons
                                                  //               .warning_amber,
                                                  //   color: (userDetails?.data?.accountDetails?.panManualStatus ?? "").isNotEmpty &&userDetails?.data?.accountDetails?.panManualStatus=="Verified"  || (userDetails?.data?.accountDetails?.cashFreeStatus?.panStatus == true&&userDetails?.data?.accountDetails?.panStatus=="Verified" )
                                                  //       ? green
                                                  //       :userDetails?.data?.accountDetails?.panManualStatus=="InReview"
                                                  //           ? lightRedBorder
                                                  //           : mainColor2,
                                                  // )
                                                ],
                                              ),
                                              AnimatedSize(
                                                duration: const Duration(
                                                    milliseconds: 800),
                                                child: isPanManualExpand
                                                    ? Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          sb(15),
                                                          (userDetails?.data?.accountDetails?.panManualStatus ?? "").isNotEmpty
                                                              &&userDetails?.data?.accountDetails?.panManualStatus=="Pending" ||
                                                              userDetails?.data?.accountDetails?.panManualStatus=="Rejected"  ||
                                                              (userDetails?.data?.accountDetails?.cashFreeStatus?.panStatus == false&&
                                                                  userDetails?.data?.accountDetails?.panStatus=="Pending"||userDetails?.data?.accountDetails?.panStatus=="Rejected")?
                                                          // userDetails?.data?.accountDetails?.panManualStatus=="Pending" ||
                                                          //     userDetails?.data?.accountDetails?.panManualStatus=="Rejected" || userDetails?.data?.accountDetails?.cashFreeStatus?.panStatus==false
                                                               Text(
                                                                  "Upload Your Pan Card",
                                                                  style: TextThemeFile
                                                                      .black14SemiBoldPoppinsFixed(
                                                                          context),
                                                                )
                                                              : Container(),
                                                          Center(
                                                            child: GestureDetector(
                                                              onTap:   (userDetails?.data?.accountDetails?.panManualStatus ?? "").isNotEmpty
                                                                  &&userDetails?.data?.accountDetails?.panManualStatus=="Pending" ||
                                                                  userDetails?.data?.accountDetails?.panManualStatus=="Rejected"  ||
                                                                  (userDetails?.data?.accountDetails?.cashFreeStatus?.panStatus == false&&
                                                                      userDetails?.data?.accountDetails?.panStatus=="Pending"||userDetails?.data?.accountDetails?.panStatus=="Rejected")
                                                                  ? () {
                                                                      //open bottom sheet option selection upload image front
                                                                      _openUploadBottomSheet(
                                                                          context,
                                                                          2,
                                                                          isFrontImage:
                                                                              true);
                                                                    }
                                                                  : null,
                                                              child: Card(
                                                                color: white,
                                                                child:/*isImage(userDetails?.data
                                                                            ?.accountDetails
                                                                            ?.panImage ?? "")
                                                                    ?*/
                                                                userDetails?.data?.accountDetails?.panManualStatus=="Verified"  ||userDetails?.data?.accountDetails?.panManualStatus=="InReview"||userDetails?.data?.accountDetails?.cashFreeStatus?.panStatus==true?ClipRRect(
                                                                        borderRadius:
                                                                            BorderRadius.circular(12),
                                                                        child:
                                                                            CachedNetworkImage(
                                                                          width:
                                                                              120,
                                                                          height:
                                                                              120,
                                                                          placeholder: (context, url) =>
                                                                              const Center(
                                                                            child: CircularProgressIndicator(),
                                                                          ),
                                                                          imageUrl:
                                                                              userDetails?.data?.accountDetails?.panImage ?? "",
                                                                          fit:
                                                                              BoxFit.fill,
                                                                          errorWidget: (context, url, err) =>
                                                                              Container(),
                                                                        ),
                                                                        // Image.network(userDetails?.data?.accountDetails?.panImage ??"",
                                                                        // width: 120,height: 120,fit: BoxFit.fill,),
                                                                      )
                                                                    // : isPdf(userDetails?.data?.accountDetails?.panImage ??
                                                                    //         "")
                                                                    //     ? SizedBox(
                                                                    //         height: 400,
                                                                    //         width: 340,
                                                                    //         child: PDFViewer(
                                                                    //           document: document!,
                                                                    //         ),
                                                                    //       )
                                                                        : Padding(
                                                                            padding: const EdgeInsets.all(12.0),
                                                                            child: Column(
                                                                              children: [
                                                                                frontImageFile != null ? Image.file(frontImageFile!, width: 50, height: 50) : const Icon(Icons.cloud_upload_outlined),
                                                                                Text("Select Image", style: TextThemeFile.black12BoldPoppins(context)),
                                                                              ],
                                                                            ),
                                                                          ),
                                                              ),
                                                            ),
                                                          ),
                                                          // if (frontImageError != null)
                                                          //   Padding(
                                                          //     padding: const EdgeInsets.only(top: 4.0),
                                                          //     child: Text(frontImageError!, style:  TextThemeFile.red10(context),textAlign: TextAlign.center,),
                                                          //   ),
                                                          sb(16),
                                                          (userDetails?.data?.accountDetails?.panManualStatus ?? "").isNotEmpty
                                                              &&userDetails?.data?.accountDetails?.panManualStatus=="Pending" ||
                                                              userDetails?.data?.accountDetails?.panManualStatus=="Rejected"  ||
                                                              (userDetails?.data?.accountDetails?.cashFreeStatus?.panStatus == false&&
                                                                  userDetails?.data?.accountDetails?.panStatus=="Pending"||userDetails?.data?.accountDetails?.panStatus=="Rejected")?
                                                          CustomButton(
                                                                  title:
                                                                      'Upload',
                                                                  onPress:
                                                                      isButtonActive
                                                                          ? () {
                                                                              if ((frontImageFile?.path == "" || frontImageFile?.path == null)) {
                                                                                showTopSnackBar(context, "Upload Pan card images", warnToast);
                                                                              } else {
                                                                                if (state is! DrawerProcessing && state is! DrawerLoading) {
                                                                                  context.read<DrawerCubit>().uploadManualDocumentImages(frontImageFile?.path ?? "", backImageFile?.path ?? "", 2);
                                                                                }
                                                                              }
                                                                            }
                                                                          : null,
                                                                  bgColor: isButtonActive
                                                                      ? green
                                                                      : activeText
                                                                          .withOpacity(
                                                                              .1),
                                                                  borderRadius:
                                                                      8,
                                                                  textStyle: isButtonActive
                                                                      ? TextThemeFile
                                                                          .white12BoldPoppins(
                                                                              context)
                                                                      : TextThemeFile
                                                                          .activeText14MediumPoppins(
                                                                              context),
                                                                  padding:
                                                                      const EdgeInsets
                                                                          .all(
                                                                          12),
                                                                  borderColor:
                                                                      activeText,
                                                                )
                                                              : Container(),
                                                          sb(5),
                                                          userDetails?.data?.accountDetails?.panManualStatus!="Verified" ||
                                                              userDetails?.data?.accountDetails?.cashFreeStatus?.panStatus == false&& userDetails?.data?.accountDetails?.panStatus!="Verified"
                                                              ?
                                                             Text(
                                                                  "*Note:Pan verification will take 2-3 business days to verify.",
                                                                  style: TextThemeFile.red10(context),
                                                                ):Container(),
                                                        ],
                                                      )
                                                    : Container(),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ), //Pan card Manually
                                      sb(12),
                                      InkWell(
                                        onTap: () {
                                          if ((userDetails?.data?.accountDetails?.aadharStatus == "Verified") &&
                                              (userDetails?.percentage?.details?.email ?? false) &&
                                              (userDetails?.data?.accountDetails?.panStatus == "Verified") &&
                                              (userDetails?.percentage?.details?.bankVerify ?? false)){
                                            callNextScreen(context,
                                                AppRoute.verifyBankDetailsPage,
                                                argument: {"isVerify": true});
                                          } else if ((userDetails?.data?.accountDetails?.aadharStatus == "Verified") &&
                                              (userDetails?.percentage?.details?.email ?? false) &&
                                              (userDetails?.data?.accountDetails?.panStatus == "Verified") &&
                                              !(userDetails?.percentage?.details?.bankVerify ?? false)) {
                                            callNextScreenThen(context,
                                                AppRoute.myBalanceSecondPage,
                                                (then) {
                                              context.read<DrawerCubit>().api();
                                            }, argument: {
                                              "isAllVerify": false
                                            });
                                          } else {
                                            if(userDetails?.percentage?.details?.email==false){
                                              showTopSnackBar(context,"Please verify email" , errorToast);
                                            }else if(userDetails?.data?.accountDetails?.aadharStatus != "Verified"){
                                              showTopSnackBar(context,"Please verify aadhar" , errorToast);
                                            }else if(userDetails?.data?.accountDetails?.panStatus != "Verified"){
                                              showTopSnackBar(context,"Please verify pan details" , errorToast);
                                            }
                                          }
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.all(12),
                                          decoration: BoxDecoration(
                                              color: white,
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              border: Border.all(
                                                  color: backupOrderGradient,
                                                  width: 0.7)),
                                          child: Row(
                                            children: [
                                              SvgPicture.asset(
                                                ImagePathConstant.bank,
                                                height: 20,
                                                width: 20,
                                                colorFilter:
                                                    const ColorFilter.mode(
                                                        blackBg,
                                                        BlendMode.srcIn),
                                              ),
                                              sbw(12),
                                              Expanded(
                                                  child: Text(
                                                'Bank Details',
                                                style: TextThemeFile
                                                    .black16MediumPoppins(
                                                        context),
                                              )),
                                              Text(
                                                userDetails
                                                        ?.data
                                                        ?.accountDetails
                                                        ?.bankAccountStatus ??
                                                    "",
                                                style: userDetails
                                                            ?.data
                                                            ?.accountDetails
                                                            ?.bankAccountStatus ==
                                                        "Verified"
                                                    ? TextThemeFile.green10(
                                                        context)
                                                    : TextThemeFile.red10(
                                                        context),
                                              ),
                                              sbw(2),
                                              Icon(
                                                ((userDetails
                                                            ?.percentage
                                                            ?.details
                                                            ?.bankVerify ??
                                                        false))
                                                    ? Icons.verified_sharp
                                                    : Icons.warning_amber,
                                                color: ((userDetails
                                                            ?.percentage
                                                            ?.details
                                                            ?.bankVerify ??
                                                        false))
                                                    ? green
                                                    : mainColor2,
                                              )
                                            ],
                                          ),
                                        ),
                                      ), //Bank Details
                                      sb(12),
                                      InkWell(
                                        onTap: () {
                                          callNextScreenThen(
                                              context, AppRoute.settingPage,
                                              (then) {
                                            context.read<DrawerCubit>().api();
                                          });
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.all(12),
                                          decoration: BoxDecoration(
                                              color: white,
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              border: Border.all(
                                                  color: backupOrderGradient,
                                                  width: 0.7)),
                                          child: Row(
                                            children: [
                                              const Icon(
                                                Icons.account_circle_outlined,
                                                color: black,
                                              ),
                                              sbw(12),
                                              Expanded(
                                                  child: Text(
                                                'Profile',
                                                style: TextThemeFile
                                                    .black16MediumPoppins(
                                                        context),
                                              )),
                                              Icon(
                                                ((userDetails
                                                                ?.percentage
                                                                ?.details
                                                                ?.dob ??
                                                            false) &&
                                                        (userDetails
                                                                ?.percentage
                                                                ?.details
                                                                ?.gender ??
                                                            false))
                                                    ? Icons.verified_sharp
                                                    : Icons.warning_amber,
                                                color: ((userDetails
                                                                ?.percentage
                                                                ?.details
                                                                ?.dob ??
                                                            false) &&
                                                        (userDetails
                                                                ?.percentage
                                                                ?.details
                                                                ?.gender ??
                                                            false))
                                                    ? green
                                                    : mainColor2,
                                              )
                                            ],
                                          ),
                                        ),
                                      ), //Profile
                                      sb(12),
                                    ],
                                  ),
                                ))
                    ],
                  ),
                  if (state is DrawerProcessing) showProgressBar()
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  //bottom sheet for upload option check and select
  // void _openUploadBottomSheet(BuildContext parentContext, int docType, {required bool isFrontImage}) {
  //   showModalBottomSheet(
  //     shape: RoundedRectangleBorder(
  //       borderRadius: BorderRadius.circular(8),
  //     ),
  //     context: parentContext,
  //     builder: (context) => Padding(
  //       padding: const EdgeInsets.all(16.0),
  //       child: StatefulBuilder(builder: (context, setState) {
  //         return Column(
  //           mainAxisSize: MainAxisSize.min,
  //           children: [
  //             sb(20),
  //             CustomButton(
  //               titleWidget: Row(
  //                 mainAxisAlignment: MainAxisAlignment.center,
  //                 children: [
  //                   const Icon(Icons.camera_alt),
  //                   sbw(10),
  //                   Text("Open Camera", style: TextThemeFile.black14Regular(context)),
  //                 ],
  //               ),
  //               title: "",
  //               onPress: () async {
  //                 File? imageFile = await AppUtils().pickImage(ImageSource.camera, context);
  //                 if (imageFile != null) {
  //                   // Validate document with OCR
  //                   bool isValid = await validateDocumentWithOCR(imageFile, docType, isFrontImage: isFrontImage);
  //
  //                   if (isValid) {
  //                     if (isFrontImage) {
  //                       updateDocumentValidationState(frontError: "");
  //                       frontImageFile = imageFile;
  //                       isFrontImageSelected = true;
  //
  //                       parentContext.read<DrawerCubit>().isImageSelect(imageFile, 1, docType);
  //                     } else {
  //                       updateDocumentValidationState(backError: "");
  //                       backImageFile = imageFile;
  //                       isBackImageSelected = true;
  //
  //                       parentContext.read<DrawerCubit>().isImageSelect(imageFile, 2, docType);
  //                     }
  //                   } else {
  //                     // Show error message based on document type
  //                     String docName = docType == 1 ? "Aadhaar" : "PAN";
  //                     String errorMsg = "Invalid $docName. Please upload again.";
  //
  //
  //                     if (isFrontImage) {
  //                       // Update parent state
  //                       updateDocumentValidationState(frontError: errorMsg);
  //                     } else {
  //                       // Update parent state
  //                       updateDocumentValidationState(backError: errorMsg);
  //                     }
  //                   }
  //                 }
  //                 setState((){});
  //                 pop(context);
  //               },
  //               bgColor: activeText.withOpacity(.1),
  //               borderRadius: 8,
  //               textStyle: TextThemeFile.activeText14MediumPoppins(context),
  //               padding: const EdgeInsets.all(12),
  //               borderColor: activeText.withOpacity(.3),
  //             ),
  //             sb(20),
  //             CustomButton(
  //               titleWidget: Row(
  //                 mainAxisAlignment: MainAxisAlignment.center,
  //                 children: [
  //                   const Icon(Icons.photo),
  //                   sbw(10),
  //                   Text("Upload from Gallery", style: TextThemeFile.black14Regular(context)),
  //                 ],
  //               ),
  //               title: "",
  //               onPress: () async {
  //                 File? imageFile = await AppUtils().pickImage(ImageSource.gallery, context);
  //                 if (imageFile != null) {
  //                   // Validate document with OCR
  //                   bool isValid = await validateDocumentWithOCR(imageFile, docType, isFrontImage: isFrontImage);
  //
  //                   if (isValid) {
  //                     if (isFrontImage) {
  //                       updateDocumentValidationState(frontError: "");
  //                       frontImageFile = imageFile;
  //                       isFrontImageSelected = true;
  //
  //                       parentContext.read<DrawerCubit>().isImageSelect(imageFile, 1, docType);
  //                     } else {
  //                       updateDocumentValidationState(backError: "");
  //                       backImageFile = imageFile;
  //                       isBackImageSelected = true;
  //
  //                       parentContext.read<DrawerCubit>().isImageSelect(imageFile, 2, docType);
  //                     }
  //                   } else {
  //                     // Show error message based on document type
  //                     String docName = docType == 1 ? "Aadhaar" : "PAN";
  //                     String errorMsg = "Invalid $docName. Please upload again.";
  //                     if (isFrontImage) {
  //                       // Update parent state
  //                       updateDocumentValidationState(frontError: errorMsg);
  //                     } else {
  //                       // Update parent state
  //                       updateDocumentValidationState(backError: errorMsg);
  //                     }
  //                   }
  //
  //                 }
  //                 setState((){});
  //                 pop(context);
  //               },
  //               bgColor: activeText.withOpacity(.1),
  //               borderRadius: 8,
  //               textStyle: TextThemeFile.activeText14MediumPoppins(context),
  //               padding: const EdgeInsets.all(12),
  //               borderColor: activeText.withOpacity(.3),
  //             ),
  //           ],
  //         );
  //       }),
  //     ),
  //   );
  // }

  void _openUploadBottomSheet(BuildContext parentContext, int docType,
      {required bool isFrontImage}) {
    showModalBottomSheet(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      context: parentContext,
      builder: (context) => Padding(
        padding: const EdgeInsets.all(16.0),
        child: StatefulBuilder(builder: (context, setState) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              sb(20),
              CustomButton(
                titleWidget: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.camera_alt),
                    sbw(10),
                    Text("Open Camera",
                        style: TextThemeFile.black14Regular(context)),
                  ],
                ),
                title: "",
                onPress: () async {
                  final File? imageFile = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const DocumentScannerScreen(),
                    ),
                  );

                  // File? imageFile =
                  //     await AppUtils().pickImage(ImageSource.camera, context);
                  if (imageFile != null) {
                    if (isFrontImage) {
                      frontImageFile = imageFile;
                      isFrontImageSelected = true;
                      parentContext
                          .read<DrawerCubit>()
                          .isImageSelect(imageFile, 1, docType);
                    } else {
                      backImageFile = imageFile;
                      isBackImageSelected = true;
                      parentContext
                          .read<DrawerCubit>()
                          .isImageSelect(imageFile, 2, docType);
                    }
                  }
                  pop(context);
                },
                bgColor: activeText.withOpacity(.1),
                borderRadius: 8,
                textStyle: TextThemeFile.activeText14MediumPoppins(context),
                padding: const EdgeInsets.all(12),
                borderColor: activeText.withOpacity(.3),
              ),
              sb(20),
              CustomButton(
                titleWidget: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.photo),
                    sbw(10),
                    Text("Upload from Gallery",
                        style: TextThemeFile.black14Regular(context)),
                  ],
                ),
                title: "",
                onPress: () async {
                  File? imageFile =
                      await AppUtils().pickImage(ImageSource.gallery, context);
                  if (imageFile != null) {
                    if (isFrontImage) {
                      frontImageFile = imageFile;
                      isFrontImageSelected = true;
                      parentContext
                          .read<DrawerCubit>()
                          .isImageSelect(imageFile, 1, docType);
                    } else {
                      backImageFile = imageFile;
                      isBackImageSelected = true;
                      parentContext
                          .read<DrawerCubit>()
                          .isImageSelect(imageFile, 2, docType);
                    }
                  }
                  pop(context);
                },
                bgColor: activeText.withOpacity(.1),
                borderRadius: 8,
                textStyle: TextThemeFile.activeText14MediumPoppins(context),
                padding: const EdgeInsets.all(12),
                borderColor: activeText.withOpacity(.3),
              ),
            ],
          );
        }),
      ),
    );
  }
// Function to validate documents through OCR before API calling
//   Future<bool> validateDocumentWithOCR(File? image, int docType, {bool isFrontImage = true}) async {
//     if (image == null) return false;
//
//     final textRecognizer = TextRecognizer(script: TextRecognitionScript.latin);
//     final inputImage = InputImage.fromFile(image);
//
//     try {
//       final RecognizedText recognizedText = await textRecognizer.processImage(inputImage);
//       textRecognizer.close();
//
//       String extractedText = recognizedText.text;
//
//       if (docType == 1) { // Aadhaar card
//         return _validateAadhaar(extractedText);
//       } else if (docType == 2) { // PAN card
//         return _validatePAN(extractedText);
//       }
//
//       return false;
//     } catch (e) {
//       print('OCR failed: $e');
//       return false;
//     } finally {
//       textRecognizer.close();
//     }
//   }
//
// // Validate Aadhaar card
//   bool _validateAadhaar(String text) {
//     // Aadhaar number regex pattern (12 digits, with or without spaces)
//     final RegExp aadhaarRegexWithSpaces = RegExp(r'\b\d{4}\s\d{4}\s\d{4}\b');
//     final RegExp aadhaarRegexWithoutSpaces = RegExp(r'\b\d{12}\b');
//
//     // Also check for the word "Aadhaar" to ensure it's the right document
//     final RegExp aadhaarDocument = RegExp(r'(Aadhaar|AADHAAR|आधार)', caseSensitive: false);
//
//     bool hasAadhaarNumber = aadhaarRegexWithSpaces.hasMatch(text) || aadhaarRegexWithoutSpaces.hasMatch(text);
//     bool isAadhaarDocument = aadhaarDocument.hasMatch(text);
//
//     return hasAadhaarNumber && isAadhaarDocument;
//   }
//
// // Validate PAN card
//   bool _validatePAN(String text) {
//     // PAN card format: 5 letters followed by 4 digits followed by 1 letter
//     // Example: ABCDE1234F
//     final RegExp panRegex = RegExp(r'\b[A-Z]{5}[0-9]{4}[A-Z]{1}\b');
//
//     // Also check for the word "Permanent" or "PAN" to ensure it's the right document
//     final RegExp panDocument = RegExp(r'(Permanent Account Number|PAN|Income Tax Department)', caseSensitive: false);
//
//     bool hasPanNumber = panRegex.hasMatch(text);
//     bool isPanDocument = panDocument.hasMatch(text);
//
//     return hasPanNumber && isPanDocument;
//   }
//   void updateDocumentValidationState({String? frontError, String? backError}) {
//     setState(() {
//       if (frontError != null) frontImageError = frontError;
//       if (backError != null) backImageError = backError;
//     });
//   }
}

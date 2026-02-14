import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
// import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:image_picker/image_picker.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Custom/camera_scanner_custom.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/custom_list_tile.dart';
import 'package:fantasy_app/Custom/custom_textField.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/verify_detail_model.dart';
import 'package:fantasy_app/Utils/app_utils.dart';
import 'package:fantasy_app/bloc_files/verify_details/verify_details_cubit.dart';
import 'package:fantasy_app/main.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class VerifyDetails extends StatefulWidget {
  const VerifyDetails({super.key});

  @override
  State<VerifyDetails> createState() => _VerifyDetailsState();
}

class _VerifyDetailsState extends State<VerifyDetails> {
  final aadhaarNumber = TextEditingController();
  final cont = TextEditingController();
  String selectedOption="";
  VerifyDetailModel? verifyDetailModel;
  bool isFrontImageSelected = false;
  bool isBackImageSelected = false;
  File? frontImageFile;
  File? backImageFile;
  // String? frontImageError;
  // String? backImageError;
  //active deActive button state update
  void _checkButtonState() {
    setState(() {
      isButtonActive = isFrontImageSelected && isBackImageSelected;
    });
  }
  bool isButtonActive=true;
  bool showTextField =true;
  String buttonText="";
  final options = [];
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => VerifyDetailsCubit(),
      child: BlocListener<VerifyDetailsCubit, VerifyDetailsState>(
        listener: (context, state) {
          if(state is VerifyErrorState){
            //throws error message
            showTopSnackBar(context, state.error, errorToast);
          }
          if(state is VerifySucessUploadAadhaarState){
            //verify success state upload file
            pop(context);
            showTopSnackBar(context, state.verifyDetailModel.message ??"Success", sucessToast);
          }
         if (state is VerifyLoadingState){showProgressBar(); }     //loading state for loader
          if(state is VerifySuccessNumberState)  {
            //verify success state with number and show otp alert box
            verifyDetailModel = state.verifyDetailModel;
            showDialog(
              barrierDismissible: false,
              context: context,
              builder: (BuildContext alertContext) {
                return ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 350), // Add size constraints
                  child: AlertDialog(
                    contentPadding: const EdgeInsets.symmetric(vertical: 16,horizontal: 12),
                    backgroundColor: white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    title: Text(LocalizationService().getString(
                        'otpVerifyTitle', StringConstant.otpVerifyTitle,
                      ), textAlign: TextAlign.center,
                    ),
                    content: SingleChildScrollView(
                      child: Column(mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(LocalizationService().getString(
                              'otpVerifySubTitle', StringConstant.otpVerifySubTitle,
                            ), textAlign: TextAlign.center,
                          ),
                          sb(10),
                          PinCodeTextField(
                            keyboardType: TextInputType.number,
                            length: 6,
                            obscureText: false,
                            pinTheme: PinTheme(
                              fieldOuterPadding: const EdgeInsets.all(2),
                              inactiveColor: textFieldBorderColor,
                              inactiveFillColor: myMatchCardBg,
                              selectedFillColor: white,
                              selectedColor: splashBgColor,
                              shape: PinCodeFieldShape.box,
                              borderRadius: BorderRadius.circular(5),
                              fieldHeight: 40,
                              fieldWidth: 35, // Use a fixed width for the field
                              activeFillColor: white,
                            ),
                            enableActiveFill: true,
                            controller: cont,
                            appContext: context,
                          ),
                          sb(15),
                          CustomButton(
                            title: LocalizationService().getString('verify', StringConstant.verify.toUpperCase(),
                            ),
                            onPress: () async {
                              pop(context);
                              context.read<VerifyDetailsCubit>().submitAadhaarOtp(
                                verifyDetailModel?.data?.first.refId ?? "", cont.text,
                              );
                            },
                            bgColor: green, width: 200, borderRadius: 8,
                            textStyle: TextThemeFile.white12BoldPoppins(context),
                            padding: const EdgeInsets.all(16),
                            borderColor: activeText,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          }
          if(state is OTPSubmitState) {
            //otp success state and showing message
            pop(context);
            showTopSnackBar(context, state.verifyDetailModel.message ??"Success", sucessToast);
          }
          if(state is VerifyDigitalLockerSucessAadhaarState){
            if(state.verifyDetailModel.data?.first.aadharVerifyStatus??false){
              callNextScreenThen(context, AppRoute.aadharVerifySucess, (then){
                pop(context);
              });
            }else{
              showTopSnackBar(context, 'Your Aadhar Verification is still pending.Please Allow it via DigiLocker', errorToast);
              context.read<VerifyDetailsCubit>().updateAadhaarNumber(aadhaarNumber.text);
            }
          }
          if(state is VerifyDigitalLockerSucessState){
            callNextScreenThen(context, AppRoute.digitalLockerWebView, ((then){
              if(then != null){
                if(then['code'] != ""){
                  context.read<VerifyDetailsCubit>().getDigitalLockerVerify(then['code']);
                }else if(then['error'] != ""){
                  context.read<VerifyDetailsCubit>().updateAadhaarNumber(aadhaarNumber.text);
                  showTopSnackBar(context, StringConstant.someThingWentWrongError, errorToast);
                }
              }else{
                context.read<VerifyDetailsCubit>().updateAadhaarNumber(aadhaarNumber.text);
              }
            }),argument: {'webUri':state.commonModel.id,'type':1});
            //showTopSnackBar(context, 'sucess get', sucessToast);
          }
          if(state is VerificationOptionState){
            if(state.verificationOption.data?.kycOptions?.cashFree??false){
              options.add('Aadhaar Via OTP');
            }
            if(state.verificationOption.data?.kycOptions?.manual??false){
              options.add('Upload Aadhaar');
            }
            if(state.verificationOption.data?.kycOptions?.digiLocker??false){
              options.add('Verify with DigiLocker');
            }
            selectedOption=options.first;
          }

        },
        child: BlocBuilder<VerifyDetailsCubit, VerifyDetailsState>(
          builder: (context, state) {
            if(state is VerifyDetailsInitial){
              DeveloperModeChecker.checkAndShowDialog(context);
              DeveloperModeChecker.closeDialog(context);
              context.read<VerifyDetailsCubit>().getVerificationOption();
              context.read<VerifyDetailsCubit>().getVerifyStatus();
            }
            if(state is !VerifyErrorState && state is !VerifyLoadingState)  {

              if (state is VerifyDetailsRadioButtonState) {
                //verification selection option
                selectedOption = state.option;
                showTextField = selectedOption == 'Verify with DigiLocker' || selectedOption == 'Aadhaar Via OTP';
              }

              isButtonActive = (showTextField && state is AadhaarValidState &&
                  state.aadhaar.length == 12) || (isFrontImageSelected && isBackImageSelected) || (selectedOption == 'Verify with DigiLocker');
              buttonText = showTextField ? 'VERIFY' : "UPLOAD";
            }
            if(state is VerifySucessState){
              verifyDetailModel= state.verifyDetailModel;
            }
            return Scaffold(
              backgroundColor: bodyBg,
              appBar: PreferredSize(
                preferredSize: const Size.fromHeight(55),
                child: GradientAppBar(
                  title: aadharVerifyStatus?"Aadhaar Verify Details":LocalizationService().getString('verifyDetails', StringConstant.verifyDetails),
                  actions: [
                    InkWell(
                      overlayColor: WidgetStateProperty.all(transparent),
                      onTap: (){
                        callNextScreen(context, AppRoute.webView,argument: {"screenName":'23'});
                      },
                        child: SvgPicture.asset(ImagePathConstant.question,colorFilter: const ColorFilter.mode(white, BlendMode.srcIn),)),
                    sbw(16)
                  ],
                ),
              ),
              body: Padding(
                padding: const EdgeInsets.all(12.0),
                child:(state is VerifyLoadingState ||state is VerifyDetailsInitial)?showProgressBar(): SingleChildScrollView(
                      child: verifyDetailModel?.data?[0].aadharStatus == "Verified"?Column(
                        children: [
                          sb(32),
                          verifyDetailModel?.data?[0].aadharDetails==null ? showProgressBar():
                          verifyDetailModel?.data?[0].aadharDetails?.name==null ||verifyDetailModel?.data?[0].aadharDetails?.name==""?
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Front Image ", style: TextThemeFile.black16SemiBold(context),),
                              sb(10),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: CachedNetworkImage(
                                  height: 300,width: deviceWidth(context),
                                  placeholder: (context, url) => const Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                  imageUrl: verifyDetailModel?.data?[0].aadharImage1  ??
                                      "", fit: BoxFit.fill,
                                  errorWidget: (context, url, err) =>
                                      Container(),
                                ),
                              ),
                              sb(20),
                              Text("Back Image ", style: TextThemeFile.black16SemiBold(context),),
                              sb(10),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: CachedNetworkImage(
                                  height: 300,width: deviceWidth(context),
                                  placeholder: (context, url) => const Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                  imageUrl: verifyDetailModel?.data?[0].aadharImage2  ??
                                      "", fit: BoxFit.fill,
                                  errorWidget: (context, url, err) =>
                                      Container(),
                                ),
                              ),
                            ],
                          ) :Column(
                            children: [
                              Container(
                                width: deviceWidth(context),
                                padding: const EdgeInsets.only(
                                    left: 10, top: 7, bottom: 9),
                                decoration: BoxDecoration(
                                    border: Border.all(
                                        color: arrowBackground, width: 1),
                                    borderRadius: BorderRadius.circular(8),
                                    color: white),
                                child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(LocalizationService().getString('name',StringConstant.name),
                                      style: TextThemeFile.activeText12MediumPoppins(context),
                                    ),
                                    sb(3),
                                    Text(verifyDetailModel?.data?[0].aadharDetails?.name ??"",
                                      style: TextThemeFile.black12NormalPoppins(context),
                                    )
                                  ],
                                ),
                              ),
                              sb(12),
                              Container(
                                width: deviceWidth(context),
                                padding: const EdgeInsets.only(
                                    left: 10, top: 7, bottom: 9),
                                decoration: BoxDecoration(
                                    border: Border.all(
                                        color: arrowBackground, width: 1),
                                    borderRadius: BorderRadius.circular(8),
                                    color: white),
                                child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(LocalizationService().getString('address',StringConstant.address),
                                      style: TextThemeFile.activeText12MediumPoppins(context),
                                    ),
                                    sb(3),
                                    Text(verifyDetailModel?.data?[0].aadharDetails?.address ??"",
                                      style: TextThemeFile.black12NormalPoppins(context),
                                    )
                                  ],
                                ),
                              ),
                              sb(12),
                              Container(
                                width: deviceWidth(context),
                                padding: const EdgeInsets.only(
                                    left: 10, top: 7, bottom: 9),
                                decoration: BoxDecoration(
                                    border: Border.all(
                                        color: arrowBackground, width: 1),
                                    borderRadius: BorderRadius.circular(8),
                                    color: white),
                                child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(LocalizationService().getString('dob',StringConstant.dob),
                                      style: TextThemeFile.activeText12MediumPoppins(context),
                                    ),
                                    sb(3),
                                    Text(verifyDetailModel?.data?[0].aadharDetails?.dob ??"",
                                      style: TextThemeFile.black12NormalPoppins(context),
                                    )
                                  ],
                                ),
                              ),
                            ],
                          )

                        ],
                      ):Column(
                        children: [
                          sb(10),
                          Center(child: Image.asset(ImagePathConstant.lock, height: 100)),
                          RichText(
                            text: TextSpan(
                              children: [
                                _textSpan(context, 'ensureYour', StringConstant.ensureYour),
                                _textSpan(context, 'age18Plus', StringConstant.age18Plus, bold: true),
                                _textSpan(context, 'notFrom', StringConstant.notFrom),
                                _textSpan(context, 'restrictedState', StringConstant.restrictedState, bold: true),
                              ],
                            ),
                          ),
                          sb(15),
                          Center(child: Image.asset(ImagePathConstant.verifyDivide)),
                          sb(15),
                          Card(
                            color: aadharStatus=="InReview" ?textFieldBorderColor:white, elevation: 5,
                            child: Padding(padding: const EdgeInsets.all(15.0),
                              child: aadharStatus=="InReview"?Text("Your Aadhar card has been submitted for verification and is currently under review.",style: TextThemeFile.black16SemiBold(context),):Column(
                                children: [
                                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          Container(
                                            decoration: BoxDecoration(
                                              color: activeText.withOpacity(.2),
                                              borderRadius: BorderRadius.circular(6),
                                            ),
                                            padding: const EdgeInsets.all(8.0),
                                            child: SvgPicture.asset(ImagePathConstant.verifyIcon),
                                          ),
                                          sbw(10),
                                          Column(crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(LocalizationService().getString('step1', StringConstant.step1),
                                                style: TextThemeFile.activeText11Poppins(context),
                                              ),
                                              Text(
                                                state is AadhaarVerifiedState
                                                    ? LocalizationService().getString('detailsEntered',
                                                    StringConstant.detailsEntered)
                                                    : LocalizationService().getString('enterYourDetails',
                                                    StringConstant.enterYourDetails),
                                                style: TextThemeFile.black12Bold(context),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      state is AadhaarVerifiedState ? Image.asset(ImagePathConstant.check) : Container(),
                                    ],
                                  ),
                                  if (state is! AadhaarVerifiedState)
                                    Column(
                                      children: [
                                        sb(20),
                                        //performOCR
                                        GestureDetector(
                                          onTap: () => _openBottomSheet(context,
                                              context.read<VerifyDetailsCubit>()),
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 16.0, vertical: 12.0),
                                            decoration: BoxDecoration(
                                              border: Border.all(color: activeText),
                                              borderRadius: BorderRadius.circular(8.0),
                                            ),
                                            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text(selectedOption),
                                                const Icon(Icons.keyboard_arrow_down),
                                              ],
                                            ),
                                          ),
                                        ),
                                        sb(20),
                                        if (showTextField && selectedOption != "Verify with DigiLocker")
                                          CustomerTextField(
                                            hintText: LocalizationService().getString(
                                                'enterAadhaarNumber', StringConstant.enterAadhaarNumber),
                                            controller: aadhaarNumber,
                                            height: 50,
                                            keyboardType: TextInputType.number,
                                            inputFormatters: <TextInputFormatter>[
                                              FilteringTextInputFormatter.allow(
                                                  RegExp(r'[0-9]')),
                                              FilteringTextInputFormatter.digitsOnly
                                            ],
                                            maxLength: 12,
                                            onChanged: (String? value) {
                                              //update aadhaar with number
                                              context.read<VerifyDetailsCubit>().updateAadhaarNumber(value!);
                                            },
                                          ),
                                        if (!showTextField)
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text("Upload Your Aadhaar",style: TextThemeFile.black14SemiBoldPoppinsFixed(context),),
                                              Row(mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  Expanded(
                                                    child: Column(
                                                      crossAxisAlignment: CrossAxisAlignment.center,
                                                      children: [
                                                        GestureDetector(
                                                          onTap: () => _openUploadBottomSheet(context, isFrontImage: true),
                                                          child: Card(
                                                            color: white,
                                                            child: Padding(
                                                              padding: const EdgeInsets.all(12.0),
                                                              child: Column(
                                                                children: [
                                                                  frontImageFile != null
                                                                      ? Image.file(frontImageFile!, width: 50, height: 50)
                                                                      : const Icon(Icons.cloud_upload_outlined),
                                                                  Text("Front Image", style: TextThemeFile.black12BoldPoppins(context),textAlign: TextAlign.center),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        // if (frontImageError != null)
                                                        //   Padding(
                                                        //     padding: const EdgeInsets.only(top: 4.0),
                                                        //     child: Text(frontImageError!, style:TextThemeFile.red10(context),textAlign: TextAlign.center,),
                                                        //   ),
                                                      ],
                                                    ),
                                                  ),
                                                  sbw(15),
                                                  Expanded(
                                                    child: Column(
                                                      crossAxisAlignment: CrossAxisAlignment.center,
                                                      children: [
                                                        GestureDetector(
                                                          onTap: () => _openUploadBottomSheet(context, isFrontImage: false),
                                                          child: Card(
                                                            color: white,
                                                            child: Padding(
                                                              padding: const EdgeInsets.all(12.0),
                                                              child: Column(
                                                                children: [
                                                                  backImageFile != null
                                                                      ? Image.file(backImageFile!, width: 50, height: 50)
                                                                      : const Icon(Icons.cloud_upload_outlined),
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

                                                  // GestureDetector(
                                                  //   onTap: () {
                                                  //     if(options.isNotEmpty){
                                                  //       //open bottom sheet option selection upload image front
                                                  //       _openUploadBottomSheet(context, isFrontImage: true);
                                                  //     }else{
                                                  //       showTopSnackBar(context, StringConstant.verificationServicesDown, errorToast);
                                                  //     }
                                                  //
                                                  //   },
                                                  //   child: Card(color: white,
                                                  //     child: Padding(
                                                  //       padding: const EdgeInsets.all(12.0),
                                                  //       child: Column(
                                                  //         children: [
                                                  //           frontImageFile != null
                                                  //               ? Image.file(frontImageFile!, width: 50, height: 50)
                                                  //               : const Icon(Icons.cloud_upload_outlined),
                                                  //           Text("Front Image", style: TextThemeFile.black12BoldPoppins(context)),
                                                  //         ],
                                                  //       ),
                                                  //     ),
                                                  //   ),
                                                  // ),
                                                  // sbw(10),
                                                  // GestureDetector(
                                                  //   onTap: () {
                                                  //     if(options.isNotEmpty){
                                                  //       //open bottom sheet option selection upload image back
                                                  //       _openUploadBottomSheet(context, isFrontImage: false);
                                                  //     }else{
                                                  //       showTopSnackBar(context, StringConstant.verificationServicesDown, errorToast);
                                                  //     }
                                                  //   },
                                                  //   child: Card(
                                                  //     color: white,
                                                  //     child: Padding(
                                                  //       padding: const EdgeInsets.all(12.0),
                                                  //       child: Column(
                                                  //         children: [
                                                  //           backImageFile != null
                                                  //               ? Image.file(backImageFile!, width: 50, height: 50)
                                                  //               : const Icon(Icons.cloud_upload_outlined),
                                                  //           Text("Back Image", style: TextThemeFile.black12BoldPoppins(context)),
                                                  //         ],
                                                  //       ),
                                                  //     ),
                                                  //   ),
                                                  // ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        sb(20),
                                        CustomButton(title: buttonText,
                                          onPress: isButtonActive || !showTextField
                                              ? () {
                                            if (showTextField) {
                                              if(selectedOption=="Aadhaar Via OTP"){
                                                context.read<VerifyDetailsCubit>().verifyAadhaarNumber(aadhaarNumber.text);
                                              }else if(selectedOption=="Verify with DigiLocker"){
                                                // callNextScreenThen(context, AppRoute.digitalLockerWebView, ((then){
                                                //   if(then != null){
                                                //     print('back sucess');
                                                //   }else{
                                                //     context.read<VerifyDetailsCubit>().updateAadhaarNumber(aadhaarNumber.text);
                                                //   }
                                                // }),argument: {'webUri':'https://digilocker.meripehchaan.gov.in/public/oauth2/1/authorize?response_type=code&client_id=DRF0B02819&state=oidc_flow&code_challenge_method=S256&redirect_uri=https://api.mylegend11.in/kyc/webhook&code_challenge=tFdSH7QQCG5CeYGYbYNZFGdZEcBwf3q9F9e4KvBCFYg&acr=aadhaar'});
                                                context.read<VerifyDetailsCubit>().getDigitalLockerWebView();
                                              }
                                            } else if(frontImageFile?.path =="" || frontImageFile?.path ==null && backImageFile?.path =="" ||backImageFile?.path ==null ) {
                                              showTopSnackBar(context, "Upload Aadhaar images", warnToast);
                                            } else{
                                              //
                                           //  if( frontImageError==null&&backImageError==null){
                                               //upload aadhaar images api calling
                                               context.read<VerifyDetailsCubit>()
                                                   .uploadAadhaarCard(frontImageFile?.path ??"",backImageFile?.path ??"");
                                             // } else{
                                             //   showTopSnackBar(context, "Aadhaar is not valid. Please upload again.", errorToast);
                                             // }

                                            }
                                          } : null,
                                          bgColor: isButtonActive || !showTextField ? green : activeText.withOpacity(.1),
                                          borderRadius: 8,
                                          textStyle: isButtonActive || !showTextField
                                              ? TextThemeFile.white12BoldPoppins(context)
                                              : TextThemeFile.activeText14MediumPoppins(context),
                                          padding: const EdgeInsets.all(12),
                                          borderColor: activeText,
                                        ),
                                        sb(20),
                                        Row(crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              LocalizationService().getString('noteVerify', StringConstant.noteVerify),
                                              style: TextThemeFile.black12Bold(context),
                                            ),
                                            Flexible(
                                              child: Text(
                                                LocalizationService().getString('noteDetails', StringConstant.noteDetails),
                                                style: TextThemeFile.activeText11Poppins(context),
                                                softWrap: true,
                                              ),
                                            ),
                                          ],
                                        ),
                                        sb(10),
                                      ],
                                    ),
                                ],
                              ),
                            ),
                          ),
                          sb(10),
                          Image.asset("assets/aadharInstruction.jpg"),
                          if(betaVersion != '')...[
                            Container(
                              color: lightRed.withOpacity(.6),
                              margin: const EdgeInsets.only(top: 10,bottom: 20),
                              padding: const EdgeInsets.all(16.0),
                              child: Text("*Note: $betaVersion",style: TextThemeFile.red13MediumPoppins(context),),
                            ),
                          ],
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
  //bottom sheet for selection verification option
  void _openBottomSheet(BuildContext context, VerifyDetailsCubit cubit) {

    showModalBottomSheet(
      context: context,
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(color: white,
            padding: const EdgeInsets.all(12),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  LocalizationService().getString('selectAnyOne', StringConstant.selectAnyOne),
                  style: TextThemeFile.blackBold20Kunnari(context),
                ),
                IconButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
          ),
          ...options.map((option) {
            return Column(
              children: [
                divider(),
                InkWell(
                  onTap:(){
                    cubit.selectOption(option);
                    Navigator.of(context).pop();
                  },
                  child: CustomListTile(
                    title: option,
                    widget: Radio<String>(
                      value: option,
                      groupValue: cubit.state is VerifyDetailsRadioButtonState
                          ? (cubit.state as VerifyDetailsRadioButtonState).option
                          : options.first,
                      onChanged: (value) {
                        cubit.selectOption(value!);
                        Navigator.of(context).pop();
                      },
                    ),
                  ),
                ),
                divider(),
              ],
            );
          }),
        ],
      ),
    );
  }
  //bottom sheet for upload option check and select
  // void _openUploadBottomSheet(BuildContext parentContext, {required bool isFrontImage}) {
  //   showModalBottomSheet(
  //     shape: RoundedRectangleBorder(
  //       borderRadius: BorderRadius.circular(8),
  //     ),
  //     context: parentContext,
  //     builder: (context) => Padding(
  //       padding: const EdgeInsets.all(16.0),
  //       child: StatefulBuilder(
  //         builder: (context, setState) {
  //           return Column(
  //             mainAxisSize: MainAxisSize.min,
  //             children: [
  //               sb(20),
  //               CustomButton(
  //                 titleWidget: Row(
  //                   mainAxisAlignment: MainAxisAlignment.center,
  //                   children: [
  //                     const Icon(Icons.camera_alt),
  //                     sbw(10),
  //                     Text("Open Camera", style: TextThemeFile.black14Regular(context)),
  //                   ],
  //                 ),
  //                 title: "",
  //                 onPress: () async {
  //                   File? imageFile = await AppUtils().pickImage(ImageSource.camera, context);
  //                   if (imageFile != null) {
  //                     setState(() {
  //                       if (isFrontImage) {
  //                         frontImageFile = imageFile;
  //                         isFrontImageSelected = true;
  //                       } else {
  //                         backImageFile = imageFile;
  //                         isBackImageSelected = true;
  //                       }
  //                       _checkButtonState();
  //                     });
  //
  //                     // **Call OCR validation**
  //                     performOCR(imageFile, isFrontImage: isFrontImage);
  //                   }
  //                   pop(context);
  //                 },
  //                 bgColor: activeText.withOpacity(.1),
  //                 borderRadius: 8,
  //                 textStyle: TextThemeFile.activeText14MediumPoppins(context),
  //                 padding: const EdgeInsets.all(12),
  //                 borderColor: activeText.withOpacity(.3),
  //               ),
  //               sb(20),
  //               CustomButton(
  //                 titleWidget: Row(
  //                   mainAxisAlignment: MainAxisAlignment.center,
  //                   children: [
  //                     const Icon(Icons.photo),
  //                     sbw(10),
  //                     Text("Upload from Gallery",
  //                         style: TextThemeFile.black14Regular(context)),
  //                   ],
  //                 ),
  //                 title: "",
  //                 onPress: () async {
  //                   File? imageFile = await AppUtils().pickImage(ImageSource.gallery, context);
  //                   if (imageFile != null) {
  //                     setState(() {
  //                       if (isFrontImage) {
  //                         frontImageFile = imageFile;
  //                         isFrontImageSelected = true;
  //                       } else {
  //                         backImageFile = imageFile;
  //                         isBackImageSelected = true;
  //                       }
  //                       _checkButtonState();
  //                     });
  //
  //                     // **Call OCR validation**
  //                     performOCR(imageFile, isFrontImage: isFrontImage);
  //                   }
  //                   pop(context);
  //                 },
  //                 bgColor: activeText.withOpacity(.1),
  //                 borderRadius: 8,
  //                 textStyle: TextThemeFile.activeText14MediumPoppins(context),
  //                 padding: const EdgeInsets.all(12),
  //                 borderColor: activeText.withOpacity(.3),
  //               ),
  //             ],
  //           );
  //         },
  //       ),
  //     ),
  //   );
  // }

  void _openUploadBottomSheet(BuildContext parentContext, {required bool isFrontImage}) {
    showModalBottomSheet(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      context: parentContext,
      builder: (context) => Padding(
        padding: const EdgeInsets.all(16.0),
        child: StatefulBuilder(
          builder: (context, setState) {
            return Column(mainAxisSize: MainAxisSize.min,
              children: [
                sb(20),
                CustomButton(
                  titleWidget: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.camera_alt),
                      sbw(10),
                      Text("Open Camera", style: TextThemeFile.black14Regular(context)),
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
                    if (imageFile != null) {
                      setState(() {
                        if (isFrontImage) {
                          frontImageFile = imageFile;
                          isFrontImageSelected = true;
                        } else {
                          backImageFile = imageFile;
                          isBackImageSelected = true;
                        }
                        _checkButtonState();
                      });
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
                    File? imageFile = await AppUtils().pickImage(ImageSource.gallery,context);
                    if (imageFile != null) {
                      setState(() {
                        if (isFrontImage) {
                          frontImageFile = imageFile;
                          isFrontImageSelected = true;
                        } else {
                          backImageFile = imageFile;
                          isBackImageSelected = true;
                        }
                        _checkButtonState();
                      });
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
          }
        ),
      ),
    );
  }
  // custom rich text
  TextSpan _textSpan(BuildContext context, String key, String defaultValue,
      {bool bold = false}) {
    return TextSpan(
      text: LocalizationService().getString(key, defaultValue),
      style: bold
          ? TextThemeFile.black12Bold(context)
          : TextThemeFile.activeText11Poppins(context),
    );
  }
  // Future<void> performOCR(File? image, {required bool isFrontImage}) async {
  //   if (image == null) return;
  //
  //   final textRecognizer = TextRecognizer(script: TextRecognitionScript.latin);
  //   final inputImage = InputImage.fromFile(image);
  //   final RecognizedText recognizedText = await textRecognizer.processImage(inputImage);
  //
  //   textRecognizer.close();
  //
  //   setState(() {
  //     String extractedText = recognizedText.text;
  //     bool isValid = _validateAadhaar(extractedText);
  //
  //     if (isFrontImage) {
  //       frontImageError = isValid ? null : "Aadhaar is not valid. Please upload again.";
  //     } else {
  //       backImageError = isValid ? null : "Aadhaar is not valid. Please upload again.";
  //     }
  //   });
  //
  //   // if (frontImageError == null && backImageError == null) {
  //   //   showTopSnackBar(context, "Valid Aadhaar Number Found", errorToast);
  //   // }
  // }
  //
  // bool _validateAadhaar(String text) {
  //   // Aadhaar number regex pattern (12 digits, no alphabets)
  //   final RegExp aadhaarRegex = RegExp(r'\b\d{4}\s\d{4}\s\d{4}\b');
  //   return aadhaarRegex.hasMatch(text);
  // }
}
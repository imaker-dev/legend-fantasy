import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Custom/camera_scanner_custom.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Utils/app_utils.dart';
import 'package:fantasy_app/bloc_files/verify_details/verify_details_cubit.dart';
import 'package:fantasy_app/main.dart';
//ignore: must_be_immutable
class VerifyPancard extends StatelessWidget {
    final bool isVerify;
     VerifyPancard({super.key, required this.isVerify});

  final panName = TextEditingController();
  final panNumber = TextEditingController();
  final dateOfBirth = TextEditingController();
  String date="";
  bool isSubmitEnable=false;
  bool isAttachment=false;

    bool isValidPAN(String panNumber) {
      // Define the PAN card regex pattern
      String pattern = r'^[A-Z]{5}[0-9]{4}[A-Z]{1}$';
      RegExp regExp = RegExp(pattern);
      // Return true if the PAN number matches the regex, otherwise false
      return regExp.hasMatch(panNumber);
    }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bodyBg,
      appBar: PreferredSize(
          preferredSize: const Size.fromHeight(52),
          child: GradientAppBar(title: LocalizationService().getString('verifyPanCard',StringConstant.verifyPanCard).toUpperCase(),
          )),
      body: BlocProvider(
        create: (context) => VerifyDetailsCubit(),
        child: BlocListener<VerifyDetailsCubit, VerifyDetailsState>(
          listener: (context, state) {
            //dob set state update
            if(state is PanCardDateOfBirthSet){
              dateOfBirth.text=state.dateOfBirth;
            }
            if(state is VerifySucessState){
              //success state isAttachment true false update
              if(isVerify){
                panName.text=state.verifyDetailModel.data?[0].panName??'';
                panNumber.text=state.verifyDetailModel.data?[0].panDetails?.pan??'';
                if(state.verifyDetailModel.data?[0].panImage?.isNotEmpty??false){
                  isAttachment=true;
                }else{
                  isAttachment=false;
                }
              }else{
                pop(context);
                showTopSnackBar(context,StringConstant.panCardUploadSuccess, sucessToast);
              }
            }
            if(state is VerifyErrorState){
              //throws error message
              showTopSnackBar(context,state.error, errorToast);
            }
          },
          child: BlocBuilder<VerifyDetailsCubit, VerifyDetailsState>(
            builder: (context, state) {
              DeveloperModeChecker.checkAndShowDialog(context);
              DeveloperModeChecker.closeDialog(context);
              //get verify status api calling
              if((state is VerifyDetailsInitial) && isVerify ){
                context.read<VerifyDetailsCubit>().getVerifyStatus();
              }
              return (state is VerifyLoadingState)
                  ? Center(child: showProgressBar())
                  : SingleChildScrollView(
                padding:const EdgeInsets.only(left: 16,right: 16),
                child: isVerify ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          sb(32),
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
                                Text(panName.text,
                                  style: TextThemeFile.black12NormalPoppins(context),
                                )
                              ],
                            ),
                          ),
                          sb(2),
                          Text(LocalizationService().getString('enterNamePan',StringConstant.enterNamePan),
                           style: TextThemeFile.activeText10Poppins(context),),
                          sb(15),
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
                                Text(LocalizationService().getString('pan',StringConstant.pan), style: TextThemeFile.activeText12MediumPoppins(context),
                                ),
                                sb(3),
                                if(panNumber.text.isNotEmpty && panNumber.text.length >= 10)Text(
                                  '${panNumber.text.substring(0,2)}*******${panNumber.text.substring(9)}',
                                  style: TextThemeFile.black12NormalPoppins(context),
                                )
                              ],
                            ),
                          ),
                          sb(2),
                          Text(LocalizationService().getString('enterPan10Digit',StringConstant.enterPan10Digit),style: TextThemeFile.activeText10Poppins(context),),
                          sb(15),
                          Row(
                            children: [
                              SvgPicture.asset(ImagePathConstant.attachmentClip),
                              sbw(5),
                              Text(LocalizationService().getString('panProof',StringConstant.panProof),
                                style: TextThemeFile.splashBgColor12MediumPoppins(context),
                              )
                            ],
                          ),
                          sb(10),
                          Container(
                            width: deviceWidth(context),
                            margin: const EdgeInsets.only(top: 23),
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(color: white,border: Border.all(color: myMatchCardBg,width: 1),
                                borderRadius: BorderRadius.circular(4)),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(LocalizationService().getString('important',StringConstant.important),
                                 style: TextThemeFile.black15SemiBoldPoppins(context),),
                                sb(5),
                                Text(LocalizationService().getString('cannotUnlinkedPan',StringConstant.cannotUnlinkedPan),
                                  style: TextThemeFile.black10PoppinsRegular(context),),
                                sb(5),
                                Text(LocalizationService().getString('getVerifyTime1Day',StringConstant.getVerifyTime1Day),
                                style: TextThemeFile.black10PoppinsRegular(context),)
                              ],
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
                        ],
                      )
                    : Column(crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin:const EdgeInsets.fromLTRB(0, 23, 0, 23),
                      padding:const EdgeInsets.fromLTRB(4, 7, 4, 7),
                      decoration: BoxDecoration(
                        color: myMatchCardBg,
                        borderRadius: BorderRadius.circular(8)
                      ),
                      child: Row(
                        children: [
                          Container(
                            margin:const EdgeInsets.only(right: 13),
                            padding: const EdgeInsets.fromLTRB(7, 10, 7, 10),
                            decoration: BoxDecoration(
                              color: white,
                              borderRadius: BorderRadius.circular(8)
                            ),
                            child: SvgPicture.asset(ImagePathConstant.verifyPanSvg)
                          ),
                          RichText(text: TextSpan(children: [
                            TextSpan(
                              text:LocalizationService().getString('enterPanDetailsOf',StringConstant.enterPanDetailsOf),
                              style: TextThemeFile.dividerGradient12MediumPoppins(context)
                            ),
                            TextSpan(
                              text: userName,
                              style: TextThemeFile.dividerGradient12BoldPoppins(context)
                            ),
                          ]))
                        ],
                      ),
                    ),
                    Text(LocalizationService().getString('enterFullNameAsPan',StringConstant.enterFullNameAsPan),
                     style: TextThemeFile.black10PoppinsRegular(context),),
                    sb(2),
                    TextFormField(
                      controller: panName,
                      readOnly: isVerify,
                      decoration: InputDecoration(
                          counterText: "",
                          enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8.0),
                              borderSide: const BorderSide(
                                color: textFieldBorderColor,
                              )),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8.0),
                              borderSide: const BorderSide(
                                color: myMatchCardBg,
                              )),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.0),
                            borderSide: const BorderSide(
                              color: splashBgColor,
                            ),
                          ),
                          hintText:LocalizationService().getString('name',StringConstant.name), 
                          hintStyle: TextThemeFile.activeText14Poppins(context),
                          filled: true,
                          fillColor: white),
                    ),
                    sb(15),
                    Text(LocalizationService().getString('enterPan10Digit',StringConstant.enterPan10Digit),
                     style: TextThemeFile.black10PoppinsRegular(context),),
                    sb(2),
                    TextFormField(
                      controller: panNumber,
                      readOnly: isVerify,
                      maxLength: 10,
                      inputFormatters: [
                         UpperCaseTextFormatter(), // Custom formatter for uppercase
                      ],
                      decoration: InputDecoration(
                          counterText: "",
                          enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8.0),
                              borderSide: const BorderSide(
                                color: textFieldBorderColor,
                              )),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8.0),
                              borderSide: const BorderSide(
                                color: myMatchCardBg,
                              )),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.0),
                            borderSide: const BorderSide(
                              color: splashBgColor,
                            ),
                          ),
                          hintText:LocalizationService().getString('pan',StringConstant.pan),
                          hintStyle: const TextStyle(
                              color: hintTextColor,
                              fontSize: 14,
                              fontFamily: StringConstant.poppins),
                          filled: true,
                          fillColor: white),

                    ),
                    sb(15),
                   if(!isVerify) ...[
                     GestureDetector(
                       onTap: (){
                         if(panName.text.isEmpty){
                           showTopSnackBar(context,StringConstant.enterPanCardName , errorToast);
                         }else if(panNumber.text.isEmpty){
                           showTopSnackBar(context,StringConstant.enterPanCardNumber , errorToast);
                         }else if(panNumber.text.length < 10 || !isValidPAN(panNumber.text)){
                           showTopSnackBar(context,StringConstant.enterValidPanCardNumber , errorToast);
                         }else{
                           _openUploadBottomSheet(context);
                         }
                       },
                       child: Container(
                         alignment: Alignment.center,
                         padding: const EdgeInsets.only(top: 13,bottom: 13),
                         decoration: BoxDecoration(
                             color:green,
                             borderRadius: BorderRadius.circular(8),
                             border: Border.all(color: verifyButtonBorder,width: 1)
                         ),
                         child: Text( LocalizationService().getString('uploadProof',StringConstant.uploadProof),
                           style: TextThemeFile.white14SemiBoldPoppins(context),),
                       ),
                     ),
                   ],
                    Container(
                      width: deviceWidth(context),
                      margin: const EdgeInsets.only(top: 23),
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(color: white,border: Border.all(color: myMatchCardBg,width: 1),
                          borderRadius: BorderRadius.circular(4)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(LocalizationService().getString('important',StringConstant.important),
                            style: TextThemeFile.black15SemiBoldPoppins(context),),
                          sb(5),
                          Text(LocalizationService().getString('cannotUnlinkedPan',StringConstant.cannotUnlinkedPan),
                           style: TextThemeFile.black10PoppinsRegular(context),),
                          sb(5),
                          Text(LocalizationService().getString('getVerifyTime1Day',StringConstant.getVerifyTime1Day),
                            style: TextThemeFile.black10PoppinsRegular(context),)
                        ],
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
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

    void _openUploadBottomSheet(BuildContext parentContext) {
      showModalBottomSheet(
        backgroundColor: white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        isScrollControlled:true ,
        context: parentContext,
        builder: (context) => Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              sb(20),
              Image.asset(ImagePathConstant.panDummyImage,height: 80,width: 80,),
              sb(20),
              CustomButton(
                titleWidget: Row(mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.camera_alt),
                    sbw(10),
                    Text(LocalizationService().getString('openCamera',StringConstant.openCamera),
                        style: TextThemeFile.black14Regular(context))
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
                  // await AppUtils().pickImage(ImageSource.camera,context);
                  if(imageFile?.path != '' && imageFile?.path != null){
                    Map<String,String> formData={'panNumber':panNumber.text,'panName':panName.text,'panDOB':dateOfBirth.text};
                    parentContext.read<VerifyDetailsCubit>().uploadPanCardImageWithDetails(imageFile?.path??'',formData);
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
                titleWidget: Row(mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.photo),
                    sbw(10),
                    Text(LocalizationService().getString('openGallery',StringConstant.openGallery),
                        style: TextThemeFile.black14Regular(context))
                  ],
                ),
                title: "",
                onPress: () async {
                  File? imageFile =
                  await AppUtils().pickImage(ImageSource.gallery,context);
                  if(imageFile?.path != '' && imageFile?.path != null){
                    Map<String,String> formData={'panNumber':panNumber.text,'panName':panName.text,'panDOB':dateOfBirth.text};
                    parentContext.read<VerifyDetailsCubit>().uploadPanCardImageWithDetails(imageFile?.path??'',formData);
                  }
                  pop(context);
                },
                bgColor: activeText.withOpacity(.1),
                borderRadius: 8,
                textStyle: TextThemeFile.activeText14MediumPoppins(context),
                padding: const EdgeInsets.all(12),
                borderColor: activeText.withOpacity(.3),
              ),
              // sb(20),
              // CustomButton(
              //   titleWidget: Row(
              //     mainAxisAlignment: MainAxisAlignment.center,
              //     children: [
              //       const Icon(Icons.upload_file_rounded),
              //       sbw(10),
              //       Text(LocalizationService().getString('uploadPdf',StringConstant.uploadPdf),
              //         style: TextThemeFile.black14Regular(context),
              //         textAlign: TextAlign.start,
              //       )
              //     ],
              //   ),
              //   title: "",
              //   onPress: () async {
              //     // Trigger file picker to select a PDF file
              //     FilePickerResult? result = await FilePicker.platform.pickFiles(
              //       type: FileType.custom,
              //       allowedExtensions: ['pdf'],
              //     );
              //     if (result != null) {
              //       // Get the selected file
              //       File pdfFile = File(result.files.single.path!);
              //       if(pdfFile.path != ''){
              //          Map<String,String> formData={'panNumber':panNumber.text,'panName':panName.text,'panDOB':dateOfBirth.text};
              //         parentContext.read<VerifyDetailsCubit>().uploadPanCardImageWithDetails(pdfFile.path,formData);
              //       }
              //       pop(context);
              //     }
              //   },
              //   bgColor: activeText.withOpacity(.1),
              //   borderRadius: 8,
              //   textStyle: TextThemeFile.activeText14MediumPoppins(context),
              //   padding: const EdgeInsets.all(12),
              //   borderColor: activeText.withOpacity(.3),
              // ),
              sb(20),
              Container(
                padding: const EdgeInsets.all(12),
                color: myMatchCardBg,
                child: RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                          text: LocalizationService().getString('noteVerify', StringConstant.noteVerify),
                          style: TextThemeFile.textRed14Bold(context)),
                      TextSpan(
                        text: LocalizationService().getString("noteDetails", StringConstant.noteDetails),
                        style: TextThemeFile.textRed14(context),
                      ),
                    ],
                  ),
                ),
              ),
            ])),
      );
    }
}



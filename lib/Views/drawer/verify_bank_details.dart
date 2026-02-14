import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/verify_detail_model.dart';
import 'package:fantasy_app/Utils/app_utils.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/bloc_files/verify_details/verify_details_cubit.dart';
import 'package:fantasy_app/main.dart';
import 'package:path/path.dart' as path;

class VerifyBankDetails extends StatefulWidget {
  final bool isVerify;
  const VerifyBankDetails({super.key, required this.isVerify});

  @override
  State<VerifyBankDetails> createState() => _VerifyBankDetailsState();
}

class _VerifyBankDetailsState extends State<VerifyBankDetails> {
  bool isEditing = false;
  TextEditingController accountController = TextEditingController();
  TextEditingController accountConfirmController = TextEditingController();
  TextEditingController ifscController = TextEditingController();
  TextEditingController bankNameController = TextEditingController();
  TextEditingController branchNameController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  File? bankProofFile;
 final FocusNode _focusNode = FocusNode();
  bool ifscFocus=false;
  bool isValidToSubmit=false;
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
  void initState()  {
    DeveloperModeChecker.checkAndShowDialog(context);
    DeveloperModeChecker.closeDialog(context);
    // TODO: implement initState
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => VerifyDetailsCubit(),
      child: BlocListener<VerifyDetailsCubit, VerifyDetailsState>(
        listener: (context, state) {
          if (state is VerifyErrorState) {
            showTopSnackBar(context, state.error, errorToast);
          }
          if (state is VerifySucessState) {
            if(widget.isVerify){
              verifyDetailModel=state.verifyDetailModel;
            }else{
              showTopSnackBar(
                  context, state.verifyDetailModel.message ?? '', sucessToast);
              pop(context);
            }
          }
          if (state is VerifyIFSCBankDetails) {
            ifscFocus=true;
            bankNameController.text=state.verifyDetailModel.data?[0].bankName??'';
            branchNameController.text=state.verifyDetailModel.data?[0].bankBranch??'';
            stateController.text=state.verifyDetailModel.data?[0].bankState??'';
          }
        },
        child: BlocBuilder<VerifyDetailsCubit, VerifyDetailsState>(
          builder: (context, state) {
            if((state is VerifyDetailsInitial) && widget.isVerify){
              context.read<VerifyDetailsCubit>().getVerifyStatus();
            }
            return Scaffold(
                backgroundColor: bodyBg,
                appBar: PreferredSize(
                  preferredSize: const Size.fromHeight(60),
                  child: GradientAppBar(
                    title:LocalizationService().getString('verifyBankAccount',StringConstant.verifyBankAccount).toUpperCase(),
                  ),
                ),
                body: LayoutBuilder(builder:
                    (BuildContext context, BoxConstraints constraints) {
                  return SingleChildScrollView(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                        //minWidth: constraints.maxWidth,
                      ),
                      child: IntrinsicHeight(
                        child: Stack(
                          children: [
                            if(widget.isVerify)...[
                              Column(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.fromLTRB(
                                        15.0, 15, 15, 0),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        sb(15),
                                        Text(  LocalizationService().getString('enterBankAccount',StringConstant.enterBankAccount),
                                          style: TextThemeFile.black10PoppinsRegular(context),
                                        ),
                                        sb(2),
                                        Container(
                                          width: deviceWidth(context),
                                          padding: const EdgeInsets.only(
                                              left: 10, top: 7, bottom: 9),
                                          decoration: BoxDecoration(
                                              border: Border.all(
                                                  color: arrowBackground, width: 1),
                                              borderRadius: BorderRadius.circular(8),
                                              color: white),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(  LocalizationService().getString('accountNumber',StringConstant.accountNumber),
                                                style: TextThemeFile.activeText12MediumPoppins(context),
                                              ),
                                              sb(3),
                                              Text(
                                                maskBankACNumber(verifyDetailModel?.data?.first.bankACNumber.toString()??''),
                                                style: TextThemeFile.black12NormalPoppins(context),
                                              )
                                            ],
                                          ),
                                        ),
                                        sb(15),
                                        Text(  LocalizationService().getString('enter11DigitIfscCode',StringConstant.enter11DigitIfscCode),
                                          style: TextThemeFile.black10PoppinsRegular(context),
                                        ),
                                        sb(2),
                                        Container(
                                          width: deviceWidth(context),
                                          padding: const EdgeInsets.only(
                                              left: 10, top: 7, bottom: 9),
                                          decoration: BoxDecoration(
                                              border: Border.all(
                                                  color: arrowBackground, width: 1),
                                              borderRadius: BorderRadius.circular(8),
                                              color: white),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(LocalizationService().getString('ifscCode',StringConstant.ifscCode),
                                                style: TextThemeFile.activeText12MediumPoppins(context),
                                              ),
                                              sb(3),
                                              Text(
                                                verifyDetailModel?.data?.first.ifscCode??'',
                                                style: TextThemeFile.black12NormalPoppins(context),
                                              )
                                            ],
                                          ),
                                        ),
                                        sb(15),
                                        Text( LocalizationService().getString('yourBankName',StringConstant.yourBankName),
                                          style: TextThemeFile.black10PoppinsRegular(context),
                                        ),
                                        sb(2),
                                        Container(
                                          width: deviceWidth(context),
                                          padding: const EdgeInsets.only(
                                              left: 10, top: 7, bottom: 9),
                                          decoration: BoxDecoration(
                                              border: Border.all(
                                                  color: arrowBackground, width: 1),
                                              borderRadius: BorderRadius.circular(8),
                                              color: white),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text( LocalizationService().getString('bankName',StringConstant.bankName),
                                                style: TextThemeFile.activeText12MediumPoppins(context),
                                              ),
                                              sb(3),
                                              Text(
                                                verifyDetailModel?.data?.first.bankName??'',
                                                style: TextThemeFile.black12NormalPoppins(context),
                                              )
                                            ],
                                          ),
                                        ),
                                        sb(15),
                                        Text(  LocalizationService().getString('yourBranchName',StringConstant.yourBranchName),
                                          style: TextThemeFile.black10PoppinsRegular(context),
                                        ),
                                        sb(2),
                                        Container(
                                          width: deviceWidth(context),
                                          padding: const EdgeInsets.only(
                                              left: 10, top: 7, bottom: 9),
                                          decoration: BoxDecoration(
                                              border: Border.all(
                                                  color: arrowBackground, width: 1),
                                              borderRadius: BorderRadius.circular(8),
                                              color: white),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(  LocalizationService().getString('branchName',StringConstant.branchName),
                                                style: TextThemeFile.activeText12MediumPoppins(context),
                                              ),
                                              sb(3),
                                              Text(
                                                verifyDetailModel?.data?.first.bankBranch??'',
                                                style: TextThemeFile.black12NormalPoppins(context),
                                              )
                                            ],
                                          ),
                                        ),
                                        sb(15),
                                        Container(
                                          width: deviceWidth(context),
                                          padding: const EdgeInsets.only(
                                              left: 10, top: 7, bottom: 9),
                                          decoration: BoxDecoration(
                                              border: Border.all(
                                                  color: arrowBackground,
                                                  width: 1),
                                              borderRadius: BorderRadius.circular(8),
                                              color: white),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(LocalizationService().getString('state',StringConstant.state),
                                                style: TextThemeFile.activeText12MediumPoppins(context),
                                              ),
                                              sb(3),
                                              Text(
                                                verifyDetailModel?.data?.first.bankState??'',
                                                style: TextThemeFile.black12NormalPoppins(context),
                                              )
                                            ],
                                          ),
                                        ),
                                        sb(15),
                                        Row(
                                          children: [
                                            SvgPicture.asset(ImagePathConstant.attachmentClip),
                                            sbw(5),
                                            Text(  LocalizationService().getString('bankProof',StringConstant.bankProof),
                                              style: TextThemeFile.splashBgColor12MediumPoppins(context),
                                            )
                                          ],
                                        ),
                                        sb(23),
                                       /* Container(
                                          width: deviceWidth(context),
                                          padding: const EdgeInsets.only(
                                              left: 13,
                                              right: 13,
                                              top: 14,
                                              bottom: 14),
                                          decoration: BoxDecoration(
                                              color: arrowBackground,
                                              borderRadius:
                                                  BorderRadius.circular(8)),
                                          child: Row(
                                            children: [
                                              Expanded(
                                                  child: Text(
                                                'Want to change your ank account?',
                                                style: TextThemeFile
                                                    .splashBgColor12MediumPoppins(
                                                        context),
                                              )),
                                              InkWell(
                                                onTap: () {},
                                                overlayColor: WidgetStateColor
                                                    .transparent,
                                                child: Container(
                                                  padding: const EdgeInsets.fromLTRB(
                                                      15, 4, 15, 4),
                                                  decoration: BoxDecoration(
                                                      color: white,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              2)),
                                                  child: Text(
                                                    'Unlink'.toUpperCase(),
                                                    style: TextThemeFile
                                                        .splashBgColor10MediumPoppins(
                                                            context),
                                                  ),
                                                ),
                                              )
                                            ],
                                          ),
                                        )*/
                                      ],
                                    ),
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
                            ]
                            else...[
                              Column(
                                children: [
                                  Padding(
                                    padding:
                                    const EdgeInsets.fromLTRB(15.0, 15, 15, 0),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.all(5),
                                          decoration: BoxDecoration(
                                            color: lightRed,
                                            border: Border.all(
                                              color: borderGradient1,
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: ListTile(
                                            leading: CircleAvatar(
                                                radius: 25, backgroundColor:
                                                white.withOpacity(.5),
                                                child: SvgPicture.asset(
                                                    ImagePathConstant.bank, height: 25)),
                                            title: Text(LocalizationService().getString('enterBankDetailsOf',StringConstant.enterBankDetailsOf),
                                                style: TextThemeFile.black11PoppinsRegular(context)),
                                            subtitle: Text(fullName??userName??'',
                                                style: TextThemeFile.black14SemiBoldPoppins(context)),
                                          ),
                                        ),
                                        sb(15),
                                        Text(LocalizationService().getString('enterBankAccount',StringConstant.enterBankAccount),
                                          style: TextThemeFile.black10PoppinsRegular(context),
                                        ),
                                        sb(2),
                                        TextFormField(
                                          controller: accountController,
                                          readOnly: widget.isVerify,
                                          decoration: InputDecoration(
                                              counterText: "",
                                              enabledBorder: OutlineInputBorder(
                                                  borderRadius:
                                                  BorderRadius.circular(8.0),
                                                  borderSide: const BorderSide(
                                                    color: textFieldBorderColor,
                                                  )),
                                              border: OutlineInputBorder(
                                                  borderRadius:
                                                  BorderRadius.circular(8.0),
                                                  borderSide: const BorderSide(
                                                    color: myMatchCardBg,
                                                  )),
                                              focusedBorder: OutlineInputBorder(
                                                borderRadius:
                                                BorderRadius.circular(8.0),
                                                borderSide: const BorderSide(
                                                  color: splashBgColor,
                                                ),
                                              ),
                                              hintText: LocalizationService().getString('accountNumber',StringConstant.accountNumber),
                                              hintStyle: const TextStyle(
                                                  color: hintTextColor,
                                                  fontSize: 14,
                                                  fontFamily: StringConstant.poppins),
                                              filled: true,
                                              fillColor: white),
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp(r'[0-9]')),
                                          ],
                                          maxLength: 32,
                                          keyboardType: TextInputType.number,
                                        ),
                                        sb(10),
                                        Text(LocalizationService().getString('confirmBankAccount',StringConstant.confirmBankAccount),
                                          style: TextThemeFile.black10PoppinsRegular(context),
                                        ),
                                        sb(2),
                                        TextFormField(
                                          controller: accountConfirmController,
                                          readOnly: widget.isVerify,
                                          decoration: InputDecoration(
                                              counterText: "",
                                              enabledBorder: OutlineInputBorder(
                                                  borderRadius:
                                                  BorderRadius.circular(8.0),
                                                  borderSide: const BorderSide(
                                                    color: textFieldBorderColor,
                                                  )),
                                              border: OutlineInputBorder(
                                                  borderRadius:
                                                  BorderRadius.circular(8.0),
                                                  borderSide: const BorderSide(
                                                    color: myMatchCardBg,
                                                  )),
                                              focusedBorder: OutlineInputBorder(
                                                borderRadius:
                                                BorderRadius.circular(8.0),
                                                borderSide: const BorderSide(
                                                  color: splashBgColor,
                                                ),
                                              ),
                                              hintText:LocalizationService().getString('retypeAccountNumber',StringConstant.retypeAccountNumber),
                                              hintStyle: const TextStyle(
                                                  color: hintTextColor,
                                                  fontSize: 14,
                                                  fontFamily: StringConstant.poppins),
                                              filled: true,
                                              fillColor: white),
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp(r'[0-9]')),
                                          ],
                                          maxLength: 32,
                                          keyboardType: TextInputType.number,
                                        ),
                                        sb(10),
                                        Text(LocalizationService().getString('enterIfsc',StringConstant.enterIfsc),
                                          style: TextThemeFile.black10PoppinsRegular(context),
                                        ),
                                        sb(2),
                                        TextFormField(
                                          controller: ifscController,
                                          focusNode: _focusNode,
                                          readOnly: widget.isVerify,
                                          decoration: InputDecoration(
                                              counterText: "",
                                              enabledBorder: OutlineInputBorder(
                                                  borderRadius:
                                                  BorderRadius.circular(8.0),
                                                  borderSide: const BorderSide(
                                                    color: textFieldBorderColor,
                                                  )),
                                              border: OutlineInputBorder(
                                                  borderRadius:
                                                  BorderRadius.circular(8.0),
                                                  borderSide: const BorderSide(
                                                    color: myMatchCardBg,
                                                  )),
                                              focusedBorder: OutlineInputBorder(
                                                borderRadius:
                                                BorderRadius.circular(8.0),
                                                borderSide: const BorderSide(
                                                  color: splashBgColor,
                                                ),
                                              ),
                                              hintText:LocalizationService().getString('ifscCode',StringConstant.ifscCode),
                                              hintStyle: const TextStyle(
                                                  color: hintTextColor,
                                                  fontSize: 14,
                                                  fontFamily: StringConstant.poppins),
                                              filled: true,
                                              fillColor: white),
                                          onChanged: (String? v){
                                            if(v?.isNotEmpty??false){
                                              context
                                                  .read<VerifyDetailsCubit>()
                                                  .getBankDetailsThroughIFSC(
                                                  ifscController.text);
                                            }
                                          },
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp(r'[a-zA-Z0-9]')),
                                            //UpperCaseTextFormatter()
                                          ],
                                          maxLength: 16,
                                        ),
                                        sb(10),
                                        if(ifscFocus || widget.isVerify)...[
                                          Text(LocalizationService().getString('yourBankName',StringConstant.yourBankName),
                                            style: TextThemeFile.black10PoppinsRegular(context),
                                          ),
                                          sb(2),
                                          TextFormField(
                                            readOnly: true,
                                            controller: bankNameController,
                                            decoration: InputDecoration(
                                                counterText: "",
                                                enabledBorder: OutlineInputBorder(
                                                    borderRadius:
                                                    BorderRadius.circular(8.0),
                                                    borderSide: const BorderSide(
                                                      color: textFieldBorderColor,
                                                    )),
                                                border: OutlineInputBorder(
                                                    borderRadius:
                                                    BorderRadius.circular(8.0),
                                                    borderSide: const BorderSide(
                                                      color: myMatchCardBg,
                                                    )),
                                                focusedBorder: OutlineInputBorder(
                                                  borderRadius:
                                                  BorderRadius.circular(8.0),
                                                  borderSide: const BorderSide(
                                                    color: splashBgColor,
                                                  ),
                                                ),
                                                hintText:LocalizationService().getString('bankName',StringConstant.bankName),
                                                hintStyle: const TextStyle(
                                                    color: hintTextColor,
                                                    fontSize: 14,
                                                    fontFamily: StringConstant.poppins),
                                                filled: true,
                                                fillColor: white),
                                            inputFormatters: [
                                              FilteringTextInputFormatter.allow(
                                                  RegExp(r'[a-zA-Z0-9]')),
                                              //UpperCaseTextFormatter()
                                            ],
                                            maxLength: 16,
                                          ),
                                          sb(10),
                                          Text( LocalizationService().getString('yourBranchName',StringConstant.yourBranchName),
                                            style: TextThemeFile.black10PoppinsRegular(
                                                context),
                                          ),
                                          sb(2),
                                          TextFormField(
                                            readOnly: true,
                                            controller: branchNameController,
                                            decoration: InputDecoration(
                                                counterText: "",
                                                enabledBorder: OutlineInputBorder(
                                                    borderRadius:
                                                    BorderRadius.circular(8.0),
                                                    borderSide: const BorderSide(
                                                      color: textFieldBorderColor,
                                                    )),
                                                border: OutlineInputBorder(
                                                    borderRadius:
                                                    BorderRadius.circular(8.0),
                                                    borderSide: const BorderSide(
                                                      color: myMatchCardBg,
                                                    )),
                                                focusedBorder: OutlineInputBorder(
                                                  borderRadius:
                                                  BorderRadius.circular(8.0),
                                                  borderSide: const BorderSide(
                                                    color: splashBgColor,
                                                  ),
                                                ),
                                                hintText: LocalizationService().getString('branchName',StringConstant.branchName),
                                                hintStyle: const TextStyle(
                                                    color: hintTextColor,
                                                    fontSize: 14,
                                                    fontFamily: StringConstant.poppins),
                                                filled: true,
                                                fillColor: white),
                                            inputFormatters: [
                                              FilteringTextInputFormatter.allow(
                                                  RegExp(r'[a-zA-Z0-9]')),
                                              //UpperCaseTextFormatter()
                                            ],
                                            maxLength: 16,
                                          ),
                                          sb(10),
                                          Text( LocalizationService().getString('state',StringConstant.state),
                                            style: TextThemeFile.black10PoppinsRegular(
                                                context),
                                          ),
                                          sb(2),
                                          TextFormField(
                                            readOnly: true,
                                            controller: stateController,
                                            decoration: InputDecoration(
                                                counterText: "",
                                                enabledBorder: OutlineInputBorder(
                                                    borderRadius:
                                                    BorderRadius.circular(8.0),
                                                    borderSide: const BorderSide(
                                                      color: textFieldBorderColor,
                                                    )),
                                                border: OutlineInputBorder(
                                                    borderRadius:
                                                    BorderRadius.circular(8.0),
                                                    borderSide: const BorderSide(
                                                      color: myMatchCardBg,
                                                    )),
                                                focusedBorder: OutlineInputBorder(
                                                  borderRadius:
                                                  BorderRadius.circular(8.0),
                                                  borderSide: const BorderSide(
                                                    color: splashBgColor,
                                                  ),
                                                ),
                                                hintText:LocalizationService().getString('state',StringConstant.state),
                                                hintStyle: const TextStyle(
                                                    color: hintTextColor,
                                                    fontSize: 14,
                                                    fontFamily: StringConstant.poppins),
                                                filled: true,
                                                fillColor: white),
                                            inputFormatters: [
                                              FilteringTextInputFormatter.allow(
                                                  RegExp(r'[a-zA-Z0-9]')),
                                              //UpperCaseTextFormatter()
                                            ],
                                            maxLength: 16,
                                          ),
                                          sb(10),
                                        ],

                                        Container(
                                            width: MediaQuery.of(context).size.width,
                                            decoration: BoxDecoration(
                                              color: white,
                                              borderRadius: BorderRadius.circular(
                                                  8), // Rounded corners
                                            ),
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 10.0, vertical: 10),
                                            child: Column(
                                              children: [
                                                Text( LocalizationService().getString('additionalProofRequired',StringConstant.additionalProofRequired),
                                                    style: TextThemeFile.activeText10Poppins(context)),
                                                sb(8),
                                                InkWell(
                                                  overlayColor: WidgetStateColor.transparent,
                                                  onTap: () {
                                                    if (accountController.text.isEmpty) {
                                                      showTopSnackBar(
                                                          context,
                                                          StringConstant.enterBankAccountNumber,
                                                          errorToast);
                                                    }
                                                    else if (accountConfirmController.text.isEmpty) {
                                                      showTopSnackBar(
                                                          context,
                                                          StringConstant.enterBankAccountNumber,
                                                          errorToast);
                                                    }
                                                    else if (accountConfirmController.text != accountController.text) {
                                                      showTopSnackBar(
                                                          context,
                                                          StringConstant.accountNumberDidNotMatch,
                                                          errorToast);
                                                    }
                                                    else if (ifscController.text.isEmpty || ifscController.text.length < 10) {
                                                      showTopSnackBar(context,
                                                          StringConstant.enterIFSCCode, errorToast);
                                                    }
                                                    else {
                                                      _openUploadBottomSheet(context);
                                                    }

                                                  },
                                                  child: Container(
                                                    padding: const EdgeInsets.all(10.0),
                                                    width: deviceWidth(context) * .6,
                                                    decoration: BoxDecoration(
                                                      color: white,
                                                      border: Border.all(
                                                        color: black, width: 1,
                                                      ),
                                                      borderRadius: BorderRadius.circular(68), // Rounded corners
                                                    ),
                                                    child: Row(
                                                      mainAxisAlignment: MainAxisAlignment.center,
                                                      children: [
                                                        SvgPicture.asset(ImagePathConstant.bank),
                                                        sbw(6),
                                                        Text( LocalizationService().getString('uploadBankProof',StringConstant.uploadBankProof).toUpperCase(),
                                                          style: TextThemeFile.black12Bold(context),
                                                        ),

                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                Text(path.basename(bankProofFile?.path ?? '')) ,
                                                Text("Note: You can upload passbook, bank statement or cancel cheque." ,
                                                  style: TextThemeFile.black9SemiBoldPoppins(context),
                                                  textAlign: TextAlign.center,
                                                ),
                                              ],
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                  if(betaVersion != '')...[
                                    Container(
                                      color: lightRed.withOpacity(.6),
                                      margin: const EdgeInsets.only(top: 10,bottom: 10),
                                      padding: const EdgeInsets.all(16.0),
                                      child: Text("*Note: $betaVersion",style: TextThemeFile.red13MediumPoppins(context),),
                                    ),
                                  ],
                                  const Spacer(),
                                  Container(
                                    margin: const EdgeInsets.only(top: 12),
                                    height: deviceHeight(context) * .13,
                                    width: deviceWidth(context),
                                    color: white,
                                    child: Padding(
                                      padding: const EdgeInsets.all(12.0),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(LocalizationService().getString('important',StringConstant.important),
                                            style: TextThemeFile.black16SemiBold(context),
                                          ),
                                          Text(  LocalizationService().getString('reviewYourDetails',StringConstant.reviewYourDetails),
                                            style: TextThemeFile.black10PoppinsRegular(context),
                                          ),
                                          Text( LocalizationService().getString('passwordProtectedFile',StringConstant.passwordProtectedFile),
                                            style: TextThemeFile.black10PoppinsRegular(context),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  sb(20),
                                  Align(
                                    alignment: Alignment.bottomCenter,
                                    child: Container(
                                        color: white,
                                        child: CustomButton(
                                          title: LocalizationService().getString('submitDetails',StringConstant.submitDetails).toUpperCase(),
                                          onPress: () {

                                            if (accountController.text.isEmpty) {
                                              showTopSnackBar(
                                                  context,
                                                  StringConstant.enterBankAccountNumber,
                                                  errorToast);
                                            }
                                            else if (accountConfirmController
                                                .text.isEmpty) {
                                              showTopSnackBar(
                                                  context,
                                                  StringConstant.enterBankAccountNumber,
                                                  errorToast);
                                            }
                                            else if (accountConfirmController
                                                .text !=
                                                accountController.text) {
                                              showTopSnackBar(
                                                  context,
                                                  StringConstant.accountNumberDidNotMatch,
                                                  errorToast);
                                            }
                                            else if (bankProofFile == null) {
                                              showTopSnackBar(context,
                                                  StringConstant.uploadBankProof, errorToast);
                                            }
                                            else {
                                              String filePath =
                                                  bankProofFile?.path ?? '';
                                              Map<String, String> formData = {
                                                "bankACNumber":
                                                accountConfirmController.text,
                                                "ifscCode": ifscController.text
                                              };

                                              if(!(state is VerifyLoadingState)){
                                                context
                                                    .read<VerifyDetailsCubit>()
                                                    .uploadBankDetails(
                                                    filePath, formData);
                                              }
                                            }
                                          },
                                          padding: const EdgeInsets.only(
                                              top: 10.0, bottom: 10),
                                          margin: const EdgeInsets.all(15),
                                          bgColor: isValidToSubmit? green: Colors.grey,
                                          borderRadius: 68,
                                          textStyle: TextThemeFile.white12BoldPoppins(context),
                                        )),
                                  )
                                ],
                              ),
                            ],
                            if(state is VerifyLoadingState) Center(child: showProgressBar())
                          ],
                        ),
                      ),
                    ),
                  );
                }));
          },
        ),
      ),
    );
  }

  void _openUploadBottomSheet(BuildContext parentContext) {
    showModalBottomSheet(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      context: parentContext,
      builder: (context) => Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            /*sb(20),
            CustomButton(
              titleWidget: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.camera_alt),
                  sbw(10),
                  Text(
                      StringConstant.openCamera
                      *//*LocalizationService()
                          .getString('camera', StringConstant.openCamera)*//*
                      ,
                      style: TextThemeFile.black14Regular(context))
                ],
              ),
              title: "",
              onPress: () async {
                File? imageFile =
                    await AppUtils().pickImage(ImageSource.camera);
                print("imageFile?.camera ${(imageFile?.path)}");
                if (imageFile?.path != '') {
                  setState(() {
                    bankProofFile = imageFile;
                  });

                  //parentContext.read<VerifyDetailsCubit>().uploadAadhaarCard(imageFile?.path??'');
                }
                pop(context);
              },
              bgColor: activeText.withOpacity(.1),
              borderRadius: 8,
              textStyle: TextThemeFile.activeText14MediumPoppins(context),
              padding: const EdgeInsets.all(12),
              borderColor: activeText.withOpacity(.3),
            ),*/
            sb(20),
            CustomButton(
              titleWidget: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.photo),
                  sbw(10),
                  Text(LocalizationService().getString('uploadImage',StringConstant.uploadImage),
                      /*LocalizationService()
                          .getString('camera', StringConstant.uploadImage)*/
                      style: TextThemeFile.black14Regular(context))
                ],
              ),
              title: "",
              onPress: () async {
                File? imageFile =
                    await AppUtils().pickImage(ImageSource.gallery,context);
                if (imageFile?.path != '') {
                  setState(() {
                    bankProofFile = imageFile;
                    isValidToSubmit=true;
                  });

                  //parentContext.read<VerifyDetailsCubit>().uploadAadhaarCard(imageFile?.path??'');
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
            //       Text( LocalizationService().getString('uploadPdf',StringConstant.uploadPdf),
            //         /*LocalizationService()
            //             .getString('camera', StringConstant.uploadPdf)*/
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
            //
            //     );
            //
            //     if (result != null) {
            //       // Get the selected file
            //       File pdfFile = File(result.files.single.path!);
            //       // Handle the PDF file (e.g., upload it to a server or save it locally)
            //       //_handlePdfUpload(pdfFile);
            //       if (pdfFile.path != '') {
            //         setState(() {
            //           bankProofFile = pdfFile;
            //           isValidToSubmit=true;
            //         });
            //
            //         // parentContext.read<VerifyDetailsCubit>().uploadAadhaarCard(pdfFile.path??'');
            //       }
            //       pop(context);
            //     } else {
            //       // User canceled the picker
            //     }
            //   },
            //   bgColor: activeText.withOpacity(.1),
            //   borderRadius: 8,
            //   textStyle: TextThemeFile.activeText14MediumPoppins(context),
            //   padding: const EdgeInsets.all(12),
            //   borderColor: activeText.withOpacity(.3),
            // ),
            sb(20),
          ])),
    );
  }
}

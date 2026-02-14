import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/banner_model.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/all_repo/business_inquiry_repo.dart';
import 'package:fantasy_app/bloc_files/business_inq_bloc/business_inquiry_cubit.dart';
import 'package:fantasy_app/main.dart';

class BusinessInquiryView extends StatefulWidget {
    const BusinessInquiryView({super.key});

  @override
  State<BusinessInquiryView> createState() => _BusinessInquiryViewState();
}

class _BusinessInquiryViewState extends State<BusinessInquiryView> {
  final companyNameController=TextEditingController();

  final contactPersonController=TextEditingController();

  final streetAddController=TextEditingController();

  final streetAdd2Controller=TextEditingController();

  final cityController=TextEditingController();

  final regionController=TextEditingController();

  final pinCodeController=TextEditingController();

  final phoneNumberController=TextEditingController();

  final inqDetailsController=TextEditingController();

  final emailController=TextEditingController();

  final countryController=TextEditingController();

     List<Countries> countryList = [];

  Countries? selectedCountry;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool companyNameHasError = false;
  bool contactPersonError = false;
  bool streetAddressHasError = false;
  bool phoneHasError = false;
  bool emailHasError = false;
  BusinessInquiryRepo businessInquiryRepo=BusinessInquiryRepo();
  String emailPattern = r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$";

  @override
  void initState() {
    super.initState();
    DeveloperModeChecker.checkAndShowDialog(context);
    DeveloperModeChecker.closeDialog(context);
    countryList=bannerModel.countries??[];
    if(countryList.isNotEmpty){
      selectedCountry = countryList.firstWhere(
            (country) => country.name?.toLowerCase() == 'India'.toLowerCase(),
        orElse: () => countryList.first, // Fallback in case India is not found
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => BusinessInquiryCubit(businessInquiryRepo),
      child: BlocListener<BusinessInquiryCubit, BusinessInquiryState>(
        listener: (context, state) {
          if(state is BusinessInquiryError){
            showTopSnackBar(context, state.error, errorToast);
          }
          if(state is BusinessInquirySendSucess){
            showTopSnackBar(context, state.commonModel.message??'', sucessToast);
            pop(context);
          }
        },
        child: BlocBuilder<BusinessInquiryCubit, BusinessInquiryState>(
          builder: (context, state) {
            return Scaffold(
              backgroundColor: bodyBg,
              appBar: PreferredSize(preferredSize: const Size.fromHeight(55),
                  child: GradientAppBar(title: LocalizationService().getString('businessInquiry',StringConstant.businessInquiry).toUpperCase())),
              body: Container(
                padding: const EdgeInsets.only(left: 16, right: 16, top: 0),
                child: SingleChildScrollView(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          margin: const EdgeInsets.only(bottom: 15,top: 20),
                          child:
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RichText(text: TextSpan(children: [
                                TextSpan(text:LocalizationService().getString('companyName',StringConstant.companyName),style: TextThemeFile.black14MediumPoppins(context)),
                                TextSpan(text: '*',style: TextThemeFile.textRed14Bold(context)),
                              ])),
                              sb(8),
                              TextFormField(
                                controller: companyNameController,
                                validator: (value){
                                  if (value == null || value.isEmpty) {
                                    setState(() {
                                      companyNameHasError = true;
                                    });
                                    return LocalizationService().getString('companyNameRequired',StringConstant.companyNameRequired);
                                  }
                                  setState(() {
                                    companyNameHasError = false;
                                  });
                                  return null;
                                },
                                onChanged: (value){
                                  if (companyNameHasError) {
                                    _formKey.currentState?.validate();
                                  }
                                },
                                decoration: InputDecoration(
                                  filled: true,fillColor: arrowBackground,
                                  suffixIcon: companyNameHasError?const Icon(Icons.error_outline,color: mainColor2,):null,
                                  border: const UnderlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                    borderSide: BorderSide(color: lightGrey, width: 1), // Default border
                                  ),
                                  focusedBorder: const UnderlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                    borderSide: BorderSide(color: blackBg, width: 0.5), // Border when focused
                                  ),
                                  enabledBorder: const UnderlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                    borderSide: BorderSide(color: lightGrey, width: 1), // Border when enabled
                                  ),
                                  errorBorder: const UnderlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                    borderSide: BorderSide(color: mainColor2, width: 0.5), // Border for error
                                  ),
                                  disabledBorder: const UnderlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                    borderSide: BorderSide(color: lightGrey, width: 1), // Border when disabled
                                  ),
                                ),
                              )
                            ],
                          ),),
                        Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          child:
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RichText(text: TextSpan(children: [
                                TextSpan(text:LocalizationService().getString('contactPerson',StringConstant.contactPerson),style: TextThemeFile.black14MediumPoppins(context)),
                                TextSpan(text: '*',style: TextThemeFile.textRed14Bold(context)),
                              ])),
                              sb(8),
                              TextFormField(
                                controller: contactPersonController,
                                validator: (value){
                                  if (value == null || value.isEmpty) {
                                    setState(() {
                                      contactPersonError = true;
                                    });
                                    return LocalizationService().getString('contactPersonRequired',StringConstant.contactPersonRequired);
                                  }
                                  setState(() {
                                    contactPersonError = false;
                                  });
                                  return null;
                                },
                                onChanged: (value){
                                  if (contactPersonError) {
                                    _formKey.currentState?.validate();
                                  }
                                },
                                decoration: InputDecoration(suffixIcon:contactPersonError? const Icon(Icons.error_outline,color: mainColor2,):null,
                                  filled: true,fillColor: arrowBackground,
                                  border: const UnderlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                    borderSide: BorderSide(color: lightGrey, width: 1), // Default border
                                  ),
                                  focusedBorder: const UnderlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                    borderSide: BorderSide(color: blackBg, width: 0.5), // Border when focused
                                  ),
                                  enabledBorder: const UnderlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                    borderSide: BorderSide(color: lightGrey, width: 1), // Border when enabled
                                  ),
                                  errorBorder: const UnderlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                    borderSide: BorderSide(color: mainColor2, width: 0.5), // Border for error
                                  ),
                                  disabledBorder: const UnderlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                    borderSide: BorderSide(color: lightGrey, width: 1), // Border when disabled
                                  ),
                                ),
                              )
                            ],
                          ),),
                        Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          child:
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RichText(text: TextSpan(children: [
                                TextSpan(text:LocalizationService().getString('address',StringConstant.address),style: TextThemeFile.black14MediumPoppins(context)),
                                TextSpan(text: '*',style: TextThemeFile.textRed14Bold(context)),
                              ])),
                              sb(8),
                              TextFormField(
                                controller: streetAddController,
                                validator: (value){
                                  if (value == null || value.isEmpty) {
                                    setState(() {
                                      streetAddressHasError = true;
                                    });
                                    return LocalizationService().getString('addressIsRequired',StringConstant.addressIsRequired);
                                  }
                                  setState(() {
                                    streetAddressHasError = false;
                                  });
                                  return null;
                                },
                                onChanged: (value){
                                  if (streetAddressHasError) {
                                    _formKey.currentState?.validate();
                                  }
                                },
                                decoration: InputDecoration(suffixIcon:streetAddressHasError ? const Icon(Icons.error_outline,color: mainColor2,):null,
                                  filled: true,fillColor: arrowBackground,
                                  hintText: LocalizationService().getString('streetAddress',StringConstant.streetAddress),
                                  hintStyle: TextThemeFile.lightGrey14Poppins(context),
                                  border: const UnderlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                    borderSide: BorderSide(color: lightGrey, width: 1), // Default border
                                  ),
                                  focusedBorder: const UnderlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                    borderSide: BorderSide(color: blackBg, width: 0.5), // Border when focused
                                  ),
                                  enabledBorder: const UnderlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                    borderSide: BorderSide(color: lightGrey, width: 1), // Border when enabled
                                  ),
                                  errorBorder: const UnderlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                    borderSide: BorderSide(color: mainColor2, width: 0.5), // Border for error
                                  ),
                                  disabledBorder: const UnderlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                    borderSide: BorderSide(color: lightGrey, width: 1), // Border when disabled
                                  ),
                                ),
                              ),
                              sb(15),
                              TextFormField(
                                controller: streetAdd2Controller,
                                decoration: InputDecoration(
                                  filled: true,fillColor: arrowBackground,
                                  hintText: LocalizationService().getString('streetAddressLine',StringConstant.streetAddressLine),
                                  hintStyle: TextThemeFile.lightGrey14Poppins(context),
                                  border: const UnderlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                    borderSide: BorderSide(color: lightGrey, width: 1), // Default border
                                  ),
                                  focusedBorder: const UnderlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                    borderSide: BorderSide(color: blackBg, width: 0.5), // Border when focused
                                  ),
                                  enabledBorder: const UnderlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                    borderSide: BorderSide(color: lightGrey, width: 1), // Border when enabled
                                  ),
                                  errorBorder: const UnderlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                    borderSide: BorderSide(color: mainColor2, width: 0.5), // Border for error
                                  ),
                                  disabledBorder: const UnderlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                    borderSide: BorderSide(color: lightGrey, width: 1), // Border when disabled
                                  ),
                                ),
                              ),
                              sb(15),
                              Row(
                                children: [
                                  Expanded(child: TextFormField(
                                    controller: cityController,
                                    decoration: InputDecoration(
                                      filled: true,fillColor: arrowBackground,
                                      hintText: LocalizationService().getString('city',StringConstant.city),
                                      hintStyle: TextThemeFile.lightGrey14Poppins(context),
                                      border: const UnderlineInputBorder(
                                        borderRadius: BorderRadius.all(Radius.circular(8)),
                                        borderSide: BorderSide(color: lightGrey, width: 1), // Default border
                                      ),
                                      focusedBorder: const UnderlineInputBorder(
                                        borderRadius: BorderRadius.all(Radius.circular(8)),
                                        borderSide: BorderSide(color: blackBg, width: 0.5), // Border when focused
                                      ),
                                      enabledBorder: const UnderlineInputBorder(
                                        borderRadius: BorderRadius.all(Radius.circular(8)),
                                        borderSide: BorderSide(color: lightGrey, width: 1), // Border when enabled
                                      ),
                                      errorBorder: const UnderlineInputBorder(
                                        borderRadius: BorderRadius.all(Radius.circular(8)),
                                        borderSide: BorderSide(color: mainColor2, width: 0.5), // Border for error
                                      ),
                                      disabledBorder: const UnderlineInputBorder(
                                        borderRadius: BorderRadius.all(Radius.circular(8)),
                                        borderSide: BorderSide(color: lightGrey, width: 1), // Border when disabled
                                      ),
                                    ),
                                  ),),
                                  sbw(10),
                                  Expanded(child: TextFormField(
                                    controller: regionController,
                                    decoration: InputDecoration(
                                      filled: true,fillColor: arrowBackground,
                                      hintText: LocalizationService().getString('region',StringConstant.region),
                                      hintStyle: TextThemeFile.lightGrey14Poppins(context),
                                      border: const UnderlineInputBorder(
                                        borderRadius: BorderRadius.all(Radius.circular(8)),
                                        borderSide: BorderSide(color: lightGrey, width: 1), // Default border
                                      ),
                                      focusedBorder: const UnderlineInputBorder(
                                        borderRadius: BorderRadius.all(Radius.circular(8)),
                                        borderSide: BorderSide(color: blackBg, width: 0.5), // Border when focused
                                      ),
                                      enabledBorder: const UnderlineInputBorder(
                                        borderRadius: BorderRadius.all(Radius.circular(8)),
                                        borderSide: BorderSide(color: lightGrey, width: 1), // Border when enabled
                                      ),
                                      errorBorder: const UnderlineInputBorder(
                                        borderRadius: BorderRadius.all(Radius.circular(8)),
                                        borderSide: BorderSide(color: mainColor2, width: 0.5), // Border for error
                                      ),
                                      disabledBorder: const UnderlineInputBorder(
                                        borderRadius: BorderRadius.all(Radius.circular(8)),
                                        borderSide: BorderSide(color: lightGrey, width: 1), // Border when disabled
                                      ),
                                    ),
                                  ),),
                                ],
                              ),
                              sb(15),
                              Row(
                                children: [
                                  Expanded(child: TextFormField(
                                    controller: pinCodeController,
                                    maxLength: 6,
                                    keyboardType: TextInputType.number,
                                    inputFormatters: <TextInputFormatter>[
                                      FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
                                      FilteringTextInputFormatter.digitsOnly
                                    ],
                                    decoration: InputDecoration(
                                      counterText: '',
                                      filled: true,fillColor: arrowBackground,
                                      hintText:LocalizationService().getString('postalZipCode',StringConstant.postalZipCode),
                                      hintStyle: TextThemeFile.lightGrey14Poppins(context),
                                      border: const UnderlineInputBorder(
                                        borderRadius: BorderRadius.all(Radius.circular(8)),
                                        borderSide: BorderSide(color: lightGrey, width: 1), // Default border
                                      ),
                                      focusedBorder: const UnderlineInputBorder(
                                        borderRadius: BorderRadius.all(Radius.circular(8)),
                                        borderSide: BorderSide(color: blackBg, width: 0.5), // Border when focused
                                      ),
                                      enabledBorder: const UnderlineInputBorder(
                                        borderRadius: BorderRadius.all(Radius.circular(8)),
                                        borderSide: BorderSide(color: lightGrey, width: 1), // Border when enabled
                                      ),
                                      errorBorder: const UnderlineInputBorder(
                                        borderRadius: BorderRadius.all(Radius.circular(8)),
                                        borderSide: BorderSide(color: mainColor2, width: 0.5), // Border for error
                                      ),
                                      disabledBorder: const UnderlineInputBorder(
                                        borderRadius: BorderRadius.all(Radius.circular(8)),
                                        borderSide: BorderSide(color: lightGrey, width: 1), // Border when disabled
                                      ),
                                    ),
                                  ),),
                                  sbw(10),
                                  Expanded(child: DropdownButtonFormField<Countries>(
                                    value: selectedCountry,
                                    isExpanded: true,
                                    onChanged: (value) {
                                      setState(() {
                                        selectedCountry = value;
                                      });
                                    },
                                    decoration: InputDecoration(
                                      filled: true,
                                      fillColor: arrowBackground,
                                      hintText: LocalizationService().getString('country',StringConstant.country),
                                      //contentPadding: EdgeInsets.fromLTRB(10, 0, 8, 5),
                                      border: const UnderlineInputBorder(
                                        borderRadius: BorderRadius.all(Radius.circular(8)),
                                        borderSide: BorderSide(color: lightGrey, width: 1), // Default border
                                      ),
                                      focusedBorder: const UnderlineInputBorder(
                                        borderRadius: BorderRadius.all(Radius.circular(8)),
                                        borderSide: BorderSide(color: blackBg, width: 0.5), // Border when focused
                                      ),
                                      enabledBorder: const UnderlineInputBorder(
                                        borderRadius: BorderRadius.all(Radius.circular(8)),
                                        borderSide: BorderSide(color: lightGrey, width: 1), // Border when enabled
                                      ),
                                      errorBorder: const UnderlineInputBorder(
                                        borderRadius: BorderRadius.all(Radius.circular(8)),
                                        borderSide: BorderSide(color: mainColor2, width: 0.5), // Border for error
                                      ),
                                      disabledBorder: const UnderlineInputBorder(
                                        borderRadius: BorderRadius.all(Radius.circular(8)),
                                        borderSide: BorderSide(color: lightGrey, width: 1), // Border when disabled
                                      ),
                                    ),
                                    items: countryList
                                        .map((country) => DropdownMenuItem<Countries>(
                                      value: country,
                                      child: Text(country.name??'',style: TextThemeFile.black15Poppins(context),),
                                    ))
                                        .toList(),
                                  ),),
                                ],
                              ),
                            ],
                          ),),
                        Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          child:
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RichText(text: TextSpan(children: [
                                TextSpan(text: LocalizationService().getString('phoneNumber',StringConstant.phoneNumber),style: TextThemeFile.black14MediumPoppins(context)),
                                //TextSpan(text: '',style: TextThemeFile.textRed14Bold(context)),
                              ])),
                              sb(8),
                              TextFormField(
                                controller: phoneNumberController,
                                maxLength: 10,
                                keyboardType: TextInputType.number,
                                inputFormatters: <TextInputFormatter>[
                                  FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
                                  FilteringTextInputFormatter.digitsOnly
                                ],
                                validator: (value){
                                  if (value != null && value.isNotEmpty) {
                                    if (value.length != 10) {
                                      setState(() {
                                        phoneHasError = true;
                                      });
                                      return LocalizationService().getString('enterPhoneNumber',StringConstant.enterPhoneNumber); // Error message if the email is invalid
                                    }
                                  }
                                  setState(() {
                                    phoneHasError = false;
                                  });
                                  return null;
                                },
                                onChanged: (value){
                                  if (phoneHasError) {
                                    _formKey.currentState?.validate();
                                  }
                                },
                                decoration: InputDecoration(
                                  filled: true,fillColor: arrowBackground,
                                  hintText: '### ### ####',
                                  counterText: "",
                                  hintStyle: TextThemeFile.lightGrey14Poppins(context),
                                  border: const UnderlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                    borderSide: BorderSide(color: lightGrey, width: 1), // Default border
                                  ),
                                  focusedBorder: const UnderlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                    borderSide: BorderSide(color: blackBg, width: 0.5), // Border when focused
                                  ),
                                  enabledBorder: const UnderlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                    borderSide: BorderSide(color: lightGrey, width: 1), // Border when enabled
                                  ),
                                  errorBorder: const UnderlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                    borderSide: BorderSide(color: mainColor2, width: 0.5), // Border for error
                                  ),
                                  disabledBorder: const UnderlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                    borderSide: BorderSide(color: lightGrey, width: 1), // Border when disabled
                                  ),
                                ),
                              )
                            ],
                          ),),
                        Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          child:
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RichText(text: TextSpan(children: [
                                TextSpan(text:LocalizationService().getString('email',StringConstant.email),style: TextThemeFile.black14MediumPoppins(context)),
                                //TextSpan(text: '',style: TextThemeFile.textRed14Bold(context)),
                              ])),
                              sb(8),
                              TextFormField(
                                controller: emailController,
                                validator: (value){
                                  if (value != null && value.isNotEmpty) {
                                    if (!RegExp(emailPattern).hasMatch(value)) {
                                      setState(() {
                                        emailHasError = true;
                                      });
                                      return LocalizationService().getString('enterValidEmail',StringConstant.enterValidEmail); // Error message if the email is invalid
                                    }
                                  }
                                  setState(() {
                                    emailHasError = false;
                                  });
                                  return null;
                                },
                                onChanged: (value){
                                  if (emailHasError) {
                                    _formKey.currentState?.validate();
                                  }
                                },
                                decoration: InputDecoration(
                                  filled: true,fillColor: arrowBackground,
                                  border: const UnderlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                    borderSide: BorderSide(color: lightGrey, width: 1), // Default border
                                  ),
                                  focusedBorder: const UnderlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                    borderSide: BorderSide(color: blackBg, width: 0.5), // Border when focused
                                  ),
                                  enabledBorder: const UnderlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                    borderSide: BorderSide(color: lightGrey, width: 1), // Border when enabled
                                  ),
                                  errorBorder: const UnderlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                    borderSide: BorderSide(color: mainColor2, width: 0.5), // Border for error
                                  ),
                                  disabledBorder: const UnderlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                    borderSide: BorderSide(color: lightGrey, width: 1), // Border when disabled
                                  ),
                                ),
                              )
                            ],
                          ),),
                        Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          child:
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RichText(text: TextSpan(children: [
                                TextSpan(text: LocalizationService().getString('enquiryDetails',StringConstant.enquiryDetails),style: TextThemeFile.black14MediumPoppins(context)),
                                //TextSpan(text: '',style: TextThemeFile.textRed14Bold(context)),
                              ])),
                              sb(8),
                              TextFormField(
                                maxLines: 3,
                                controller: inqDetailsController,
                                decoration: InputDecoration(
                                  filled: true,fillColor: arrowBackground,
                                  border: const UnderlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                    borderSide: BorderSide(color: lightGrey, width: 1), // Default border
                                  ),
                                  focusedBorder: const UnderlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                    borderSide: BorderSide(color: blackBg, width: 0.5), // Border when focused
                                  ),
                                  enabledBorder: const UnderlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                    borderSide: BorderSide(color: lightGrey, width: 1), // Border when enabled
                                  ),
                                  errorBorder: const UnderlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                    borderSide: BorderSide(color: mainColor2, width: 0.5), // Border for error
                                  ),
                                  disabledBorder: const UnderlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                    borderSide: BorderSide(color: lightGrey, width: 1), // Border when disabled
                                  ),
                                ),
                              )
                            ],
                          ),),
                        CustomButton(
                          title: LocalizationService().getString('sendInquiry',StringConstant.sendInquiry).toUpperCase(),
                          onPress: () async {
                            if (_formKey.currentState!.validate()) {
                              Map<String,dynamic> formData={
                                'companyName':companyNameController.text,
                                'personName':contactPersonController.text,
                                'addressLine1':streetAddController.text,
                                'addressLine2':streetAdd2Controller.text,
                                'city':cityController.text,
                                'region':regionController.text,
                                'postCode':pinCodeController.text,
                                'country':selectedCountry?.name??'',
                                'phoneNumber':phoneNumberController.text,
                                'email':emailController.text,
                              };
                              // if (kDebugMode) {
                              //   print(formData.toString());
                              // }
                              context.read<BusinessInquiryCubit>().sendInquiry(formData);
                            }
                          },
                          padding: const EdgeInsets.all(10),
                          bgColor:   splashBgColor,
                          margin: const EdgeInsets.only(bottom: 20,top: 15),
                          borderRadius: 8,
                          textStyle: TextThemeFile.white16SemiBoldPoppins(context),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}



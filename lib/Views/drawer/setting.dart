import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/custom_list_tile.dart';
import 'package:fantasy_app/Custom/custom_switch.dart';
import 'package:fantasy_app/Custom/edit_field_with_suffix_icon.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/user_details_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/all_repo/drawer_repo.dart';
import 'package:fantasy_app/bloc_files/drawer_cubit/drawer_cubit.dart';
import 'package:fantasy_app/bloc_files/language_bloc/language_cubit.dart';
import 'package:fantasy_app/main.dart';
//ignore: must_be_immutable
class Setting extends StatelessWidget {
  Setting({super.key});

  TextEditingController nameController = TextEditingController();
  TextEditingController numberController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController dobController = TextEditingController();
    bool _isToggled = true;
  DrawerRepo drawerRepo = DrawerRepo();
  UserDetailsModel? userDetails;
  String? selectedGender;
  String formattedDate="";
  //date selection
  Future<void> _selectDate(BuildContext context) async {
    final DateTime now = DateTime.now();
    final DateTime firstDate = DateTime(now.year - 100); // 100 years ago
    final DateTime lastDate = DateTime(now.year - 18); // 18 years ago
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: lastDate,
      firstDate: firstDate,
      lastDate: lastDate,
    );

    if (picked != null) {
      formattedDate =
          "${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}";
      context.read<DrawerCubit>().setDateOfBirth(formattedDate);
    }
  }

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
          if (state is DrawerLoaded) {
            // api response data  set
            userDetails = state.data;
            numberController.text = (userDetails?.data?.mobileNumber) ?? "";
            nameController.text = (userDetails?.data?.fullName) ?? "";
            emailController.text = (userDetails?.data?.email) ?? "";
            dobController.text = (userDetails?.data?.dOB) ?? "";
            selectedGender = (userDetails?.data?.gender) ?? "";
            fullName=userDetails?.data?.fullName;
            AppPreference.setString(
                StringConstant.fullName, userDetails?.data?.fullName);
            //showTopSnackBar(context, state.data.message, sucessToast);
          }
          if (state is DrawerError) {
            //throws error message
            showTopSnackBar(context,state.error, errorToast);
          }
          if (state is GenderState) {
            //gender selection update
            selectedGender = state.selectedGender;
          }
          if (state is DateState) {
            //date selection update
            dobController.text = state.dob;
          }
          if (state is EnableNotification) {
            //notification update
            _isToggled = state.onChange;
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
              numberController.text = (userDetails?.data?.mobileNumber) ?? "";
              nameController.text = (userDetails?.data?.fullName) ?? "";
              emailController.text = (userDetails?.data?.email) ?? "";
              dobController.text = (userDetails?.data?.dOB) ?? "";
              selectedGender = (userDetails?.data?.gender) ?? "";
              AppPreference.setString(
                  StringConstant.fullName, userDetails?.data?.fullName);
              //showTopSnackBar(context, state.data.message, sucessToast);
            }
            return Scaffold(
              backgroundColor: inviteBackground,
              appBar: PreferredSize(
                preferredSize: const Size.fromHeight(55),
                child: GradientAppBar(
                  title: LocalizationService()
                      .getString('setting', StringConstant.setting),
                  actions: [
                    if(webViewData['settingHelp'] != '')
                    GestureDetector(
                      onTap: (){
                        callNextScreen(context, AppRoute.webView,argument: {'screenName':'8'});
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: SvgPicture.asset(
                          ImagePathConstant.question,
                          colorFilter: const ColorFilter.mode(white, BlendMode.srcIn)
                        ),
                      ),
                    )
                  ],
                ),
              ),
              body:state is DrawerLoading?showProgressBar(): LayoutBuilder(builder:
                  (BuildContext context, BoxConstraints constraints) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minWidth: constraints.maxWidth,
                    ),
                    child: IntrinsicHeight(
                      child: Column(
                        children: [
                          Card(
                            margin: const EdgeInsets.all(15.0),
                            color: white,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                      LocalizationService().getString(
                                          'general',
                                          StringConstant.general),
                                      style:
                                          TextThemeFile.activeText14Poppins(
                                              context)),
                                ),
                                sb(5),
                                divider(),
                                EditFieldWithSuffixIcon(
                                  isReadOnly: panVerifyStatus,
                                  initialText: LocalizationService()
                                      .getString(
                                          'name', StringConstant.name),
                                  labelText: "Full Name",
                                  controller: nameController,
                                  keyboardType: TextInputType.name,
                                ),
                                divider(),
                                EditFieldWithSuffixIcon(
                                  initialText: LocalizationService()
                                      .getString(
                                          'email', StringConstant.email),
                                  labelText: StringConstant.email,
                                  controller: emailController,
                                  keyboardType: TextInputType.emailAddress,
                                ),
                                divider(),
                                EditFieldWithSuffixIcon(
                                    isReadOnly:true,
                                  initialText: LocalizationService()
                                      .getString('mobile',
                                          StringConstant.mobileNumber),
                                  labelText:StringConstant.mobileNumber,
                                  inputFormatters: <TextInputFormatter>[
                                    FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
                                    FilteringTextInputFormatter.digitsOnly
                                  ],
                                  controller: numberController,
                                  keyboardType: TextInputType.number,
                                  maxLength: 10,
                                  prefixWidget: Text("+91",
                                    style: TextThemeFile.activeText12Poppins(context),
                                  ),
                                ),
                                divider(),
                                GestureDetector(
                                  onTap: (){
                                    if(!panVerifyStatus){
                                      _selectDate(context);
                                    }
                                  },
                                  child: EditFieldWithSuffixIcon(
                                    isReadOnly: panVerifyStatus,
                                    initialText: LocalizationService()
                                        .getString('dob', StringConstant.dob),
                                    labelText: StringConstant.dob,
                                    controller: dobController,
                                    onSuffixIconTap: () {
                                      if(!panVerifyStatus){
                                        _selectDate(context);
                                      }
                                    },
                                  ),
                                ),
                                divider(),
                                Padding(
                                  padding: const EdgeInsets.only(
                                      left: 10.0, top: 8),
                                  child: Text(
                                    LocalizationService().getString(
                                        'gender', StringConstant.gender),
                                    style: TextThemeFile.activeText10Poppins(context),
                                  ),
                                ),
                                Row(
                                  children: [
                                    Row(
                                      children: [
                                        Radio<String>(
                                          value: '1',
                                          groupValue: selectedGender,
                                          onChanged: (value) {
                                            //on change select gender function
                                            context.read<DrawerCubit>().selectGender(value!);
                                          },
                                        ),
                                        Text(
                                          'Male',
                                          style: TextThemeFile.black14MediumPoppins(context),
                                        )
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        Radio<String>(
                                          value: '2',
                                          groupValue: selectedGender,
                                          onChanged: (value) {
                                            //on change select gender function
                                            context.read<DrawerCubit>().selectGender(value!);
                                          },
                                        ),
                                        Text(
                                          'Female',
                                          style: TextThemeFile.black14MediumPoppins(context),
                                        )
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        Radio<String>(
                                          value: '3',
                                          groupValue: selectedGender,
                                          onChanged: (value) {
                                            //on change select gender function
                                            context.read<DrawerCubit>().selectGender(value!);
                                          },
                                        ),
                                        Text(
                                          'Other',
                                          style: TextThemeFile.black14MediumPoppins(context),
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Card(
                            margin: const EdgeInsets.all(15.0),
                            color: white,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                      LocalizationService().getString(
                                          'preference', StringConstant.preference),
                                      style: TextThemeFile.activeText14Poppins(context)),
                                ),
                                sb(5),
                                divider(),
                                //for language update
                                BlocBuilder<LanguageCubit, Locale>(
                                  builder: (context, state) {
                                    return Stack(
                                      children: [
                                        CustomListTile(
                                          leadingIconPath: ImagePathConstant.language,
                                          title: LocalizationService()
                                              .getString('appLanguage',
                                                  StringConstant.appLanguage),
                                          subTitle: LocalizationService()
                                              .getString('changeLanguage',
                                                  StringConstant.changeLanguage),
                                      onTap: () {
                                        showDialog(
                                          context: context,
                                          builder: (_) {
                                            savedLanguageCode = context.read<LanguageCubit>().state.languageCode; // Store the initial language

                                            return StatefulBuilder(
                                              builder: (context, setState) {
                                                return AlertDialog(
                                                  backgroundColor: white,
                                                  shape: const RoundedRectangleBorder(
                                                    borderRadius: BorderRadius.all(Radius.circular(16.0)),
                                                  ),
                                                  contentPadding: EdgeInsets.zero,
                                                  title: Row(
                                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      GestureDetector(
                                                        onTap: () {
                                                          pop(context);
                                                        },
                                                        child: const Icon(Icons.close),
                                                      ),
                                                      Text("Select Language", style: TextThemeFile.black16SemiBold(context)),
                                                      Container()
                                                    ],
                                                  ),
                                                  content: SizedBox(
                                                    width: double.maxFinite,
                                                    child: Column(
                                                      mainAxisSize: MainAxisSize.min,
                                                      children: [
                                                        sb(10),
                                                        divider(),
                                                        commonLanguage(
                                                          'English', 'en',
                                                          savedLanguageCode,
                                                              (value) {
                                                            setState(() {
                                                              savedLanguageCode = value!; // Only update the selected language
                                                            });
                                                          },
                                                          context,
                                                        ),
                                                        divider(),
                                                        commonLanguage(
                                                          'हिन्दी - Hindi', 'hi',
                                                          savedLanguageCode,
                                                              (value) {
                                                                savedLanguageCode = value!; // Only update the selected language
                                                            setState(() {

                                                            });
                                                          },
                                                          context,
                                                        ),
                                                        divider(),
                                                        CustomButton(
                                                          title: LocalizationService().getString(
                                                              'doneButton', StringConstant.doneButton),
                                                          onPress: () {
                                                            if (savedLanguageCode != context.read<LanguageCubit>().state.languageCode) {
                                                              // Change language only if it's different from the current one
                                                              context.read<LanguageCubit>().changeLanguage(savedLanguageCode, context);
                                                              AppPreference.setString(StringConstant.savedLanguageCode, savedLanguageCode);
                                                              callNextScreenAndClearStack(context, AppRoute.splashPage);
                                                            } else {
                                                              pop(context); // Close the dialog if language is unchanged
                                                            }
                                                          },
                                                          margin: const EdgeInsets.all(15),
                                                          bgColor: blackBg,
                                                          height: deviceHeight(context) * .06,
                                                          width: deviceWidth(context) * .4,
                                                          borderRadius: 68,
                                                          textStyle: TextThemeFile.white12w600Poppins(context),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                );
                                              },
                                            );
                                          },
                                        ).then((_) {
                                          context.read<DrawerCubit>().fetchUser(); // Refresh drawer data after closing
                                        });
                                    },
                                          widget: Text(context.watch<LanguageCubit>()
                                                        .state.languageCode ==
                                                    "en" ? "English" : "हिन्दी - Hindi",
                                            style: TextThemeFile.activeText14Poppins(context),
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                ),
                                divider(),
                                CustomListTile(
                                  title: LocalizationService().getString(
                                      'notification', StringConstant.notification),
                                  leadingIconPath: ImagePathConstant.notificationIcon,
                                  subTitle: LocalizationService().getString(
                                      'customizeNotification', StringConstant.customizeNotification),
                                  widget: CustomSwitch(_isToggled,
                                  onChanged: (val){
                               //notification change true false
                                    context.read<DrawerCubit>().changeNotification(val);
                                  },),
                                ),
                                //will use in future
                                divider(),
                                CustomListTile(
                                  onTap: () {
                                    callNextScreen(context,
                                        AppRoute.permissionsSettingPage);
                                  },
                                  title: LocalizationService().getString(
                                      'permissionsSettings', StringConstant.permissionSettings),
                                  leadingIconPath: ImagePathConstant.notificationIcon,
                                  subTitle: LocalizationService().getString(
                                      'changePermission', StringConstant.changePermission),
                                  trailingIconPath: ImagePathConstant.rightArrow,
                                ),
                                sb(5),
                              ],
                            ),
                          ),
                          CustomButton(
                            title:   LocalizationService().getString('updateProfile',
                               StringConstant.updateProfile),
                            onPress: () async {
                              if (emailController.text.isNotEmpty &&
                                  numberController.text.isNotEmpty &&
                                  nameController.text.isNotEmpty
                             ) {
                                //update user details
                                context.read<DrawerCubit>()
                                    .updateProfileDetails(
                                    emailController.text, numberController.text,
                                    nameController.text, selectedGender.toString() ,
                                    dobController.text);
                              } else if (emailController.text.isEmpty|| emailController.text =="") {
                                showTopSnackBar(context,  LocalizationService().getString(
                                    'enterEmail', StringConstant.enterEmail), errorToast);
                              } else if (numberController.text.isEmpty || numberController.text=="") {
                                return showTopSnackBar(context,
                                    LocalizationService().getString('enterNumber',
                                        StringConstant.enterNumber), errorToast);
                              } else if (nameController.text.isEmpty || nameController.text=="") {
                                showTopSnackBar(context, LocalizationService().getString(
                                    'enterName', StringConstant.enterName), errorToast);
                              }
                            },
                            bgColor: green,
                            width: deviceWidth(context)*0.5,
                            padding: const EdgeInsets.only(top: 16,bottom: 16),
                            borderRadius: 68,
                            textStyle: TextThemeFile.white12BoldPoppins(context),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            );
          },
        ),
      ),
    );
  }
   //language card
  Widget commonLanguage(
      final String title,
      final String value,
      final String? groupValue,
      final ValueChanged<String?> onChanged,
      BuildContext context) {
    return Card(
      elevation: 0,
      color: transparent,
      child: InkWell(
        splashColor: transparent,
        highlightColor: transparent,
        onTap: () {
          onChanged(value);
        },
        child: ListTile(
          minVerticalPadding: 2,
          title: Text(
            title, style: TextThemeFile.black14MediumPoppins(context),
          ),
          trailing: Radio<String>(
            value: value,
            activeColor: blackBg,
            groupValue: groupValue,
            onChanged: onChanged,
          ),
          tileColor: white,
          visualDensity: VisualDensity.compact,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16.0),
        ),
      ),
    );
  }
}

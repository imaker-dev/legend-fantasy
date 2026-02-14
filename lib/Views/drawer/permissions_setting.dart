import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_list_tile.dart';
import 'package:fantasy_app/Custom/custom_switch.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/user_details_model.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/bloc_files/settings_bloc/settings_cubit.dart';
//ignore: must_be_immutable
class PermissionsSetting extends StatelessWidget {
   PermissionsSetting({super.key});
  bool discover=false;
  var notification=false;
  bool whatsMsg= false;
  var nameProfile=false;
  var previousTeam=false;
  var contestJoin=false;
  var msgRequest=false;
  var allowChallenge=false;
  UserDetailsModel? userDetails;
  String? type;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
  create: (context) => SettingsCubit()..fetchUser(),
  child: Scaffold(
      backgroundColor: inviteBackground,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(55),
        child: GradientAppBar(
          title:LocalizationService().getString('permissionsSettings', StringConstant.permissionsSetting),
        ),
      ),
      body: BlocConsumer<SettingsCubit, SettingsState>(
  listener: (context, state) {
    if(state is SettingsError) {
      showTopSnackBar(context,state.error, errorToast);
    }
    if(state is EnableNotification) {
      //update
      Map<String, dynamic> formData = {};
    if(state.type=="1") {
      discover = state.onChange;
      formData = {
        "discoverable": state.onChange,
      };
      context.read<SettingsCubit>().userSettings(formData, context);
    }else if (state.type=="2"){
      notification= state.onChange;
      formData = {
        "smsNotification": state.onChange,
      };
      context.read<SettingsCubit>().userSettings(formData, context);
    } else if (state.type=="3"){
      whatsMsg = state.onChange;
      formData = {
        "whatsApp": state.onChange,
      };
      context.read<SettingsCubit>().userSettings(formData, context);
    }else if (state.type=="4"){
      nameProfile= state.onChange;
      formData = {
        "profileFullName": state.onChange,
      };
      context.read<SettingsCubit>().userSettings(formData, context);
    }else if (state.type=="5"){
      previousTeam= state.onChange;
      formData = {
        "showPreviousTeams": state.onChange,
      };
      context.read<SettingsCubit>().userSettings(formData, context);
    }else if (state.type=="6"){
      contestJoin= state.onChange;
      formData = {
        "showContestJoined": state.onChange,
      };
      context.read<SettingsCubit>().userSettings(formData, context);
    }  else if (state.type=="7"){
      msgRequest= state.onChange;
      formData = {
        "allowChats": state.onChange,
      };
      context.read<SettingsCubit>().userSettings(formData, context);
    }  else if (state.type=="8"){
      allowChallenge= state.onChange;
      formData = {
        "allowChallenges": state.onChange,
      };
      context.read<SettingsCubit>().userSettings(formData, context);
    }
    }
  },
  builder: (context, state) {
    if(state is UserDataLoaded) {
      userDetails = state.data;
      discover = userDetails?.data?.permissionSettings?.discoverable ??false;
      notification = userDetails?.data?.permissionSettings?.smsNotification ??false;
      whatsMsg = userDetails?.data?.permissionSettings?.whatsApp ??false;
      nameProfile = userDetails?.data?.permissionSettings?.profileFullName ??false;
      previousTeam = userDetails?.data?.permissionSettings?.showPreviousTeams ??false;
      contestJoin = userDetails?.data?.permissionSettings?.showContestJoined ??false;
      msgRequest = userDetails?.data?.permissionSettings?.allowChats ??false;
      allowChallenge = userDetails?.data?.permissionSettings?.allowChallenges ??false;
    }
    return state is SettingsLoading?showProgressBar():LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minWidth: constraints.maxWidth,
                ),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                       Padding(
                        padding:  const EdgeInsets.all(12.0),
                        child: Text(LocalizationService().getString('permissions', StringConstant.permissions),
                            style:TextThemeFile.activeText14Poppins(context)
                        ),
                      ),
                      CustomListTile(
                        title:LocalizationService().getString('makeDiscoverable', StringConstant.makeDiscoverable),
                        subTitle:LocalizationService().getString('makeDiscoverableDetails', StringConstant.makeDiscoverableDetails),
                        widget: CustomSwitch(discover,onChanged: (val)  {
                          context.read<SettingsCubit>().changeNotification(val,"1");
                        },),
                      ),
                      divider(),
                      CustomListTile(
                        title:LocalizationService().getString('allowNotification', StringConstant.allowNotification),
                        subTitle:LocalizationService().getString('allowAllNotification', StringConstant.allowAllNotification),
                        widget: CustomSwitch(notification,onChanged: (val)  {
                          context.read<SettingsCubit>().changeNotification(val,"2");
                        },),
                      ),
                      divider(),
                      CustomListTile(
                        title:LocalizationService().getString('allowWhatsAppMsg', StringConstant.allowWhatsAppMsg),
                        subTitle:LocalizationService().getString('allowWhatsAppMsgDetails', StringConstant.allowWhatsAppMsgDetails) ,
                        widget: CustomSwitch(whatsMsg,onChanged: (val)  {
                          context.read<SettingsCubit>().changeNotification(val,"3");
                        },
                        )
                      ),
                      divider(),
                       Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Text(LocalizationService().getString('personalInformation', StringConstant.personalInformation),
                            style:TextThemeFile.activeText14Poppins(context)),
                      ),
                      CustomListTile(
                          title:LocalizationService().getString('displayFullName', StringConstant.displayFullName),
                          subTitle:LocalizationService().getString('displayFullNameDetails', StringConstant.displayFullNameDetails),
                          widget: CustomSwitch(nameProfile,onChanged: (val)  {
                            context.read<SettingsCubit>().changeNotification(val,"4");
                          },)
                      ),
                       Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Text(LocalizationService().getString('gamePlay', StringConstant.gamePlay),
                            style:TextThemeFile.activeText14Poppins(context)),
                      ),
                      CustomListTile(
                          title: LocalizationService().getString('previousTeam', StringConstant.previousTeam),
                          subTitle:LocalizationService().getString('previousTeamDetails', StringConstant.previousTeamDetails) ,
                          widget: CustomSwitch(previousTeam,onChanged: (val)  {
                            context.read<SettingsCubit>().changeNotification(val,"5");
                          },)
                      ),
                      divider(),
                      CustomListTile(
                          title: LocalizationService().getString('contestToJoin', StringConstant.contestToJoin),
                          subTitle:LocalizationService().getString('contestToJoinDetails', StringConstant.contestToJoinDetails),
                          widget: CustomSwitch(contestJoin,onChanged: (val)  {
                            context.read<SettingsCubit>().changeNotification(val,"6");
                          },)
                      ),
                      divider(),
                      CustomListTile(
                          title:LocalizationService().getString('allowMsgRequest', StringConstant.allowMsgRequest),
                          subTitle:LocalizationService().getString('allowMsgRequestDetails', StringConstant.allowMsgRequestDetails) ,
                          widget: CustomSwitch(msgRequest,onChanged: (val)  {
                            context.read<SettingsCubit>().changeNotification(val,"7");
                          },)
                      ),
                      divider(),
                      CustomListTile(
                          title: LocalizationService().getString('allowChallenges', StringConstant.allowChallenges),
                          subTitle: LocalizationService().getString('allowChallengesDetails', StringConstant.allowChallengesDetails),
                          widget: CustomSwitch(allowChallenge,onChanged: (val)  {
                            context.read<SettingsCubit>().changeNotification(val,"8");
                          },)
                      ),
                      sb(10)
                    ],
                  ),
                ),
              ),
            );
          });
  },
),
    ),
);
  }
}


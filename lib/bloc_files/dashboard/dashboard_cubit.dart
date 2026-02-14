import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/live_score_model.dart';
import 'package:fantasy_app/Views/Notification/notification_service.dart';
import 'package:fantasy_app/all_repo/comman_repo.dart';
import 'package:fantasy_app/all_repo/dashboard_repo.dart';
import 'package:fantasy_app/all_repo/drawer_repo.dart';
import 'package:fantasy_app/main.dart';
part 'dashboard_state.dart';

class DashboardCubit extends Cubit<DashboardState> {
   final LiveScoreRepo dashboardRepo;
  DashboardCubit(this.dashboardRepo) : super(DashboardInitial(0));
  LiveScoreModel liveScoreModel= LiveScoreModel();
   // final NotificationService notificationService = NotificationService();
  //update index of bottom-navigation
  void updateIndex(int index) {
     emit(DashboardInitial(index));
  }
  bool? aadharVerifyStatus;
   Future<void> callApi() async {
     if(await checkInternetConnection()){
       emit(DashboardAPI());
     }

   }
  //function to get the data required in dashboard also api call of webUrl 
  Future<void> getProfileImage() async {
    String? userId=await AppPreference.getString(StringConstant.userId);
    String? userProfileImage=await AppPreference.getString(StringConstant.profilePhoto);
    aadharVerifyStatus = await AppPreference.getBool(StringConstant.aadharVerifyStatus);
    totalLegendCoins = await AppPreference.getString(StringConstant.totalLegendCoins);
    userTeamName = await AppPreference.getString(StringConstant.userName);
    profileCompletePercentage=await AppPreference.getString(StringConstant.profileCompletePercentage);
    Map<String, dynamic> userData = {
      "userid": userId ?? '',
      "profileImage": userProfileImage ?? '',
      "totalLegendCoins": totalLegendCoins ?? '',
      "aadharVerifyStatus": aadharVerifyStatus ?? false ,
      "userTeamName": userTeamName ?? '',
    };
    CommanRepo commanRepo = CommanRepo();
    Map<String,dynamic> data=await commanRepo.getUrls();
    if(data['status']==ApiConstant.sucess1 || data['status']==ApiConstant.sucess2){
      webViewData=data['data'][0];
      screenShotPermission=data['data'][0]['screenShotPermission'];
      AppPreference.setString(StringConstant.termsConditionsUrl, data['data'][0]['termsconditions']);
      AppPreference.setString(StringConstant.legalityUrl, data['data'][0]['legality']);
      AppPreference.setString(StringConstant.privacyPolicyUrl, data['data'][0]['privacypolicy']);
      AppPreference.setString(StringConstant.addBackupInfoUrl, data['data'][0]['addBackupInfo']);
      AppPreference.setString(StringConstant.compareTeamPointsUrl, data['data'][0]['compareTeamPoints']);
      AppPreference.setString(StringConstant.createTeamHelpUrl, data['data'][0]['createTeamHelp']);
      AppPreference.setString(StringConstant.inviteFrdHelpUrl, data['data'][0]['inviteFrdhelp']);
      AppPreference.setString(StringConstant.megaContestShareUrl, data['data'][0]['megaContestShare']);
      AppPreference.setString(StringConstant.myTransactionHelpUrl, data['data'][0]['myTransactionhelp']);
      AppPreference.setString(StringConstant.pastContestHelpUrl, data['data'][0]['pastConetestHelp']);
      AppPreference.setString(StringConstant.pastContestPointsUrl, data['data'][0]['pastContestPoints']);
      AppPreference.setString(StringConstant.playerProfilePointsUrl, data['data'][0]['playerProfilePoints']);
      AppPreference.setString(StringConstant.rewardInfoUrl, data['data'][0]['rewardInfo']);
      AppPreference.setString(StringConstant.selectCaptainHelpUrl, data['data'][0]['selectcaptainHelp']);
      AppPreference.setString(StringConstant.settingHelpUrl, data['data'][0]['settingHelp']);
      AppPreference.setString(StringConstant.teamPreviewPointsUrl, data['data'][0]['teamPreviewPoints']);
      AppPreference.setString(StringConstant.winnerProfileShareUrl, data['data'][0]['winnerProfileShare']);
      AppPreference.setString(StringConstant.winnerShareUrl, data['data'][0]['winnerShare']);
      AppPreference.setString(StringConstant.howToPlayUrl, data['data'][0]['howToPlay']);
      AppPreference.setString(StringConstant.aboutUsUrl, data['data'][0]['aboutUs']);
      AppPreference.setString(StringConstant.playResponsibleUrl, data['data'][0]['playResponsible']);
      AppPreference.setString(StringConstant.betaVersion, data['data'][0]['betaVersion']);
      AppPreference.setString(StringConstant.betaTransaction, data['data'][0]['betaTransaction']);
      AppPreference.setBool(StringConstant.autoUpdate, data['data'][0]['autoUpdate']);
      betaVersion = await AppPreference.getString(StringConstant.betaVersion);
      betaTransaction = await AppPreference.getString(StringConstant.betaTransaction);
      autoUpdate = await AppPreference.getBool(StringConstant.autoUpdate);
    //  deviceToken=await notificationService.getDeviceToken();
      minApplicableBonus=data['allowedBonus'];
      // if (kDebugMode) {
      //   print("userTeamName $userTeamName");
      // }
      if(!isClosed)emit(DashboardUserData(userData));
    }
  }
   //get api function of fetchUser and manage in various states
   final DrawerRepo drawerRepo=DrawerRepo();
   Future<void> fetchUser() async {
     userId = await AppPreference.getString(StringConstant.userId);
     try {
       emit(DashboardLoading());
       final data = await drawerRepo.userData(userId);
       if (data.status == 200 || data.status == 201) {

         AppPreference.setString(StringConstant.profileCompletePercentage, data.percentage?.percentage.toString());
         AppPreference.setBool(StringConstant.aadharVerifyStatus, data.data?.accountDetails?.aadharVerifyStatus);
         AppPreference.setString(StringConstant.aadharStatus, data.data?.accountDetails?.aadharStatus);
         AppPreference.setString(StringConstant.roles, data.data?.roles);
         aadharStatus = await AppPreference.getString(StringConstant.aadharStatus);
         panVerifyStatus= data.data?.accountDetails?.panVerifyStatus??false;
         minApplicableBonus=data.allowedBonus;
         userWalletBonus=data.data?.accountDetails?.bonus;
         emit(DashboardUserData(data));
       } else {
         emit(DashboardError(data.message ?? StringConstant.internalServerError));
       }
     } catch (e) {
       if(!isClosed)emit(DashboardError(StringConstant.internalServerError));
     }
   }
}

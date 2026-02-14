import 'dart:io';
import 'package:bloc/bloc.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/banner_model.dart';
import 'package:fantasy_app/Model/get_ticket_user_model.dart';
import 'package:fantasy_app/Model/sport_model.dart';
import 'package:fantasy_app/Model/user_details_model.dart';
import 'package:fantasy_app/Model/user_stats_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Utils/url_keys.dart';
import 'package:fantasy_app/all_repo/drawer_repo.dart';
import 'package:fantasy_app/all_repo/referal_repo.dart';
import 'package:fantasy_app/main.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;
part 'drawer_state.dart';

class DrawerCubit extends Cubit<DrawerState> {
  final DrawerRepo drawerRepo;
  DrawerCubit(this.drawerRepo) : super(DrawerInitial());
  bool isLoading= true;
  UserDetailsModel userDetails=UserDetailsModel();
  IO.Socket? socket;
  GetTicketUserModel getTicketUserModel=GetTicketUserModel();
  bool isQuerySelect = false;
  String? ticketId;
  String? token;
  String userDetailsKey="";
  String userStats="";
  String userSkillScoreStats="";
  final cacheManager = CacheManagerLocalData();
  //initial state function to get DrawerAPI state
  api(){
    emit(DrawerAPI());
  }
 //notification state
  changeNotification(bool val){
    emit(EnableNotification(val));
  }
  //get api function of fetchUser and manage in various states
  Future<void> fetchUser() async {
    userId = await AppPreference.getString(StringConstant.userId);
    try {
      emit(DrawerLoading(isLoading));
      final data = await drawerRepo.userData(userId);
      if (data.status == 200 || data.status == 201) {
        userDetails= data;
        minApplicableBonus=data.allowedBonus;
        userWalletBonus=data.data?.accountDetails?.bonus;
        profileCompletePercentage=data.percentage?.percentage.toString();
        AppPreference.setString(StringConstant.profileCompletePercentage, profileCompletePercentage);
        AppPreference.setBool(StringConstant.aadharVerifyStatus, userDetails.data?.accountDetails?.aadharVerifyStatus);
       // AppPreference.setString(StringConstant.aadharStatus, data.data?.first.aadharStatus);
        aadharStatus = await AppPreference.getString(StringConstant.aadharStatus);
        emit(DrawerLoaded(data));
      } else {
        print("data.message ${data.message}");
        emit(DrawerError(data.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      print("data.message e ${e}");
      emit(DrawerError(StringConstant.internalServerError));
    }
  }
  //get api function of fetchUserWithStats and manage in various states
  Future<void> fetchUserWithStats(dynamic userId,dynamic list) async {
    userDetailsKey = "user_details_$userId";
    userStats = "user_stats_$userId";
    try {
      emit(DrawerLoading(isLoading));
      // // Check if cache exists AND is still valid
      if (cacheManager.isValid(userDetailsKey, 5)) {
        emit(DrawerUserStatsLoaded(cacheManager.getData(userDetailsKey),cacheManager.getData(userStats)));
        return;
      }
      final referalRepo=ReferalRepo();
      final data = await drawerRepo.userData(userId);
        await referalRepo.referalCode();
      if (data.status == 200 || data.status == 201) {
        userDetails= data;
        cacheManager.storeData(userDetailsKey, userDetails);
        minApplicableBonus=data.allowedBonus;
        userWalletBonus=data.data?.accountDetails?.bonus;
        AppPreference.setBool(StringConstant.aadharVerifyStatus, userDetails.data?.accountDetails?.aadharVerifyStatus);
        fetchUserStats(data,userId,list);
      } else {
        emit(DrawerError(data.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      emit(DrawerError(StringConstant.internalServerError));
    }
  }
  //get api function of fetchUserStats and manage in various states
  Future<void> fetchUserStats(var data,dynamic userId,dynamic list) async {
    try {
      emit(DrawerLoading(isLoading));
      UserStatsModel userStatsModel = await drawerRepo.userStats(userId,list);
      if (userStatsModel.status == 200 || userStatsModel.status == 201) {
        cacheManager.storeData(userStats, userStatsModel);
        emit(DrawerUserStatsLoaded(data,userStatsModel));
      } else {
        emit(DrawerError(userStatsModel.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      emit(DrawerError(StringConstant.internalServerError));
    }
  }

  //get api function of userSkillScore and manage in various states
  Future<void> userSkillScore(dynamic userId) async {
    try {
      userSkillScoreStats='userSkillScore_$userId';
      emit(DrawerLoading(isLoading));
      if (cacheManager.isValid(userSkillScoreStats, 5)) {
        emit(DrawerUserStatsLoaded(cacheManager.getData(userSkillScoreStats),cacheManager.getData(userSkillScoreStats)));
        return;
      }
      UserStatsModel userStatsModel = await drawerRepo.userSkillScore(userId);
      if (userStatsModel.status == 200 || userStatsModel.status == 201) {
        cacheManager.storeData(userSkillScoreStats, userStatsModel);
        emit(DrawerUserStatsLoaded(userStatsModel,userStatsModel));
      } else {
        emit(DrawerError(userStatsModel.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      emit(DrawerError(StringConstant.internalServerError));
    }
  }
  //get api function of uploadProfileImage and manage in various states
  Future<void> uploadProfileImage(String filePath,UserStatsModel user) async {
    try {
      final file = File(filePath);
      final int fileSizeInBytes = await file.length();  // Get file size in bytes
      final double fileSizeInMB = fileSizeInBytes / (1024 * 1024);  // Convert bytes to MB
      // Check if file size exceeds 10 MB
      if (fileSizeInMB > 10) {
        emit(DrawerErrorImage("File size exceeds 10 MB. Please select a smaller file."));
        return;
      }
      // Proceed with upload if the file size is valid
      emit(DrawerLoading(true));
      final data = await drawerRepo.updateProfileImage(filePath);
      if (data.status == 200 || data.status == 201) {
        CacheManagerLocalData cache=CacheManagerLocalData();
        cache.removeCache();
        emit(DrawerUserStatsLoaded(data,user));

      } else {
        emit(DrawerErrorImage(data.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      emit(DrawerErrorImage(StringConstant.internalServerError));
    }
  }
  //get api function of updateProfileDetails and manage in various states
  Future<void> updateProfileDetails(String email,String number,String name,String gender,String dob) async {
    try {
      emit(DrawerLoading(isLoading));
      final data = await drawerRepo.userDataUpdate(email,number,name,gender,dob);
      if (data.status == 200 || data.status == 201) {
        emit(DrawerLoaded(data));
      }
      else {
        emit(DrawerError(data.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      emit(DrawerError(StringConstant.internalServerError));
    }
  }
  //get api function of updateNumberDetails and manage in various states
  Future<void> updateNumberDetails(String number,BuildContext context) async {
    try {
      emit(DrawerLoading(isLoading));
      final data = await drawerRepo. userNumberUpdate(number);
      if (data.status == 200 || data.status == 201) {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setBool('isLoggedIn', true);
        AppPreference.setString(StringConstant.profilePhoto, data.data?.profilePhoto.toString());
        callNextScreenAndClearStack(context, AppRoute.dashBoardViewPage,
            argument: {'index': 0});
        showTopSnackBar(context, StringConstant.loginSuccess, sucessToast);
        emit(DrawerLoaded(data));
      }
      else {
        emit(DrawerError(data.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      emit(DrawerError(StringConstant.internalServerError));
    }
  }
  //get api function of updateEmailDetails and manage in various states
  Future<void> updateEmailDetails(String email) async {
    try {
      emit(DrawerLoading(isLoading));
      final data = await drawerRepo.userEmailUpdate(email);
      if (data.status == 200 || data.status == 201) {
        emit(DrawerLoaded(data));
      }
      else {
        emit(DrawerError(data.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      emit(DrawerError(StringConstant.internalServerError));
    }
  }
  //loadUserName to update and get data
  Future<void> loadUserName() async {
    try {

      String? name = await AppPreference.getString(StringConstant.userName);
      String? profilePhoto =
          await AppPreference.getString(StringConstant.profilePhoto);
      dynamic balance = await AppPreference.getString(StringConstant.balance);
      String? ticketId = await AppPreference.getString(StringConstant.ticketId);
      String? skillScore = await AppPreference.getString(StringConstant.userSkillScore);
      bool? aadharVerifyStatus = await AppPreference.getBool(StringConstant.aadharVerifyStatus);
      profileCompletePercentage=await AppPreference.getString(StringConstant.profileCompletePercentage);
      Map<String, dynamic> data = {
        "username": name ?? '',
        "profilePhoto": profilePhoto ?? '',
        "balance": balance ?? 0  ,
        "ticketId": ticketId ?? '',
        "skillScore": skillScore ?? '0'  ,
        "aadharVerifyStatus": aadharVerifyStatus ?? false ,
      };
      emit(DrawerLoaded(data));
    } catch (e) {
      emit(DrawerError(StringConstant.internalServerError));
    }
  }
  //gender selection and update ui
  void selectGender(String gender) {
    emit(GenderState(gender));
  }
  //setDateOfBirth and update ui
  void setDateOfBirth(String date) {
    emit(DateState( date));
  }
  //isQuerySelected index and update ui
  void isQuerySelected(int index) {
    emit(SupportQueryState(selectedIndex: index));
  }
  void expandWidget(bool isExpanded) {
    isExpanded = !isExpanded;
    emit(ExpandedState(isExpanded));
  }
  //get query options
  String getQueryType(int index) {
    switch (index) {
      case 0:
        return "General";
      case 1:
        return "Sales";
      case 2:
        return "Technical";
      case 3:
        return "Deposits";
      case 4:
        return "Withdrawals";
      default:
        return "Unknown";
    }
   }
  //get api function of createTicketSupport and manage in various states
  Future<void> createTicketSupport(String query,String commentText,String image ) async {
    try {
      emit(DrawerLoading(isLoading));
      final data = await drawerRepo.createTickets(query,commentText, image);
      if (data.status == 200 || data.status == 201) {
        AppPreference.setString(StringConstant.ticketId, data.data?.first.ticketId);
        getTicketDetails(data.data?.first.ticketId);
        emit(SupportLoaded(data));
      }
      else {
        emit(DrawerError(data.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      emit(DrawerError(StringConstant.internalServerError));
    }
  }
  //get api function of getTicketDetails and manage in various states
  Future<void> getTicketDetails(dynamic ticketId) async {
    try {
      emit(DrawerLoading(isLoading));
      final data = await drawerRepo.getUserTicket(ticketId);
      if (data.status == 200 || data.status == 201) {
        getTicketUserModel=data;
        emit(SupportChat(data));
      }
      else {
        emit(DrawerError(data.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      emit(DrawerError(StringConstant.internalServerError));
    }
  }
  //get api function of getAllTicketDetails and manage in various states
  Future<void> getAllTicketDetails() async {
    try {
      emit(DrawerLoading(isLoading));
      final data = await drawerRepo.getUserAllTicket();
      if (data.status == 200 || data.status == 201) {
        emit(SupportChat(data));
      }
      else {
        emit(DrawerError(data.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      emit(DrawerError(StringConstant.internalServerError));
    }
  }
  //get api function of faqSupportApi and manage in various states
  Future<void> faqSupportApi() async {
    try {
      emit(DrawerLoading(isLoading));
      final data = await drawerRepo.faqSupport();
      if (data.status == 200 || data.status == 201) {
        emit(SupportChat(data));
      }
      else {
        emit(DrawerError(data.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      emit(DrawerError(StringConstant.internalServerError));
    }
  }
  //get api function of sendCommentDetails and manage in various states
  Future<void> sendCommentDetails(String comments,String image) async {
    try {
      emit(DrawerLoading(isLoading));
      final data = await drawerRepo.sendComments(comments,image);
      if (data.ticketId != null ) {
        getTicketDetails(data.ticketId );
        emit(SupportLoaded(data));
      }
      else {
        emit(DrawerError(StringConstant.internalServerError));
      }
    } catch (e) {
      emit(DrawerError(StringConstant.internalServerError));
    }
  }
  //image selection update ui
  void selectImage(File image) {
    emit(ImageSelectedState(image));
  }

  //message socket for real time messaging
  Future<void> initializeSocketConnection() async {
    token = await AppPreference.getString(StringConstant.authToken);
    var socketHeader=getSocketHeaders(token??'');
    socket = IO.io("${UrlKeys.mainUrl}/", <String, dynamic>{
      'transports': ['websocket'],
      'auth': socketHeader,
    });
    socket?.on('connect', (_) {
      // if (kDebugMode) {
      //   print('Connected to WebSocket');
      // }
    });
    socket?.on('connect_error', (data) {
      // if (kDebugMode) {
      //   print('Connection Error: $data');
      // }
    });
    // Listening for "addComment" event from the server
    socket?.on(ApiConstant.supportChatAddCommentSocket, (data) {
      getTicketUserModel.data?.comments?.add(Comments.fromJson(data)); // Update the comments
      emit(SupportChat(getTicketUserModel)); // Emit updated state
      // if (kDebugMode) {
      //   print('Received comment: $data');
      // }
    });
  }
  // sendCommentDetail in socket
  Future<void> sendCommentDetail(String? commentText, String? imageUrl) async {
    ticketId=await AppPreference.getString(StringConstant.ticketId);
    final comment = {
      "ticketId": ticketId, // Pass the correct ticketId
      "commentText": commentText ?? "",
      "imageUrl": imageUrl=="" || imageUrl == null ? null : imageUrl,
      "isAdmin": false,
      "createdAt": DateTime.now().toIso8601String(),
      "isReadByAdmin": false,
      "isReadByUser": true,
    };
    // Emit the event to the server
    socket?.emit(ApiConstant.supportChatAddCommentSocket, comment);
  }
  // Close the socket connection when the Cubit is closed
  @override
  Future<void> close() {
    socket?.disconnect();
    return super.close();
  }
  // Sign out with google
  // final FirebaseAuth firebaseAuth = FirebaseAuth.instance;
  final GoogleSignIn googleSignIn = GoogleSignIn();
  //get api function of deleteAccount and manage in various states
  Future<void> deleteAccount(String msg,BuildContext context) async {
    try {
      emit(DrawerLoading(isLoading));
      final data = await drawerRepo.deleteAccount(msg);
      if (data.status == 200 || data.status == 201) {
        callNextScreenAndClearStack(context, AppRoute.loginWidgetPage);
        SharedPreferences prefs =
        await SharedPreferences.getInstance();
        await prefs.setBool('isLoggedIn', false);
        // await firebaseAuth.signOut();
        await googleSignIn.signOut();
        // await FirebaseAuth.instance.signOut();
        userName="";userId="";profileImage="";initialTab=0;aadharVerifyStatus=false;webViewData={};
        userTeamName="";
        sportModel=SportModel();
        bannerModel=BannerModel();
        await AppPreference.clearPreference();
        emit(DeleteSuccess(data));
      }
      else {
        emit(DrawerError(data.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      emit(DrawerError(StringConstant.internalServerError));
    }
  }
  //get api function of user level and manage in various states
  Future<void> level() async {
    try {
      emit(DrawerLoading(isLoading));
      final data = await drawerRepo.levelApi();
      if (data.status == 200 || data.status == 201) {
        emit(DrawerLoaded(data));
      }
      else {
        emit(DrawerError( StringConstant.internalServerError));
      }
    } catch (e) {
      emit(DrawerError(StringConstant.internalServerError));
    }
  }
  //get api function of sentOtpToEmail and manage in various states
  Future<void> sentOtpToEmail(BuildContext context,String email) async {
    try {
      emit(DrawerLoading(isLoading));
      Map<String,dynamic> formData={"email":email};
      final data = await drawerRepo.sendEmailOtp(formData);
      if (data.status == 200 || data.status == 201) {
        emit(DrawerOtpSentSucess(data.message??''));
      }
      else {
        emit(DrawerError(data.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      emit(DrawerError(StringConstant.internalServerError));
    }
  }
  //get api function of verifyEmailOtp and manage in various states
  Future<void> verifyEmailOtp(Map<String,String> formData,BuildContext context) async {
    try {
      emit(DrawerLoading(isLoading));
      final data = await drawerRepo.verifyEmailOtp(formData);
      if (data.status == 200 || data.status == 201) {
        emit(EmailOtpVerifySucess(data));
      }
      else {
        emit(DrawerError(data.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      emit(DrawerError(StringConstant.internalServerError));
    }
  }
  //get api function reopenTicket and manage in various states
  Future<void> reopenTicket(Map<String,String> formData) async {
    try {
      emit(DrawerLoading(isLoading));
      final data = await drawerRepo.reopenTicket(formData);
      if (data.status == 200 || data.status == 201) {
        emit(DrawerLoaded(data));
      }
      else {
        emit(DrawerError(data.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      emit(DrawerError(StringConstant.internalServerError));
    }
  }
  //get api function reopenTicket and manage in various states
  Future<void> supportRating(dynamic ticketId, dynamic rating) async {
    try {
      emit(DrawerLoading(isLoading));
      final data = await drawerRepo.supportRating(ticketId,rating);
      if (data.status == 200 || data.status == 201) {
        emit(DrawerLoaded(data));
      }
      else {
        emit(DrawerError(data.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      emit(DrawerError(StringConstant.internalServerError));
    }
  }
  void isImageSelect(File file,int type,int docType) {
    emit(KycDocumentImageSelectState(type, file,docType));
  }

  //Upload Manual Document images api function and manage in various states
  Future<void> uploadManualDocumentImages(String filePath1,String filePath2,int type,) async{
    try{
      emit(DrawerProcessing());
      final  data= await drawerRepo.updateAadhaarImage(filePath1, filePath2,type);
      if(data.status == ApiConstant.sucess1 || data.status == ApiConstant.sucess2){
        fetchUser();
      }else{
        emit(DrawerError(data.message??StringConstant.internalServerError));
      }
    }catch(e){
      emit(DrawerError(StringConstant.internalServerError));
    }
  }

}

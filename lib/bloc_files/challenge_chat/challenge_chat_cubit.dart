import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:bloc/bloc.dart';
import 'package:fast_contacts/fast_contacts.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
// import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/challenge_joined_user_model.dart';
import 'package:fantasy_app/Model/challenge_suggest_user_model.dart';
import 'package:fantasy_app/Model/common_model.dart';
import 'package:fantasy_app/Model/user_details_model.dart';
import 'package:fantasy_app/Utils/app_utils.dart';
import 'package:fantasy_app/Utils/url_keys.dart';
import 'package:fantasy_app/all_repo/challenge_chat_repo.dart';
import 'package:fantasy_app/all_repo/create_team_repo.dart';
import 'package:fantasy_app/main.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;

part 'challenge_chat_state.dart';

class ChallengeChatCubit extends Cubit<ChallengeChatState> {
  final ChallengeChatRepo challengeChatRepo;
  io.Socket? socket;
  String? token;
  ChallengeJoinedUserModel challengeJoinedUserModel=ChallengeJoinedUserModel();
  ChallengeSuggestUserModel challengeSuggestUserModel=ChallengeSuggestUserModel();

  ChallengeChatCubit(this.challengeChatRepo) : super(ChallengeChatInitial());
  //Emit the api calling state
  Future<void> callApi() async {
    emit(ChallengeApiCallingState());
  }
  //Get Chat List Api
  Future<void> getChatList() async {
    try {
      emit(ChallengeChatLoadingState());
      challengeJoinedUserModel = await challengeChatRepo.getChatList();
      if (challengeJoinedUserModel.status == ApiConstant.sucess2 ||
          challengeJoinedUserModel.status == ApiConstant.sucess1) {
        //emit(ChallengeChatSucessState(data));
        /*data.data?.sort((a, b) {
          bool aIsAccept =
              (a.isAccepted ?? false) || (a.groupMembers?.length ?? 0) > 0;
          bool bIsAccept =
              (b.isAccepted ?? false) || (b.groupMembers?.length ?? 0) > 0;
          // Check if the chatArray's first item `fromUserID` is different from `userId`
          bool aHasDifferentUserId = (a.chatArray?.isNotEmpty ?? false) &&
              (a.chatArray?.first.fromUserId != userId);
          bool bHasDifferentUserId = (b.chatArray?.isNotEmpty ?? false) &&
              (b.chatArray?.first.fromUserId != userId);
          if (aHasDifferentUserId && !bHasDifferentUserId) return -1;
          if (!aHasDifferentUserId && bHasDifferentUserId) return 1;

          // If both items have the same `fromUserID` condition, use the accepted status as a secondary condition
          if (aIsAccept == bIsAccept) return 0;
          return aIsAccept ? 1 : -1;
        });*/
        getChallengeSuggestUser(challengeJoinedUserModel);
      } else {
        emit(ChallengeChatErrorState(challengeJoinedUserModel.message ?? ''));
      }
    } catch (e) {
      emit(ChallengeChatErrorState(StringConstant.internalServerError));
    }
  }
  //Get Challenge Suggested User Api
  Future<void> getChallengeSuggestUser(ChallengeJoinedUserModel chatData) async {
    try {
      emit(ChallengeChatLoadingState());
      challengeSuggestUserModel =
          await challengeChatRepo.getChallengeSuggestUserList();
      if (challengeSuggestUserModel.status == ApiConstant.sucess2 ||
          challengeSuggestUserModel.status == ApiConstant.sucess1) {
        emit(ChallengeChatSucessState(chatData, challengeSuggestUserModel));
      } else {
        emit(ChallengeChatErrorState(challengeSuggestUserModel.message ?? ''));
      }
    } catch (e) {
      emit(ChallengeChatErrorState(StringConstant.internalServerError));
    }
  }
  //Send Challenge Chat Request Api
  Future<void> sendChallengeRequest(String userId, String from) async {
    try {
      emit(ChallengeChatLoadingState());
      CommonModel data = await challengeChatRepo.sendChallengeRequest(userId);
      if (data.status == ApiConstant.sucess2 ||
          data.status == ApiConstant.sucess1) {
        emit(ChallengeRequestSendSucess(data, from));
      } else {
        emit(ChallengeChatErrorState(data.message ?? ''));
      }
    } catch (e) {
      emit(ChallengeChatErrorState(StringConstant.internalServerError));
    }
  }
  //Get Challenge Chat History Api
  Future<void> userChatHistory(String userId,Map<String,dynamic> formData) async {
    try {
      emit(ChallengeChatLoadingState());
       challengeJoinedUserModel =
          await challengeChatRepo.userChallengeChatHistory(userId,formData);
      if (challengeJoinedUserModel.status == ApiConstant.sucess2 ||
          challengeJoinedUserModel.status == ApiConstant.sucess1) {
        emit(ChallengeChatSucessState(challengeJoinedUserModel, ChallengeSuggestUserModel()));
      } else {
        emit(ChallengeChatErrorState(challengeJoinedUserModel.message ?? ''));
      }
    } catch (e) {
      emit(ChallengeChatErrorState(StringConstant.internalServerError));
    }
  }
  //GetMore Challenge Chat History Api
  Future<void> getMoreUserChatHistory(String userId,Map<String,dynamic> formData) async {
    try {
      emit(ChallengeChatLoadMoreLoadingState());
       ChallengeJoinedUserModel data =
          await challengeChatRepo.userChallengeChatHistory(userId,formData);
      if (data.status == ApiConstant.sucess2 ||
          data.status == ApiConstant.sucess1) {
        emit(ChallengeChatSucessState(data, ChallengeSuggestUserModel()));
      } else {
        emit(ChallengeChatErrorState(data.message ?? ''));
      }
    } catch (e) {
      emit(ChallengeChatErrorState(StringConstant.internalServerError));
    }
  }
  //Accept chat Challenge Api
  Future<void> acceptChallengeRequest(String userId, String from) async {
    try {
      emit(ChallengeChatLoadingState());
      CommonModel data = await challengeChatRepo.acceptChallengeRequest(userId);
      if (data.status == ApiConstant.sucess2 ||
          data.status == ApiConstant.sucess1) {
        emit(ChallengeRequestSendSucess(data, from));
      } else {
        emit(ChallengeChatErrorState(data.message ?? ''));
      }
    } catch (e) {
      emit(ChallengeChatErrorState(StringConstant.internalServerError));
    }
  }
  //Accept Group chat Challenge Api
  Future<void> acceptChallengeGroupRequest(String userId, String from) async {
    try {
      emit(ChallengeChatLoadingState());
      CommonModel data = await challengeChatRepo.acceptChallengeGroupRequest(userId);
      if (data.status == ApiConstant.sucess2 ||
          data.status == ApiConstant.sucess1) {
        emit(ChallengeRequestSendSucess(data, from));
      } else {
        emit(ChallengeChatErrorState(data.message ?? ''));
      }
    } catch (e) {
      emit(ChallengeChatErrorState(StringConstant.internalServerError));
    }
  }
  //Search Challenge User Api
  Future<void> searchUser(String searchQuery) async {
    try {
      emit(ChallengeChatLoadingState());
      ChallengeSuggestUserModel data =
          await challengeChatRepo.searchUser(searchQuery);
      if (data.status == ApiConstant.sucess2 ||
          data.status == ApiConstant.sucess1) {
        emit(ChallengeChatSucessState(ChallengeJoinedUserModel(), data));
      } else {
        emit(ChallengeChatErrorState(data.message ?? ''));
      }
    } catch (e) {
      emit(ChallengeChatErrorState(StringConstant.internalServerError));
    }
  }
  //Ignore Chat Challenge Request Api
  Future<void> ignoreChallengeRequest(String chatId, String from) async {
    try {
      emit(ChallengeChatLoadingState());
      CommonModel data = await challengeChatRepo.ignoreChallengeRequest(chatId);
      if (data.status == ApiConstant.sucess2 ||
          data.status == ApiConstant.sucess1) {
        emit(ChallengeRequestSendSucess(data, from));
      } else {
        emit(ChallengeChatErrorState(data.message ?? ''));
      }
    } catch (e) {
      emit(ChallengeChatErrorState(StringConstant.internalServerError));
    }
  }
  //Remove Special Character from the phone number
  String cleanPhoneNumber(String phoneNumber) {
    try{
      String cleanedNumber = phoneNumber.replaceAll(RegExp(r'\D'), '');
      if (cleanedNumber.length == 12 && cleanedNumber.startsWith('91')) {
        cleanedNumber = cleanedNumber.substring(2);
      }
      return cleanedNumber;
    }catch(e){
      return '';
    }
  }
  //Get Device Phone Book Contacts
  Future<void> getContacts(BuildContext context) async {
    try{
      if(await AppPreference.getBool(StringConstant.isPhoneBookSave)??false){
        String savePhoneBook=await AppPreference.getString(StringConstant.phoneBook)??'';
        Map<String, dynamic> formData = jsonDecode(savePhoneBook);
        uploadContactToServer(formData);
        List<Contact> contacts = await AppUtils().getContacts(context);
        List<String> numberList = [];
        for (Contact c in contacts) {
          for (var phone in c.phones) {
            numberList.add(cleanPhoneNumber(phone.number));
          }
        }
        Map<String, dynamic> data = {"contacts": numberList};
        String phoneBook=jsonEncode(data);
        log(phoneBook);

        if(await AppPreference.setString(StringConstant.phoneBook, phoneBook)){
          AppPreference.setBool(StringConstant.isPhoneBookSave, true);
        } else{
          AppPreference.setBool(StringConstant.isPhoneBookSave, false);
        }
      }else{
        emit(ChallengeChatLoadingState());
        List<Contact> contacts = await AppUtils().getContacts(context);
        List<String> numberList = [];
        for (Contact c in contacts) {
          for (var phone in c.phones) {
            numberList.add(cleanPhoneNumber(phone.number));
          }
        }
        Map<String, dynamic> formData = {"contacts": numberList};
        String phoneBook=jsonEncode(formData);
        if(await AppPreference.setString(StringConstant.phoneBook, phoneBook) && formData.isNotEmpty){
          AppPreference.setBool(StringConstant.isPhoneBookSave, true);
        } else{
          AppPreference.setBool(StringConstant.isPhoneBookSave, false);
        }
        uploadContactToServer(formData);
      }
    }catch(e){
      //print(e.toString());
    }
  }
  //Upload PhoneBook Contact to Server Api
  Future<void> uploadContactToServer(Map<String, dynamic> formData) async {
    try {
      emit(ChallengeChatLoadingState());
      ChallengeSuggestUserModel data =
          await challengeChatRepo.uploadContact(formData);
      if (data.status == ApiConstant.sucess2 ||
          data.status == ApiConstant.sucess1) {
        emit(ChallengeChatSucessState(ChallengeJoinedUserModel(), data));
      } else {
        emit(ChallengeChatErrorState(data.message ?? ''));
      }
    } catch (e) {
      emit(ChallengeChatErrorState(StringConstant.internalServerError));
    }
  }
  //Emit a state when select Group Member
  Future<void> selectGroupMember(String selectId,UserData userData) async{
    emit(ChallengeSelectGroupMember(selectId,userData));
  }
  //Exit from the chat Challenge Api
  Future<void> exitChallengeChat(String chatId, String from) async {
    try {
      emit(ChallengeChatLoadingState());
      CommonModel data = await challengeChatRepo.exitChallengeChat(chatId);
      if (data.status == ApiConstant.sucess2 ||
          data.status == ApiConstant.sucess1) {
        emit(ChallengeRequestSendSucess(data, from));
      } else {
        emit(ChallengeChatErrorState(data.message ?? ''));
      }
    } catch (e) {
      emit(ChallengeChatErrorState(StringConstant.internalServerError));
    }
  }
  //Create Challenge Group Api
  Future<void> createChatGroup(String filePath,Map<String,dynamic> formData) async {
    try {
      emit(ChallengeChatLoadingState());
      ChallengeJoinedUserModel data = await challengeChatRepo.createChatGroup(filePath,formData);
      if (data.status == ApiConstant.sucess2 ||
          data.status == ApiConstant.sucess1) {
        emit(ChallengeRequestSendSucess(data, 'createGroup'));
      } else {
        emit(ChallengeChatErrorState(data.message ?? ''));
      }
    } catch (e) {
      emit(ChallengeChatErrorState(StringConstant.internalServerError));
    }
  }
  //Edit Challenge Group Api
  Future<void> editChatGroup(String filePath,Map<String,dynamic> formData,String chatId) async {
    try {
      emit(ChallengeChatLoadingState());
      ChallengeJoinedUserModel data = await challengeChatRepo.editChatGroup(filePath,chatId,formData);
      if (data.status == ApiConstant.sucess2 ||
          data.status == ApiConstant.sucess1) {
        emit(ChallengeRequestSendSucess(data, 'editGroup'));
      } else {
        emit(ChallengeChatErrorState(data.message ?? ''));
      }
    } catch (e) {
      emit(ChallengeChatErrorState(StringConstant.internalServerError));
    }
  }
  //Mute Challenge Chat Api
  Future<void> muteChallengeChat(String chatId, String from) async {
    try {
      emit(ChallengeChatLoadingState());
      CommonModel data = await challengeChatRepo.muteChallengeChat(chatId);
      if (data.status == ApiConstant.sucess2 || data.status == ApiConstant.sucess1) {
        emit(ChallengeRequestSendSucess(data, from));
      } else {
        emit(ChallengeChatErrorState(data.message ?? ''));
      }
    } catch (e) {
      emit(ChallengeChatErrorState(StringConstant.internalServerError));
    }
  }
  //Block Challenge Chat User Api
  Future<void> blockChallengeChatUser(String chatId, String from) async {
    try {
      emit(ChallengeChatLoadingState());
      CommonModel data = await challengeChatRepo.blockChallengeChatUser(chatId);
      if (data.status == ApiConstant.sucess2 || data.status == ApiConstant.sucess1) {
        emit(ChallengeRequestSendSucess(data, from));
      } else {
        emit(ChallengeChatErrorState(data.message ?? ''));
      }
    } catch (e) {
      emit(ChallengeChatErrorState(StringConstant.internalServerError));
    }
  }
  //UnBlock Challenge Chat User Api
  Future<void> unBlockChallengeChatUser(String chatId, String from) async {
    try {
      emit(ChallengeChatLoadingState());
      CommonModel data = await challengeChatRepo.unBlockChallengeChatUser(chatId);
      if (data.status == ApiConstant.sucess2 || data.status == ApiConstant.sucess1) {
        emit(ChallengeRequestSendSucess(data, from));
      } else {
        emit(ChallengeChatErrorState(data.message ?? ''));
      }
    } catch (e) {
      emit(ChallengeChatErrorState(StringConstant.internalServerError));
    }
  }
  //Emit state Select Image from the Gallery
  Future<void> selectImage(String type,File image) async{
    emit(ChallengeSelectGroupImage(type, image));
  }
  //Search a contact from the contact list
  Future<void> searchContacts(String searchQuery,ChallengeSuggestUserModel usersModel) async{
    List<UserData>? filterModel;
    if (searchQuery.isEmpty || searchQuery =="") {
      filterModel = usersModel.data; // If the search query is empty, show full list
    } else {
      filterModel=usersModel.data?.where((user) => user.username.toString().toLowerCase().contains(searchQuery.toLowerCase()) || user.mobileNumber.toString().contains(searchQuery)).toList();
    }
     emit(ChallengeFilterContact(ChallengeSuggestUserModel(data: filterModel)));
  }
  //Add Member into the Challenge Group Api
  Future<void> addMemberInGroup(Map<String,dynamic> formData,String chatId) async{
    try{
      emit(ChallengeChatLoadingState());
      ChallengeJoinedUserModel data=await challengeChatRepo.addGroupMember(chatId, formData);
      if(data.status==ApiConstant.sucess1 || data.status==ApiConstant.sucess2){
        emit(ChallengeChatAddMemberState(data));
      }else{
        emit(ChallengeChatErrorState(data.message??''));
      }
    }catch(e){
      emit(ChallengeChatErrorState(StringConstant.internalServerError));
    }
  }
  //Make Group user Group Admin Api
  Future<void> makeGroupAdmin(String userId, String from,String chatId) async {
    try {
      emit(ChallengeChatLoadingState());
      CommonModel data = await challengeChatRepo.makeAGroupAdmin(userId,chatId);
      if (data.status == ApiConstant.sucess2 ||
          data.status == ApiConstant.sucess1) {
        emit(ChallengeRequestSendSucess(data, from));
      } else {
        emit(ChallengeChatErrorState(data.message ?? ''));
      }
    } catch (e) {
      emit(ChallengeChatErrorState(StringConstant.internalServerError));
    }
  }
  //Remove Challenge Group member from the group api
  Future<void> removeUserFromTheGroup(String userId, String from,String chatId) async {
    try {
      emit(ChallengeChatLoadingState());
      CommonModel data = await challengeChatRepo.removeUserFromTheGroup(userId,chatId);
      if (data.status == ApiConstant.sucess2 ||
          data.status == ApiConstant.sucess1) {
        emit(ChallengeRequestSendSucess(data, from));
      } else {
        emit(ChallengeChatErrorState(data.message ?? ''));
      }
    } catch (e) {
      emit(ChallengeChatErrorState(StringConstant.internalServerError));
    }
  }
  //Join the Challenge Contest api
  Future<void> joinContest(List<String> teamId,String contestId,String entryFee,String matchId) async {
    try {
      CreateTeamRepo createTeamRepo = CreateTeamRepo();
      emit(ChallengeChatLoadingState());
      Map<String, dynamic> teamIdList={"teamIds":teamId,"entryfee":entryFee,"matchId":matchId};
      CommonModel commonModel = await createTeamRepo.joinContest(contestId,teamIdList);

      if(commonModel.status==ApiConstant.sucess2 || commonModel.status==ApiConstant.sucess1){
        AppPreference.setString(StringConstant.balance, commonModel.balance);
        emit(ChallengeJoinContestState(commonModel));
      }else{
        emit(ChallengeChatErrorState(commonModel.message??''));
      }
    } catch (e) {
      emit(ChallengeChatErrorState(StringConstant.internalServerError));
    }
  }
  //Group setting only admin can send Message api
  Future<void> onlyAdminCanSendMessage(String chatId, String from) async {
    try {
      emit(ChallengeChatLoadingState());
      CommonModel data = await challengeChatRepo.onlyAdminSendChat(chatId);
      if (data.status == ApiConstant.sucess2 || data.status == ApiConstant.sucess1) {
        emit(ChallengeRequestSendSucess(data, from));
      } else {
        emit(ChallengeChatErrorState(data.message ?? ''));
      }
    } catch (e) {
      emit(ChallengeChatErrorState(StringConstant.internalServerError));
    }
  }
  //Read Message api
  Future<void> readChatMessages(String chatId, String from,int messageCount) async {
    try {
      //emit(ChallengeChatLoadingState());
      CommonModel data = await challengeChatRepo.readChallengeChatMessages(chatId);
      if (data.status == ApiConstant.sucess2 || data.status == ApiConstant.sucess1) {
        unReadChallenge=unReadChallenge-messageCount;
        //emit(ChallengeRequestSendSucess(data, from));
      } else {
        //emit(ChallengeChatErrorState(data.message ?? ''));
      }
    } catch (e) {
      //emit(ChallengeChatErrorState(StringConstant.internalServerError));
    }
  }
  //Initialize Socket for chat Details
  Future<void> initializeSocketConnectionForChatDetails() async {
    try{
      token = await AppPreference.getString(StringConstant.authToken);
      var socketHeader=getSocketHeaders(token??'');
      socket = io.io('${UrlKeys.mainUrl}/', <String, dynamic>{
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
      socket?.on(ApiConstant.challengeChatDetailsSocket, (data) {
        String chatId=challengeJoinedUserModel.data?.first.sId??'';
        challengeJoinedUserModel=ChallengeJoinedUserModel(data: [ChallengeJoinedUser.fromJson(data['data'])]); // Update the comments
        // if (kDebugMode) {
        //   print('Received comment: $data');
        // }
        if(chatId==challengeJoinedUserModel.data?.first.sId){
          emit(ChallengeChatSucessState(challengeJoinedUserModel,ChallengeSuggestUserModel())); // Emit updated state
        }else{
          //print('chat id different');
        }
      });
    }catch(e){
    // if (kDebugMode) {
    //   print(e);
    // }
    }
  }
  //Initialize Socket for Chat list
  Future<void> initializeSocketConnectionForChatList() async {
    try{
      token = await AppPreference.getString(StringConstant.authToken);
      var socketHeader=getSocketHeaders(token??'');
      socket = io.io("${UrlKeys.mainUrl}/" , <String, dynamic>{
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
      socket?.on(ApiConstant.challengeChatListSocket, (data) {

        challengeJoinedUserModel=ChallengeJoinedUserModel.fromJson(data); // Update the comments
        emit(ChallengeChatSucessState(challengeJoinedUserModel,challengeSuggestUserModel)); // Emit updated state
        // if (kDebugMode) {
        //   //log(data.toString());
        //   //print('Received comment: $data');
        // }
      });
    }catch(e){
      // if (kDebugMode) {
      //   print(e);
      // }
    }
  }

  @override
  Future<void> close() {
    socket?.off('chatDetails');
    socket?.off('chatList'); // Unsubscribe from socket events
    socket?.dispose(); // Clean up socket connection
    return super.close();
  }
}

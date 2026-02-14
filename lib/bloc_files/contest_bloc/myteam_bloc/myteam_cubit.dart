import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/common_model.dart';
import 'package:fantasy_app/Model/guru_team_model.dart';
import 'package:fantasy_app/Model/team_model.dart';
import 'package:fantasy_app/Utils/url_keys.dart';
import 'package:fantasy_app/all_repo/contest_repo/my_team_repo.dart';
import 'package:fantasy_app/all_repo/create_team_repo.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;
part 'myteam_state.dart';

class MyteamCubit extends Cubit<MyteamState> {
  MyTeamRepo myTeamRepo;
  IO.Socket? _socket;
  MyteamCubit(this.myTeamRepo) : super(MyteamInitial());
  TeamModel teamModel= TeamModel();
  //initial state function to get MyteamApiCalling state
  Future<void> callApi() async {
    emit(MyteamApiCalling());
  }
  //state update select team with id
  Future<void> selectTeam(String selectId) async{
    emit(MyteamSelectTeam(selectId));
  }
  //get api function of getMyTeam and manage in various states
  Future<void> getMyTeam(String matchId) async {
    try {
      emit(MyteamLoading());
       teamModel = await myTeamRepo.getJoinedTeam(matchId);
      if (teamModel.status == ApiConstant.sucess1 ||
          teamModel.status == ApiConstant.sucess2) {
        emit(MyteamSucess(teamModel));
      } else {
        emit(MyteamFailure( StringConstant.internalServerError));
      }
    } catch (e) {
      emit(MyteamFailure(StringConstant.internalServerError));
    }
  }
  //get api function of getGuruTeam and manage in various states
  Future<void> getGuruTeam(String matchId) async {
    try {
      emit(MyteamLoading());
      GuruTeamModel guruTeamModel = await myTeamRepo.getGuruTeams(matchId);
      if (guruTeamModel.status == ApiConstant.sucess1 ||
          guruTeamModel.status == ApiConstant.sucess2) {
        emit(MyteamGuruTeamSucess(guruTeamModel));
      } else {
        emit(MyteamFailure(teamModel.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      emit(MyteamFailure(StringConstant.internalServerError));
    }
  }
  //get api function of joinContest and manage in various states
  Future<void> joinContest(String contestId, Map<String,dynamic> teamIdList) async{
    try{
      emit(MyteamLoading());
      CreateTeamRepo createTeamRepo=CreateTeamRepo();
      CommonModel commonModel=await createTeamRepo.joinContest(contestId, teamIdList);
      emit(MyTeamJoinContestSucess(commonModel));
    }catch(e){
      // if (kDebugMode) {
      //   print('getting error');
      // }
    }
  }
  //socket to get live updates of team points
  Future<void> initializeSocketMyTeamPoints(String matchID) async {
    final token = await AppPreference.getString(StringConstant.authToken);
    final userId = await AppPreference.getString(StringConstant.userId);
    var socketHeader=getSocketHeaders(token??'');
    _socket = IO.io("${UrlKeys.mainUrl}/", <String, dynamic>{
      'transports': ['websocket'],
      'auth': socketHeader,
      'autoConnect': false,
    });
    _socket?.onConnect((_) {
      // if (kDebugMode) {
      //   print('Socket connected');
      // }
    });
    _socket?.on(ApiConstant.updateUserTeamsSocket, (data) {
      // if (kDebugMode) {
      //   print('updateUserTeams update received: $data');
      // }
      try {
        teamModel = TeamModel.fromJson(data); // Parse the data
        emit(MyteamSucess(teamModel));
      } catch (e) {
        emit(MyteamFailure(StringConstant.internalServerError));
      }
    });
    final data = {
      "userId": userId,
      "matchId": matchID,
    };
    _socket?.onDisconnect((_) {
    /*  if (kDebugMode) {
        print('Socket disconnected');
      }*/} );
    _socket?.connect();
    _socket?.emit('updateUserTeams', data);
  }
  //dispose socket connection
  @override
  Future<void> close() {
    _socket?.disconnect();
    _socket?.dispose();
    return super.close();
  }


  Future<void> switchTeam(String contestId,String oldUserTeamId,String newUserTeamId,) async{
    try{
      emit(MyteamLoading());
      CommonModel commonModel=await myTeamRepo.switchTeamInContest(contestId,oldUserTeamId,newUserTeamId);
      if(commonModel.status==ApiConstant.sucess2 || commonModel.status==ApiConstant.sucess1){
        emit(MyTeamJoinContestSucess(commonModel));
      }else{
        emit(MyteamFailure(commonModel.message??''));
      }
    }catch(e){
      // if (kDebugMode) {
      //   print(e);
      // }
      emit(MyteamFailure(StringConstant.internalServerError));
    }
  }
}

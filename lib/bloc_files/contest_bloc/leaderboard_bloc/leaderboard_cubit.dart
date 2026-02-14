import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/leaderboard_model.dart';
import 'package:fantasy_app/Utils/url_keys.dart';
import 'package:fantasy_app/all_repo/contest_repo/leaderboard_repo.dart';
import 'package:fantasy_app/main.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;
part 'leaderboard_state.dart';

class LeaderboardCubit extends Cubit<LeaderboardState> {
  final LeaderboardRepo leaderBoardRepo;
  LeaderboardCubit(this.leaderBoardRepo) : super(LeaderboardInitial());
  IO.Socket? _socket;
  LeaderboardModel leaderboardModel= LeaderboardModel();
  //initial state function to get LeaderboardApiCalling state
  Future<void> apiCalling() async{
    emit(LeaderboardApiCalling());
  }
  //get api function of getLeaderboardTeam and manage in various states
  Future<void> getLeaderboardTeam(String contestId) async{
    try{
      emit(LeaderboardLoading());
       leaderboardModel=await leaderBoardRepo.getLeaderBoardTeam(contestId);
      if(leaderboardModel.status ==ApiConstant.sucess1 || leaderboardModel.status==ApiConstant.sucess2){
        if(leaderboardModel.data?.isNotEmpty??false){
          leaderboardModel.data?.sort((a,b){
            if (a.userDetails?[0].sId == userId && b.userDetails?[0].sId == userId) {
              return a.rank?.compareTo(b.rank??0)??0; // Sort by rank if both have matching userId
            }
            if (a.userDetails?[0].sId == userId) return -1;
            if (b.userDetails?[0].sId == userId) return 1;
            return a.rank?.compareTo(b.rank??0)??0;
          });
        }
        emit(LeaderboardSucess(leaderboardModel));
      }else{
        emit(LeaderboardFailure(leaderboardModel.message??StringConstant.internalServerError));
      }
    }catch(e){
      emit(LeaderboardFailure(StringConstant.internalServerError));
    }
  }
  //leaderBoard update - real time
  Future<void> initializeSocketLeaderBoard(String contestId) async {
    final token = await AppPreference.getString(StringConstant.authToken);
    var socketHeader =getSocketHeaders(token??'');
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
    _socket?.on(ApiConstant.leaderBoardScoreSocket, (data) {
      // if (kDebugMode) {
      //   print('update leaderboard update received: $data');
      // }
      try {
        leaderboardModel = LeaderboardModel.fromJson(data);
        if(leaderboardModel.data?.isNotEmpty??false){
          leaderboardModel.data?.sort((a,b){
            if (a.userDetails?[0].sId == userId && b.userDetails?[0].sId == userId) {
              return a.rank?.compareTo(b.rank??0)??0; // Sort by rank if both have matching userId
            }
            if (a.userDetails?[0].sId == userId) return -1;
            if (b.userDetails?[0].sId == userId) return 1;
            return a.rank?.compareTo(b.rank??0)??0;
          });
        }
        emit(LeaderboardSucess(leaderboardModel));
      } catch (e) {
        emit(LeaderboardFailure(StringConstant.internalServerError));
      }
    });
    _socket?.onDisconnect((_) {
      // if (kDebugMode) {
      //   print('Socket disconnected');
      // }
    } );
    _socket?.connect();
    _socket?.emit('updateleaderboard', contestId);
  }
  //dispose socket
  @override
  Future<void> close() {
    _socket?.disconnect();
    _socket?.dispose();
    return super.close();
  }
  Future<void> getPdfLeaderboardTeam(String contestId) async{
    try{
      emit(LeaderboardLoading());
      LeaderboardModel leaderboardModel=await leaderBoardRepo.downloadPdfTeam(contestId);
      if(leaderboardModel.status ==ApiConstant.sucess1 || leaderboardModel.status==ApiConstant.sucess2){
        emit(LeaderboardPdfSucess(leaderboardModel));
      }else{
        emit(LeaderboardFailure(leaderboardModel.message??StringConstant.internalServerError));
      }
    }catch(e){
      emit(LeaderboardFailure(StringConstant.internalServerError));
    }
  }
}
